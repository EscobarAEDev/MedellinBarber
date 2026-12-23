from sqlalchemy import Column, Integer, String, Numeric, Boolean
from app.core.database import Base

class Service(Base):
    __tablename__ = "services"

    id = Column(Integer, primary_key=True, index=True)
    nombre = Column(String(100), nullable=False)
    duration_minutes = Column(Integer, nullable=False)
    precio = Column(Numeric(10, 2), nullable=False)
    estado_servicio = Column(Boolean, default=True)