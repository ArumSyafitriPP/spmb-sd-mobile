
from fastapi import APIRouter, Depends, HTTPException, status
from fastapi.security import HTTPAuthorizationCredentials, HTTPBearer
from sqlalchemy import select
from sqlalchemy.orm import Session

from database import SessionLocal
from models import CalonMurid, User
from schemas import (
    CalonMuridCreate,
    CalonMuridUpdate,
    CalonMuridResponse,
)
from security import verify_access_token


router = APIRouter(
    prefix="/api/calon-murid",
    tags=["Calon Murid"],
)

bearer_scheme = HTTPBearer()


# ==========================================
# KONEKSI DATABASE
# ==========================================

def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()


# ==========================================
# MENGAMBIL PENGGUNA DARI JWT
# ==========================================

def get_current_user(
    credentials: HTTPAuthorizationCredentials = Depends(bearer_scheme),
    db: Session = Depends(get_db),
):
    try:
        payload = verify_access_token(credentials.credentials)
        user_id = int(payload["sub"])
    except (ValueError, KeyError, TypeError, Exception):
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Token tidak valid atau sudah kedaluwarsa",
        )

    user = db.get(User, user_id)

    if user is None:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Pengguna tidak ditemukan",
        )

    return user


# ==========================================
# MENAMBAH CALON MURID
# ==========================================

@router.post(
    "",
    response_model=CalonMuridResponse,
    status_code=status.HTTP_201_CREATED,
)
def create_calon_murid(
    data: CalonMuridCreate,
    db: Session = Depends(get_db),
    user: User = Depends(get_current_user),
):
    calon_murid = CalonMurid(
        user_id=user.id,
        **data.model_dump(),
    )

    db.add(calon_murid)
    db.commit()
    db.refresh(calon_murid)

    return calon_murid


# ==========================================
# MELIHAT DAFTAR CALON MURID
# ==========================================

@router.get("", response_model=list[CalonMuridResponse])
def get_all_calon_murid(
    db: Session = Depends(get_db),
    user: User = Depends(get_current_user),
):
    result = db.scalars(
        select(CalonMurid)
        .where(CalonMurid.user_id == user.id)
        .order_by(CalonMurid.id.desc())
    )

    return result.all()


# ==========================================
# MELIHAT DETAIL CALON MURID
# ==========================================

@router.get("/{calon_murid_id}", response_model=CalonMuridResponse)
def get_detail_calon_murid(
    calon_murid_id: int,
    db: Session = Depends(get_db),
    user: User = Depends(get_current_user),
):
    calon_murid = db.scalar(
        select(CalonMurid).where(
            CalonMurid.id == calon_murid_id,
            CalonMurid.user_id == user.id,
        )
    )

    if calon_murid is None:
        raise HTTPException(
            status_code=404,
            detail="Data calon murid tidak ditemukan",
        )

    return calon_murid


# ==========================================
# MEMPERBARUI DATA CALON MURID
# ==========================================

@router.put("/{calon_murid_id}", response_model=CalonMuridResponse)
def update_calon_murid(
    calon_murid_id: int,
    data: CalonMuridUpdate,
    db: Session = Depends(get_db),
    user: User = Depends(get_current_user),
):
    calon_murid = db.scalar(
        select(CalonMurid).where(
            CalonMurid.id == calon_murid_id,
            CalonMurid.user_id == user.id,
        )
    )

    if calon_murid is None:
        raise HTTPException(
            status_code=404,
            detail="Data calon murid tidak ditemukan",
        )

    update_data = data.model_dump(exclude_unset=True)

    for field, value in update_data.items():
        setattr(calon_murid, field, value)

    db.commit()
    db.refresh(calon_murid)

    return calon_murid
