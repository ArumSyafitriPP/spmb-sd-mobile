from pydantic import BaseModel, EmailStr, Field, ConfigDict

class UserRegister(BaseModel):
    nama_lengkap: str = Field(min_length=3, max_length=150)
    email: EmailStr
    password: str = Field(min_length=8, max_length=128)


class UserResponse(BaseModel):
    id: int
    nama_lengkap: str
    email: EmailStr

    model_config = ConfigDict(from_attributes=True)
