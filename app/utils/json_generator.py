import json
from datetime import datetime
from pathlib import Path
import os

class JSONGenerator:
    def __init__(self, output_dir):
        self.output_dir = output_dir
        Path(output_dir).mkdir(parents=True, exist_ok=True)

    def generate_json(self, data):
        """
        Genera un archivo JSON con los datos del mantenimiento.
        
        Args:
            data (dict): Diccionario con los datos del mantenimiento
            
        Returns:
            str: Ruta al archivo JSON generado
        """
        # Preparar datos para el JSON
        json_data = {
            "ticket": data["ticket"],
            "fecha_ticket": data["fecha_ticket"],
            "instrumento": data["instrumento"],
            "solicitud": data["solicitud"],
            "mensajes": data["mensajes"],
            "fecha_realizacion": data["fecha_realizacion"],
            "operarios": data["operarios"],
            "tareas": []
        }

        # Procesar tareas
        for tarea in data["tareas"]:
            tarea_json = {
                "tipo": tarea["tarea"],
                "descripcion": tarea["texto"],
                "fotos": []
            }
            
            # Si hay fotos, guardamos sus rutas relativas
            if "fotos" in tarea and tarea["fotos"]:
                tarea_json["fotos"] = [
                    os.path.relpath(foto_path, self.output_dir)
                    for foto_path in tarea["fotos"]
                ]
            
            json_data["tareas"].append(tarea_json)

        # Generar nombre de archivo por defecto (retrocompatibilidad)
        timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
        filename = f"mantenimiento_{data['ticket']}_{timestamp}.json"
        output_path = os.path.join(self.output_dir, filename)

        # Guardar JSON
        with open(output_path, 'w', encoding='utf-8') as f:
            json.dump(json_data, f, ensure_ascii=False, indent=2)

        return output_path

    def generate_json_to(self, data, output_path: str):
        """
        Genera JSON en una ruta específica (permite usar NamingScheme externamente).
        """
        # Preparar datos para el JSON (mismo formato que generate_json)
        json_data = {
            "ticket": data["ticket"],
            "fecha_ticket": data["fecha_ticket"],
            "instrumento": data["instrumento"],
            "solicitud": data["solicitud"],
            "mensajes": data["mensajes"],
            "fecha_realizacion": data["fecha_realizacion"],
            "operarios": data["operarios"],
            "tareas": []
        }

        for tarea in data["tareas"]:
            tarea_json = {
                "tipo": tarea.get("tarea", ""),
                "descripcion": tarea.get("texto", ""),
                "fotos": tarea.get("fotos", [])
            }
            json_data["tareas"].append(tarea_json)

        Path(os.path.dirname(output_path)).mkdir(parents=True, exist_ok=True)
        with open(output_path, 'w', encoding='utf-8') as f:
            json.dump(json_data, f, ensure_ascii=False, indent=2)
        return output_path