FROM python:3.12-slim

# Crear usuario no root para ejecución más segura
RUN useradd -m appuser || true

WORKDIR /app

# Instalar dependencias del sistema necesarias
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Copiar requirements y instalar
COPY requirements.txt ./
RUN python -m pip install --upgrade pip setuptools wheel
RUN python -m pip install --no-cache-dir -r requirements.txt

# Copiar el código
COPY . /app

# Directorio que se montará como shared_repo (datos persistentes)
VOLUME ["/shared_repo"]

ENV SHARED_REPO_PATH=/shared_repo
ENV API_HOST=0.0.0.0
ENV API_PORT=8001

EXPOSE 8001

# Ejecutar Uvicorn (main.py debe exponer la app ASGI como 'app')
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8001"]
