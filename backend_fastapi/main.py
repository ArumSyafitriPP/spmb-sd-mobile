from fastapi import FastAPI
from database import test_connection
from fastapi import HTTPException
from auth import router as auth_router
from calon_murid import router as calon_murid_router

app = FastAPI(
    title="SPMB SD Mobile API",
    description="Backend Sistem Penerimaan Murid Baru SD",
    version="1.0.0"
)
# Menghubungkan API Authentication
app.include_router(auth_router)
app.include_router(calon_murid_router)

@app.get("/")
def home():
    return {
        "message": "SPMB SD Mobile API berjalan",
        "status": "success"
    }

@app.get("/api/health")
def health_check():
    return {
        "status": "ok",
        "service": "spmb-sd-backend"
    }

@app.get("/api/database-check")
def database_check():
    try:
        database_name = test_connection()

        return {
            "status": "success",
            "message": "FastAPI berhasil terhubung ke MariaDB",
            "database": database_name
        }

    except Exception:
        raise HTTPException(
            status_code=503,
            detail="Koneksi database tidak tersedia"
        )