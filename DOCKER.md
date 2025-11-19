# Docker: ejecutar la API en contenedor

Este repositorio incluye un `Dockerfile` y `docker-compose.yml` para ejecutar la aplicación de forma reproducible.

Rápido (docker-compose):

```bash
docker-compose up --build
# Abrir: http://localhost:8001
```

Notas:
- El volumen `./shared_repo` se monta en `/shared_repo` dentro del contenedor.
- Si necesitas modificar código en caliente, puedes ajustar el montaje (actualmente el proyecto se monta en modo lectura para evitar cambios accidentales).
- Variables importantes: `SHARED_REPO_PATH`, `API_PORT`.

Si prefieres ejecución local sin Docker, ver `README.md` o ejecutar `python main.py` dentro de un entorno virtual.
