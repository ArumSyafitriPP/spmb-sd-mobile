import os
from datetime import datetime, timedelta, timezone
from pathlib import Path

import jwt
from dotenv import load_dotenv
from jwt.exceptions import InvalidTokenError

import secrets
import hashlib

# ==========================================
# 1. MEMBACA KONFIGURASI .ENV
# ==========================================

BASE_DIR = Path(__file__).resolve().parent
load_dotenv(BASE_DIR / ".env")

SECRET_KEY = os.getenv("JWT_SECRET_KEY")
ALGORITHM = os.getenv("JWT_ALGORITHM", "HS256")

if not SECRET_KEY or len(SECRET_KEY) < 32:
    raise RuntimeError(
        "JWT_SECRET_KEY belum diatur atau terlalu pendek di .env"
    )

if ALGORITHM != "HS256":
    raise RuntimeError("JWT_ALGORITHM harus HS256")


# ==========================================
# 2. MEMBUAT ACCESS TOKEN JWT
# ==========================================

ACCESS_TOKEN_EXPIRE_MINUTES = 120
REFRESH_TOKEN_EXPIRE_DAYS = 7



def create_access_token(user_id: int) -> str:
    expire = datetime.now(timezone.utc) + timedelta(
        minutes=ACCESS_TOKEN_EXPIRE_MINUTES
    )

    payload = {
        "sub": str(user_id),
        "exp": expire,
        "iat": datetime.now(timezone.utc),
        "type": "access",
    }

    return jwt.encode(
        payload,
        SECRET_KEY,
        algorithm=ALGORITHM,
    )


# ==========================================
# 3. MEMVERIFIKASI ACCESS TOKEN JWT
# ==========================================

def verify_access_token(token: str) -> int | None:
    try:
        payload = jwt.decode(
            token,
            SECRET_KEY,
            algorithms=[ALGORITHM],
            options={"require": ["sub", "exp", "iat", "type"]},
        )

        if payload.get("type") != "access":
            return None

        user_id = int(payload["sub"])

        if user_id <= 0:
            return None

        return user_id

    except (InvalidTokenError, ValueError, TypeError):
        return None


# ==========================================
# 4. MEMBUAT REFRESH TOKEN
# ==========================================

def create_refresh_token() -> str:
    """
    Membuat refresh token acak yang aman.
    """
    return secrets.token_urlsafe(48)


# ==========================================
# 5. MEMBUAT HASH REFRESH TOKEN
# ==========================================

def hash_refresh_token(token: str) -> str:
    """
    Mengubah refresh token menjadi hash SHA-256.
    Token asli tidak disimpan di database.
    """
    return hashlib.sha256(
        token.encode("utf-8")
    ).hexdigest()


# ==========================================
# 6. MENGHITUNG MASA BERLAKU REFRESH TOKEN
# ==========================================

def get_refresh_token_expiry() -> datetime:
    """
    Menghasilkan waktu kedaluwarsa refresh token.
    """
    return datetime.now(timezone.utc) + timedelta(
        days=REFRESH_TOKEN_EXPIRE_DAYS
    )

