from pydantic import BaseModel, EmailStr, Field, ConfigDict

from datetime import date, datetime
from typing import Literal

from pydantic import BaseModel, Field, ConfigDict



class UserRegister(BaseModel):
    nama_lengkap: str = Field(min_length=3, max_length=150)
    email: EmailStr
    password: str = Field(min_length=8, max_length=128)

class UserResponse(BaseModel):
    id: int
    nama_lengkap: str
    email: EmailStr

    model_config = ConfigDict(from_attributes=True)


# ==========================================
# SCHEMA BIODATA CALON MURID
# ==========================================

class CalonMuridCreate(BaseModel):
    nama_lengkap: str = Field(min_length=3, max_length=150)
    nisn: str | None = Field(default=None, pattern=r"^\d{10}$")
    nik: str | None = Field(default=None, pattern=r"^\d{16}$")
    tempat_lahir: str | None = Field(default=None, max_length=100)
    tanggal_lahir: date | None = None
    jenis_kelamin: Literal["Laki-laki", "Perempuan"] | None = None
    alamat: str | None = None


class CalonMuridUpdate(BaseModel):
    nama_lengkap: str | None = Field(
        default=None,
        min_length=3,
        max_length=150,
    )
    nisn: str | None = Field(default=None, pattern=r"^\d{10}$")
    nik: str | None = Field(default=None, pattern=r"^\d{16}$")
    tempat_lahir: str | None = Field(default=None, max_length=100)
    tanggal_lahir: date | None = None
    jenis_kelamin: Literal["Laki-laki", "Perempuan"] | None = None
    alamat: str | None = None


class CalonMuridResponse(BaseModel):
    id: int
    user_id: int
    nama_lengkap: str 
    nisn: str | None
    nik: str | None
    tempat_lahir: str | None
    tanggal_lahir: date | None
    jenis_kelamin: str | None
    alamat: str | None
    status_pendaftaran: str
    created_at: datetime
    updated_at: datetime

    model_config = ConfigDict(from_attributes=True)
