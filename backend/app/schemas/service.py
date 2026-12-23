from decimal import Decimal
from pydantic import BaseModel, ConfigDict, Field


class ServiceBase(BaseModel):
    nombre: str = Field(..., min_length=2, max_length=100)
    duration_minutes: int = Field(..., gt=0)
    precio: Decimal = Field(..., ge=0)
    estado_servicio: bool = True


class ServiceCreate(ServiceBase):
    pass


class ServiceUpdate(BaseModel):
    nombre: str | None = Field(None, min_length=2, max_length=100)
    duration_minutes: int | None = Field(None, gt=0)
    precio: Decimal | None = Field(None, ge=0)
    estado_servicio: bool | None = None


class ServiceResponse(ServiceBase):
    id: int

    model_config = ConfigDict(from_attributes=True)