from fastapi import APIRouter, HTTPException, status, Depends
from fastapi.security import HTTPBearer, HTTPAuthorizationCredentials

from sqlalchemy import select
from sqlalchemy.exc import IntegrityError, SQLAlchemyError

from pwdlib import PasswordHash
from pydantic import BaseModel, EmailStr

from database import SessionLocal
from models import User, RefreshSession
from schemas import UserRegister, UserResponse
from datetime import datetime, timezone

from security import (
    create_access_token,
    verify_access_token,
    create_refresh_token,
    hash_refresh_token,
    get_refresh_token_expiry,
)


# ==========================================
# KONFIGURASI AUTHENTICATION
# ==========================================

router = APIRouter(
    prefix="/api/auth",
    tags=["Authentication"],
)

password_hash = PasswordHash.recommended()
bearer_scheme = HTTPBearer()


# ==========================================
# SCHEMA LOGIN DAN TOKEN
# ==========================================

class UserLogin(BaseModel):
    email: EmailStr
    password: str


class TokenResponse(BaseModel):
    access_token: str
    refresh_token: str
    token_type: str = "bearer"


# ==========================================
# API REGISTER
# ==========================================

@router.post(
    "/register",
    response_model=UserResponse,
    status_code=status.HTTP_201_CREATED,
)
def register(data: UserRegister):
    nama = data.nama_lengkap.strip()
    email = str(data.email).strip().lower()

    if len(nama) < 3:
        raise HTTPException(
            status_code=422,
            detail="Nama lengkap minimal 3 karakter",
        )

    with SessionLocal() as db:
        existing_user = db.scalar(
            select(User).where(User.email == email)
        )

        if existing_user is not None:
            raise HTTPException(
                status_code=409,
                detail="Email sudah terdaftar",
            )

        user = User(
            nama_lengkap=nama,
            email=email,
            password_hash=password_hash.hash(data.password),
        )

        db.add(user)

        try:
            db.commit()
        except IntegrityError:
            db.rollback()
            raise HTTPException(
                status_code=409,
                detail="Email sudah terdaftar",
            )

        db.refresh(user)
        return user


# ==========================================
# API LOGIN DENGAN ACCESS DAN REFRESH TOKEN
# ==========================================

@router.post(
    "/login",
    response_model=TokenResponse,
)
def login(data: UserLogin):
    email = str(data.email).strip().lower()

    with SessionLocal() as db:
        user = db.scalar(
            select(User).where(User.email == email)
        )

        # Pesan sama untuk email atau password yang salah
        if user is None:
            raise HTTPException(
                status_code=401,
                detail="Email atau password salah",
                headers={"WWW-Authenticate": "Bearer"},
            )

        if not password_hash.verify(
            data.password,
            user.password_hash,
        ):
            raise HTTPException(
                status_code=401,
                detail="Email atau password salah",
                headers={"WWW-Authenticate": "Bearer"},
            )

        # Membuat Refresh Token acak
        refresh_token = create_refresh_token()

        # Menyimpan hash Refresh Token, bukan token asli
        refresh_session = RefreshSession(
            user_id=user.id,
            token_hash=hash_refresh_token(refresh_token),
            expires_at=get_refresh_token_expiry().replace(
                tzinfo=None
            ),
        )

        db.add(refresh_session)

        try:
            db.commit()
        except SQLAlchemyError:
            db.rollback()
            raise HTTPException(
                status_code=503,
                detail="Gagal membuat sesi login",
            )

        # Access Token diterbitkan setelah sesi tersimpan
        access_token = create_access_token(user.id)

        return TokenResponse(
            access_token=access_token,
            refresh_token=refresh_token,
            token_type="bearer",
        )


# ==========================================
# API PROFIL PENGGUNA DENGAN JWT
# ==========================================

@router.get(
    "/me",
    response_model=UserResponse,
)
def get_my_profile(
    credentials: HTTPAuthorizationCredentials = Depends(
        bearer_scheme
    ),
):
    # Memverifikasi Access Token JWT
    user_id = verify_access_token(
        credentials.credentials
    )

    if user_id is None:
        raise HTTPException(
            status_code=401,
            detail="Token tidak valid atau sudah kedaluwarsa",
            headers={"WWW-Authenticate": "Bearer"},
        )

    # Mengambil pengguna berdasarkan ID dari JWT
    with SessionLocal() as db:
        user = db.get(User, user_id)

        if user is None:
            raise HTTPException(
                status_code=401,
                detail="Pengguna tidak ditemukan",
                headers={"WWW-Authenticate": "Bearer"},
            )

        return user


# ==========================================
# SCHEMA REFRESH TOKEN
# ==========================================

class RefreshTokenRequest(BaseModel):
    refresh_token: str


# ==========================================
# API REFRESH TOKEN DENGAN ROTASI
# ==========================================

@router.post(
    "/refresh",
    response_model=TokenResponse,
)
def refresh_access_token(data: RefreshTokenRequest):
    token = data.refresh_token.strip()

    if not token or len(token) > 512:
        raise HTTPException(
            status_code=401,
            detail="Refresh Token tidak valid atau sudah kedaluwarsa",
        )

    token_hash = hash_refresh_token(token)
    now = datetime.now(timezone.utc).replace(tzinfo=None)

    with SessionLocal() as db:
        try:
            # Mengunci baris sesi selama proses rotasi
            session = db.scalar(
                select(RefreshSession)
                .where(RefreshSession.token_hash == token_hash)
                .with_for_update()
            )

            if (
                session is None
                or session.revoked_at is not None
                or session.expires_at <= now
            ):
                raise HTTPException(
                    status_code=401,
                    detail="Refresh Token tidak valid atau sudah kedaluwarsa",
                )

            user = db.get(User, session.user_id)

            if user is None:
                raise HTTPException(
                    status_code=401,
                    detail="Pengguna tidak ditemukan",
                )

            # Mengganti token lama dengan token baru
            new_refresh_token = create_refresh_token()

            session.token_hash = hash_refresh_token(
                new_refresh_token
            )

            # Masa berlaku baru: 7 hari
            session.expires_at = (
                get_refresh_token_expiry().replace(tzinfo=None)
            )

            new_access_token = create_access_token(user.id)

            db.commit()

            return TokenResponse(
                access_token=new_access_token,
                refresh_token=new_refresh_token,
                token_type="bearer",
            )

        except HTTPException:
            db.rollback()
            raise

        except SQLAlchemyError:
            db.rollback()
            raise HTTPException(
                status_code=503,
                detail="Gagal memperbarui sesi login",
            )


# ==========================================
# API LOGOUT
# ==========================================

class LogoutRequest(BaseModel):
    refresh_token: str


@router.post("/logout")
def logout(data: LogoutRequest):
    token = data.refresh_token.strip()

    if not token or len(token) > 512:
        raise HTTPException(
            status_code=401,
            detail="Refresh Token tidak valid",
        )

    token_hash = hash_refresh_token(token)
    now = datetime.now(timezone.utc).replace(tzinfo=None)

    with SessionLocal() as db:
        session = db.scalar(
            select(RefreshSession)
            .where(RefreshSession.token_hash == token_hash)
            .with_for_update()
        )

        if (
            session is None
            or session.revoked_at is not None
            or session.expires_at <= now
        ):
            raise HTTPException(
                status_code=401,
                detail="Sesi tidak valid atau sudah berakhir",
            )

        session.revoked_at = now
        db.commit()

    return {
        "message": "Logout berhasil",
    }

