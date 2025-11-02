# Guía de Despliegue - API de Mantenimiento

Esta guía cubre las opciones para desplegar la API en entornos de producción.

## Opciones de Despliegue

1. [Servidor con Uvicorn](#opción-1-servidor-con-uvicorn)
2. [Docker](#opción-2-docker)
3. [Windows Service](#opción-3-windows-service)
4. [Systemd (Linux)](#opción-4-systemd-linux)
5. [Nube (AWS/Azure/GCP)](#opción-5-nube)

---

## Opción 1: Servidor con Uvicorn

La forma más simple para entornos de desarrollo o uso interno.

### Configuración Básica

```bash
# Activar entorno virtual
.venv\Scripts\activate  # Windows
source .venv/bin/activate  # Linux/macOS

# Ejecutar servidor
uvicorn main:app --host 0.0.0.0 --port 8001
```

### Con Reinicio Automático (Desarrollo)

```bash
uvicorn main:app --host 0.0.0.0 --port 8001 --reload
```

### En Segundo Plano (Linux/macOS)

```bash
nohup uvicorn main:app --host 0.0.0.0 --port 8001 > api.log 2>&1 &
```

### Ventajas
- Simple y rápido
- Ideal para pruebas internas
- No requiere configuración adicional

### Desventajas
- No persiste después de reiniciar el servidor
- No se reinicia automáticamente si falla
- Menor rendimiento para alto tráfico

---

## Opción 2: Docker

Recomendado para despliegues reproducibles y escalables.

### Crear Dockerfile

Crear archivo `Dockerfile` en la raíz del proyecto:

```dockerfile
FROM python:3.12-slim

WORKDIR /app

# Instalar dependencias del sistema
RUN apt-get update && apt-get install -y \
    gcc \
    && rm -rf /var/lib/apt/lists/*

# Copiar requirements
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiar código de la aplicación
COPY app/ ./app/
COPY templates/ ./templates/
COPY static/ ./static/
COPY main.py .

# Puerto
EXPOSE 8001

# Comando de inicio
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8001"]
```

### Crear docker-compose.yml

```yaml
version: '3.8'

services:
  api:
    build: .
    container_name: api_mantenimiento
    ports:
      - "8001:8001"
    volumes:
      - ./shared_repo:/app/shared_repo
      - ./static:/app/static
      - ./templates:/app/templates
    environment:
      - SHARED_REPO_PATH=/app/shared_repo
      - API_PORT=8001
      - API_HOST=0.0.0.0
    restart: unless-stopped
```

### Construir y Ejecutar

```bash
# Construir imagen
docker-compose build

# Iniciar contenedor
docker-compose up -d

# Ver logs
docker-compose logs -f

# Detener
docker-compose down
```

### Ventajas
- Aislamiento completo
- Fácil de replicar en diferentes servidores
- Reinicio automático con `restart: unless-stopped`
- Fácil de actualizar

### Desventajas
- Requiere Docker instalado
- Mayor uso de recursos

---

## Opción 3: Windows Service

Para ejecutar la API como servicio de Windows.

### Usando NSSM (Non-Sucking Service Manager)

1. **Descargar NSSM**: [https://nssm.cc/download](https://nssm.cc/download)

2. **Extraer y abrir CMD como Administrador**

3. **Instalar servicio**:

```cmd
cd C:\ruta\a\nssm\win64
nssm install APIMantenimiento
```

4. **Configurar en la ventana que aparece**:

   - **Path**: `C:\API_Mantenimiento\API\.venv\Scripts\python.exe`
   - **Startup directory**: `C:\API_Mantenimiento\API`
   - **Arguments**: `-m uvicorn main:app --host 0.0.0.0 --port 8001`

5. **Iniciar servicio**:

```cmd
nssm start APIMantenimiento
```

### Gestionar el Servicio

```cmd
# Ver estado
nssm status APIMantenimiento

# Detener
nssm stop APIMantenimiento

# Reiniciar
nssm restart APIMantenimiento

# Eliminar servicio
nssm remove APIMantenimiento confirm
```

### Script PowerShell de Instalación

Crear `install_service.ps1`:

```powershell
# Requiere ejecutar como Administrador

$ServiceName = "APIMantenimiento"
$DisplayName = "API de Mantenimiento"
$Description = "API para generación de informes de mantenimiento"
$PythonPath = "C:\API_Mantenimiento\API\.venv\Scripts\python.exe"
$WorkingDir = "C:\API_Mantenimiento\API"
$Arguments = "-m uvicorn main:app --host 0.0.0.0 --port 8001"

# Instalar NSSM si no existe
if (-not (Test-Path "C:\nssm\win64\nssm.exe")) {
    Write-Host "NSSM no encontrado. Descargue desde https://nssm.cc/"
    exit
}

$NssmPath = "C:\nssm\win64\nssm.exe"

# Instalar servicio
& $NssmPath install $ServiceName $PythonPath $Arguments
& $NssmPath set $ServiceName AppDirectory $WorkingDir
& $NssmPath set $ServiceName DisplayName $DisplayName
& $NssmPath set $ServiceName Description $Description
& $NssmPath set $ServiceName Start SERVICE_AUTO_START

Write-Host "Servicio instalado correctamente"
Write-Host "Iniciar con: sc start $ServiceName"
```

### Ventajas
- Se inicia automáticamente al arrancar Windows
- Se reinicia automáticamente si falla
- Gestión centralizada con servicios de Windows

### Desventajas
- Solo Windows
- Requiere permisos de administrador

---

## Opción 4: Systemd (Linux)

Para servidores Linux con systemd.

### Crear Archivo de Servicio

Crear `/etc/systemd/system/api-mantenimiento.service`:

```ini
[Unit]
Description=API de Mantenimiento
After=network.target

[Service]
Type=simple
User=tu_usuario
Group=tu_grupo
WorkingDirectory=/home/tu_usuario/API
Environment="PATH=/home/tu_usuario/API/.venv/bin"
Environment="SHARED_REPO_PATH=/home/tu_usuario/API/shared_repo"
ExecStart=/home/tu_usuario/API/.venv/bin/uvicorn main:app --host 0.0.0.0 --port 8001
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
```

### Activar y Gestionar

```bash
# Recargar systemd
sudo systemctl daemon-reload

# Habilitar inicio automático
sudo systemctl enable api-mantenimiento

# Iniciar servicio
sudo systemctl start api-mantenimiento

# Ver estado
sudo systemctl status api-mantenimiento

# Ver logs
sudo journalctl -u api-mantenimiento -f

# Reiniciar
sudo systemctl restart api-mantenimiento

# Detener
sudo systemctl stop api-mantenimiento
```

### Ventajas
- Integración nativa con Linux
- Reinicio automático
- Gestión de logs con journald

### Desventajas
- Solo Linux con systemd
- Requiere permisos de root

---

## Opción 5: Nube

### AWS (Elastic Beanstalk)

1. **Crear archivo `.ebextensions/python.config`**:

```yaml
option_settings:
  aws:elasticbeanstalk:container:python:
    WSGIPath: main:app
```

2. **Desplegar**:

```bash
eb init -p python-3.12 api-mantenimiento
eb create api-mantenimiento-env
eb deploy
```

### Azure (App Service)

1. **Crear `startup.txt`**:

```
uvicorn main:app --host 0.0.0.0 --port 8000
```

2. **Desplegar con Azure CLI**:

```bash
az webapp up --name api-mantenimiento --runtime "PYTHON:3.12"
```

### Google Cloud (Cloud Run)

1. **Usar Dockerfile (ver Opción 2)**

2. **Desplegar**:

```bash
gcloud run deploy api-mantenimiento --source .
```

---

## Configuración de Producción

### Variables de Entorno Adicionales

Para producción, considerar:

```env
# .env
SHARED_REPO_PATH=/datos/shared_repo
API_PORT=8001
API_HOST=0.0.0.0

# Logs
LOG_LEVEL=info
LOG_FILE=/var/log/api-mantenimiento.log

# Seguridad
ALLOWED_HOSTS=api.miempresa.com,192.168.1.100
```

### Proxy Reverso (Nginx)

Configurar Nginx como proxy:

```nginx
server {
    listen 80;
    server_name api.miempresa.com;

    location / {
        proxy_pass http://127.0.0.1:8001;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }

    location /static {
        alias /home/usuario/API/static;
    }

    location /shared {
        alias /home/usuario/API/shared_repo;
    }
}
```

### HTTPS con Let's Encrypt

```bash
# Instalar certbot
sudo apt install certbot python3-certbot-nginx

# Obtener certificado
sudo certbot --nginx -d api.miempresa.com
```

### Firewall

Abrir puertos necesarios:

```bash
# Linux (UFW)
sudo ufw allow 8001/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp

# Windows (PowerShell como Admin)
New-NetFirewallRule -DisplayName "API Mantenimiento" -Direction Inbound -LocalPort 8001 -Protocol TCP -Action Allow
```

---

## Backup del Repositorio Compartido

Configurar backup automático del `shared_repo`:

### Script de Backup (Windows)

`backup.ps1`:

```powershell
$Source = "C:\API_Mantenimiento\API\shared_repo"
$Destination = "C:\Backups\shared_repo_$(Get-Date -Format 'yyyyMMdd_HHmmss')"

Copy-Item -Path $Source -Destination $Destination -Recurse

# Eliminar backups antiguos (más de 30 días)
Get-ChildItem "C:\Backups" -Directory | 
    Where-Object { $_.CreationTime -lt (Get-Date).AddDays(-30) } | 
    Remove-Item -Recurse -Force
```

### Script de Backup (Linux)

`backup.sh`:

```bash
#!/bin/bash
SOURCE="/home/usuario/API/shared_repo"
DEST="/backups/shared_repo_$(date +%Y%m%d_%H%M%S)"

rsync -av "$SOURCE" "$DEST"

# Eliminar backups antiguos (más de 30 días)
find /backups -type d -mtime +30 -exec rm -rf {} +
```

Programar con cron:

```bash
# Editar crontab
crontab -e

# Añadir (backup diario a las 2 AM)
0 2 * * * /home/usuario/API/backup.sh
```

---

## Monitorización

### Logs

Revisar logs regularmente:

```bash
# Uvicorn directo
tail -f api.log

# Docker
docker-compose logs -f

# Systemd
journalctl -u api-mantenimiento -f

# Windows Service (NSSM)
# Los logs se guardan en C:\API_Mantenimiento\API\logs
```

### Health Check

Crear endpoint de health check en `main.py`:

```python
@app.get("/health")
async def health_check():
    return {"status": "healthy"}
```

### Alertas

Configurar alertas para:
- Caídas del servicio
- Disco lleno (shared_repo)
- Alto uso de CPU/RAM

---

## Actualización

Para actualizar a una nueva versión:

```bash
# 1. Backup del shared_repo
# 2. Detener servicio
# 3. Actualizar código
git pull  # o copiar nuevos archivos

# 4. Activar entorno virtual
.venv\Scripts\activate

# 5. Actualizar dependencias
pip install -r requirements.txt --upgrade

# 6. Reiniciar servicio
```

---

## Checklist de Producción

- [ ] Entorno virtual creado
- [ ] Dependencias instaladas
- [ ] `.env` configurado correctamente
- [ ] shared_repo con estructura y logos
- [ ] Servicio configurado (Windows Service/Systemd)
- [ ] Firewall configurado
- [ ] Backup automático configurado
- [ ] Logs monitoreados
- [ ] Health check funcional
- [ ] Acceso probado desde red local
- [ ] Documentación entregada

---

## Soporte

Para problemas específicos de despliegue:
1. Revisar logs del servicio
2. Verificar permisos de archivos
3. Comprobar configuración de red/firewall
4. Consultar [INSTALL.md](INSTALL.md) para problemas de instalación
