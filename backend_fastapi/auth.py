from fastapi import APIRouter, HTTPException, status
from sqlalchemy import select
from sqlalchemy.exc import IntegrityError
from pwdlib import PasswordHash

from database import SessionLocal
from models import User
from schemas import UserRegister, UserResponse

router = APIRouter(prefix="/api/auth", tags=["Authentication"])

password_hash = PasswordHash.recommended()


@router.post(
    "/register",
    response_model=UserResponse,
    status_code=status.HTTP_201_CREATED,
)
def register(data: UserRegister):
    nama = data.nama_lengkap.strip()
    email = str(data.email).lower()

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
