
from fastapi import FastAPI

app = FastAPI(
    title="SPMB SD Mobile API",
    description="Backend Sistem Penerimaan Murid Baru SD",
    version="1.0.0"
)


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
