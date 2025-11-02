from pydantic_settings import BaseSettings
from pathlib import Path
from datetime import datetime

class Settings(BaseSettings):
    # PostgreSQL settings
    POSTGRES_USER: str
    POSTGRES_PASSWORD: str
    POSTGRES_HOST: str
    POSTGRES_PORT: str
    POSTGRES_DB: str

    # Path settings
    SHARED_REPO_PATH: Path
    PHOTOS_PATH: Path
    REPORTS_PATH: Path
    JSON_PATH: Path
    TASKS_CSV_PATH: Path

    class Config:
        env_file = ".env"

    def get_photo_path(self, instrumento: str, fecha_informe: datetime) -> Path:
        """Genera la ruta para las fotografías según el formato especificado"""
        folder_name = f"{instrumento}_{fecha_informe.strftime('%Y_%m_%d')}"
        return self.PHOTOS_PATH / folder_name

    def get_report_path(self, instrumento: str, fecha_informe: datetime) -> Path:
        """Genera la ruta para el informe PDF según el formato especificado"""
        filename = f"{instrumento}_INFORME_{fecha_informe.strftime('%Y_%m_%d')}.pdf"
        return self.REPORTS_PATH / filename

    def get_json_path(self, instrumento: str, fecha_informe: datetime) -> Path:
        """Genera la ruta para el archivo JSON según el formato especificado"""
        filename = f"{instrumento}_{fecha_informe.strftime('%Y_%m_%d')}_{datetime.now().strftime('%Y%m%d_%H%M%S')}.json"
        return self.JSON_PATH / filename

    def get_photo_name(self, instrumento: str, tarea: str, num: int) -> str:
        """Genera el nombre de la fotografía según el formato especificado"""
        tarea_palabra = tarea.split()[0]
        return f"{instrumento}_{tarea_palabra}_{num}.jpg"

settings = Settings()