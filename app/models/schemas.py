from pydantic import BaseModel, HttpUrl
from typing import List, Optional
from datetime import date

class SharedRepository(BaseModel):
    """Configuración del repositorio compartido"""
    base_path: str
    photos_dir: str = "fotos"
    reports_dir: str = "informes"
    json_dir: str = "json"
    access_url: Optional[HttpUrl] = None

class MaintenanceTask(BaseModel):
    """Modelo para una tarea de mantenimiento"""
    tarea: str
    texto: str
    fotos: List[str] = []

class MaintenanceForm(BaseModel):
    """Modelo para el formulario de mantenimiento"""
    # Información del repositorio
    repository: SharedRepository
    
    # Datos del mantenimiento
    ticket: str
    fecha_ticket: date
    instrumento: str
    solicitud: str
    mensajes: str
    fecha_realizacion: date
    operarios: List[str]
    tareas: List[MaintenanceTask]

    class Config:
        json_schema_extra = {
            "example": {
                "repository": {
                    "base_path": "/path/to/shared/repo",
                    "photos_dir": "fotos",
                    "reports_dir": "informes",
                    "json_dir": "json",
                    "access_url": "http://servidor-tercero.com/shared"
                },
                "ticket": "MANT-2025-001",
                "fecha_ticket": "2025-11-01",
                "instrumento": "EST-GPS-01",
                "solicitud": "Mantenimiento preventivo",
                "mensajes": "Mensajes del ticket",
                "fecha_realizacion": "2025-11-01",
                "operarios": ["Juan Pérez", "Ana García"],
                "tareas": [
                    {
                        "tarea": "Revisión antena",
                        "texto": "Se revisa estado de la antena",
                        "fotos": ["foto1.jpg", "foto2.jpg"]
                    }
                ]
            }
        }