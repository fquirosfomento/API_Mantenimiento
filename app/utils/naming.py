from datetime import datetime
from pathlib import Path
from typing import Optional

class NamingScheme:
    def __init__(self, shared_repo_path: Path):
        self.shared_repo_path = Path(shared_repo_path)
        
    @property
    def logos_dir(self) -> Path:
        return self.shared_repo_path / "logos"
        
    @property
    def portada_dir(self) -> Path:
        return self.shared_repo_path / "portada"
        
    @property
    def fotos_informes_dir(self) -> Path:
        return self.shared_repo_path / "fotos_informes"
        
    @property
    def informes_dir(self) -> Path:
        return self.shared_repo_path / "informes"
        
    @property
    def json_dir(self) -> Path:
        return self.shared_repo_path / "json"
    
    def get_portada_foto_path(self, instrumento: str) -> Path:
        """Genera ruta para foto de portada"""
        return self.portada_dir / f"{instrumento}_general.jpg"
    
    def get_tarea_foto_path(self, 
                           instrumento: str, 
                           fecha: datetime,
                           tarea_id: str,  # ID de la tarea para nombrado de fotos
                           num: int) -> Path:
        """Genera ruta para foto de tarea"""
        base_dir = self.fotos_informes_dir / f"{instrumento}_{fecha.strftime('%Y_%m_%d')}"
        return base_dir / f"{tarea_id}_{fecha.strftime('%Y%m%d')}_{num}.jpg"
    
    def get_informe_pdf_path(self, 
                            instrumento: str, 
                            fecha: datetime) -> Path:
        """Genera ruta para informe PDF"""
        return self.informes_dir / f"{instrumento}_INFORME_{fecha.strftime('%Y_%m_%d')}.pdf"
    
    def get_informe_json_path(self, 
                             instrumento: str, 
                             fecha: datetime,
                             timestamp: Optional[datetime] = None) -> Path:
        """Genera ruta para archivo JSON"""
        if timestamp is None:
            timestamp = datetime.now()
        return self.json_dir / f"{instrumento}_{fecha.strftime('%Y_%m_%d')}_{timestamp.strftime('%Y%m%d_%H%M%S')}.json"

    def ensure_directories(self) -> None:
        """Asegura que existen todos los directorios necesarios"""
        for dir_path in [
            self.logos_dir,
            self.portada_dir,
            self.fotos_informes_dir,
            self.informes_dir,
            self.json_dir
        ]:
            dir_path.mkdir(parents=True, exist_ok=True)