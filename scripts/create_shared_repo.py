#!/usr/bin/env python3
"""
Crea la estructura del repositorio compartido para la API de informes.
Uso ejemplos (PowerShell):
    python scripts/create_shared_repo.py --shared-repo "C:\\ruta\\shared_repo" --logo_propio "C:\\ruta\\logo.png"
"""
from pathlib import Path
from datetime import datetime
import argparse
import shutil

from app.utils.naming import NamingScheme

def create_structure(shared_repo: Path, logo_propio: Path | None = None, logo_empresa: Path | None = None):
    naming = NamingScheme(shared_repo)
    naming.ensure_directories()

    # Copiar logos si se proporcionan
    if logo_propio and Path(logo_propio).exists():
        dest = naming.logos_dir / "logo_propio.png"
        shutil.copy2(logo_propio, dest)
        print(f"Logo propio copiado a {dest}")
    if logo_empresa and Path(logo_empresa).exists():
        dest = naming.logos_dir / "logo_empresa.png"
        shutil.copy2(logo_empresa, dest)
        print(f"Logo empresa copiado a {dest}")

    # Crear README con instrucciones y convención de nombres
    readme_path = Path(shared_repo) / "README_SHARED_REPO.md"
    readme = f"""# Repositorio compartido (creado {datetime.now().isoformat(timespec='seconds')})

Estructura requerida por la API:

- logos/
  - logo_empresa.png   (proporcionado por tercero)
  - logo_propio.png    (opcional; lo suministramos nosotros)

- portada/
  - {{instrumento}}_general.jpg  (foto general que aparecerá en la portada del informe)

- fotos_informes/
  - {{instrumento}}_{{YYYY_MM_DD}}/
      - {{photo_id}}_{{YYYYMMDD}}_{{num}}.jpg  (photo_id definido por CSV de tareas)

- informes/
  - {{instrumento}}_INFORME_{{YYYY_MM_DD}}.pdf

- json/
  - {{instrumento}}_{{YYYY_MM_DD}}_{{YYYYmmdd_HHMMSS}}.json

Variables de entorno:
- SHARED_REPO_PATH: ruta base del repositorio compartido (si no se define, se usa ./shared_repo)
"""
    readme_path.write_text(readme, encoding="utf-8")
    print(f"Estructura creada en {shared_repo}. README en {readme_path}")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Crear estructura shared_repo para la API")
    parser.add_argument("--shared-repo", required=False, help="Ruta base para el repositorio compartido. Si no se indica usa ./shared_repo", default=None)
    parser.add_argument("--logo_propio", required=False, help="Ruta al logo propio a copiar (opcional)")
    parser.add_argument("--logo_empresa", required=False, help="Ruta al logo de la empresa (opcional)")
    args = parser.parse_args()

    base = Path(args.shared_repo) if args.shared_repo else Path.cwd() / "shared_repo"
    create_structure(base, Path(args.logo_propio) if args.logo_propio else None, Path(args.logo_empresa) if args.logo_empresa else None)
