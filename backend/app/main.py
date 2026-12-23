from fastapi import FastAPI, Depends
from app.routers import services
from sqlalchemy.orm import Session
from sqlalchemy import text
from app.core.database import get_db

app = FastAPI(title="MedellinBarber API", version="1.0.0")
app.include_router(services.router)

@app.get("/")
def read_root():
    return {"mensaje": "API de MedellinBarber funcionando"}

@app.get("/health/db")
def test_db_connection(db: Session = Depends(get_db)):
    try:
        result = db.execute(text("SELECT id, nombre, duration_minutes, precio, estado_servicio FROM services;"))
        services = [dict(row._mapping) for row in result]
        return {"status": "conectado", "services": services}
    except Exception as e:
        return {"status": "error", "detalle": str(e)}