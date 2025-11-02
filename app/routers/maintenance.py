from fastapi import APIRouter, UploadFile, File, Form
from fastapi.responses import JSONResponse
from typing import List
import json
from datetime import datetime
import shutil
from pathlib import Path
import os
from ..utils.pdf_generator import PDFGenerator
from ..utils.json_generator import JSONGenerator
from ..utils.naming import NamingScheme

router = APIRouter()

# Repositorio compartido (independiente de la API)
SHARED_REPO_PATH = Path(os.getenv("SHARED_REPO_PATH", Path.cwd() / "shared_repo"))
naming = NamingScheme(SHARED_REPO_PATH)
naming.ensure_directories()

def _slug_first_word(text: str) -> str:
    """Obtiene una versión slug de la primera palabra (fallback para photo_id)."""
    if not text:
        return "tarea"
    first = text.strip().split()[0]
    # normalizar a caracteres seguros
    allowed = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_"
    slug = "".join(ch if ch in allowed else "_" for ch in first)
    return slug.lower() or "tarea"


@router.post("/create")
async def create_maintenance_report(
    ticket: str = Form(...),
    fecha_ticket: str = Form(...),
    instrumento: str = Form(...),
    solicitud: str = Form(...),
    mensajes: str = Form(...),
    fecha_realizacion: str = Form(...),
    operarios: str = Form(...),
    tareas: str = Form(...),
    files: List[UploadFile] = File(...)
):
    try:
        # Parseo de fecha de realización para nombrados
        fecha_dt = None
        for fmt in ("%Y-%m-%d", "%d/%m/%Y", "%Y/%m/%d"):
            try:
                fecha_dt = datetime.strptime(fecha_realizacion, fmt)
                break
            except ValueError:
                continue
        if fecha_dt is None:
            # Último recurso: intentar ISO
            fecha_dt = datetime.fromisoformat(fecha_realizacion)

        timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")

        # Preparar datos
        tareas_list = json.loads(tareas)
        operarios_list = [op.strip() for op in operarios.split(',') if op.strip()]

        # Guardar fotos de tareas usando NamingScheme
        current_file_index = 0
        for tarea in tareas_list:
            # photo_id: viene del CSV (frontend lo debe incluir). Fallback: primera palabra de la tarea
            photo_id = tarea.get('photo_id') or _slug_first_word(tarea.get('tarea', ''))
            num_fotos = len(tarea.get('fotos', []))
            saved_paths = []
            for i in range(num_fotos):
                if current_file_index >= len(files):
                    break
                file = files[current_file_index]
                current_file_index += 1
                out_path = naming.get_tarea_foto_path(instrumento, fecha_dt, photo_id, i+1)
                out_path.parent.mkdir(parents=True, exist_ok=True)
                with open(out_path, 'wb') as buffer:
                    shutil.copyfileobj(file.file, buffer)
                saved_paths.append(str(out_path))
            tarea['fotos'] = saved_paths

        data = {
            "ticket": ticket,
            "fecha_ticket": fecha_ticket,
            "instrumento": instrumento,
            "solicitud": solicitud,
            "mensajes": mensajes,
            "fecha_realizacion": fecha_realizacion,
            "operarios": operarios_list,
            "tareas": tareas_list
        }

        # Rutas de los logos (si existen en repo compartido)
        logo_emp_path = naming.logos_dir / "logo_empresa.png"
        logo_prop_path = naming.logos_dir / "logo_propio.png"
        data['logo_empresa'] = str(logo_emp_path) if logo_emp_path.exists() else None
        data['logo_propio'] = str(logo_prop_path) if logo_prop_path.exists() else None

        # Generar PDF en shared_repo/informes
        pdf_generator = PDFGenerator(str(SHARED_REPO_PATH))
        pdf_path = naming.get_informe_pdf_path(instrumento, fecha_dt)
        pdf_generator.generate_pdf(data, str(pdf_path))

        # Generar JSON en shared_repo/json con nombre por convención
        json_generator = JSONGenerator(str(naming.json_dir))
        json_path = naming.get_informe_json_path(instrumento, fecha_dt)
        json_generator.generate_json_to(data, str(json_path))

        return JSONResponse({
            "status": "success",
            "message": "Informe generado correctamente",
            "pdf_path": f"/shared/{pdf_path.relative_to(SHARED_REPO_PATH).as_posix()}",
            "json_path": f"/shared/{json_path.relative_to(SHARED_REPO_PATH).as_posix()}"
        })

    except Exception as e:
        return JSONResponse({
            "status": "error",
            "message": str(e)
        }, status_code=500)