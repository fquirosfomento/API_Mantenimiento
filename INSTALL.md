# Guía de Instalación - API de Mantenimiento

Esta guía te ayudará a instalar y configurar la API de Mantenimiento paso a paso.

## Requisitos del Sistema

### Software Necesario

- **Python 3.12 o superior**: [Descargar Python](https://www.python.org/downloads/)
  - Durante la instalación, marcar "Add Python to PATH"
- **Git** (opcional): Para clonar el repositorio
- **Navegador web moderno**: Chrome, Firefox, Edge

### Verificar Instalaciones

Abrir una terminal (CMD o PowerShell en Windows) y ejecutar:

```bash
python --version
# Debe mostrar: Python 3.12.x o superior

pip --version
# Debe mostrar la versión de pip
```

## Instalación Paso a Paso

### 1. Obtener el Código

#### Opción A: Desde archivo ZIP
```bash
# Extraer el archivo ZIP en la ubicación deseada
# Por ejemplo: C:\API_Mantenimiento\
```

#### Opción B: Desde Git (si aplica)
```bash
git clone <URL_DEL_REPOSITORIO>
cd API
```

### 2. Crear Entorno Virtual

El entorno virtual aísla las dependencias del proyecto.

```bash
# Navegar al directorio del proyecto
cd C:\API_Mantenimiento\API

# Crear entorno virtual
python -m venv .venv
```

### 3. Activar Entorno Virtual

#### Windows (PowerShell)
```powershell
.venv\Scripts\Activate.ps1
```

Si aparece error de permisos, ejecutar primero:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

#### Windows (CMD)
```cmd
.venv\Scripts\activate.bat
```

#### Linux/macOS
```bash
source .venv/bin/activate
```

**Verificar activación**: El prompt debe mostrar `(.venv)` al inicio.

### 4. Instalar Dependencias

Con el entorno virtual activado:

```bash
pip install -r requirements.txt
```

Este comando instalará:
- FastAPI 1.0.0
- Uvicorn 0.30.0
- ReportLab 4.0.7
- Pillow 10.3.0
- python-multipart 0.0.9

### 5. Configurar Variables de Entorno

```bash
# Copiar el archivo de ejemplo
copy .env.example .env  # Windows
# o
cp .env.example .env    # Linux/macOS
```

Editar `.env` con un editor de texto:

```env
# Ruta al repositorio compartido
# Puede ser relativa (./shared_repo) o absoluta (C:\datos\shared_repo)
SHARED_REPO_PATH=./shared_repo

# Puerto donde se ejecutará la API
API_PORT=8001

# Host (0.0.0.0 para acceso desde red, 127.0.0.1 solo local)
API_HOST=0.0.0.0
```

### 6. Preparar el Repositorio Compartido

El repositorio compartido almacena logos, fotografías e informes generados.

#### Opción A: Usar el repositorio incluido

Si el proyecto ya incluye `shared_repo/` con logos y estructura, no es necesario hacer nada.

#### Opción B: Crear desde cero

```bash
python scripts/create_shared_repo.py --shared-repo ./shared_repo --logo_propio C:\ruta\a\tu\logo.png
```

Parámetros:
- `--shared-repo`: Ruta donde crear el repositorio
- `--logo_propio`: (Opcional) Ruta a tu logo personalizado

#### Estructura resultante:

```
shared_repo/
├── fotos_informes/   # Se crearán subdirectorios automáticamente
├── informes/         # PDFs generados
├── json/             # JSON generados
├── logos/            # Colocar logo_empresa.png y logo_propio.png aquí
└── portada/          # Colocar fotos generales de instrumentos aquí
```

### 7. Añadir Logos

Colocar los siguientes archivos en `shared_repo/logos/`:

- **`logo_empresa.png`**: Logo de la empresa (aparece arriba izquierda)
- **`logo_propio.png`**: Logo propio (aparece arriba derecha)

Formatos soportados: PNG, JPG, JPEG

### 8. Añadir Fotografías de Portada (Opcional)

Para cada instrumento, colocar una foto general en `shared_repo/portada/`:

```
Formato: {INSTRUMENTO}_general.jpg

Ejemplos:
- ESTACION001_general.jpg
- ESTACION002_general.jpg
- EQUIPO_X_general.jpg
```

Si no existe foto de portada para un instrumento, el PDF se generará sin ella.

### 9. Verificar Instalación

Ejecutar el servidor:

```bash
python main.py
```

Debe aparecer:

```
INFO:     Started server process [xxxx]
INFO:     Waiting for application startup.
INFO:     Application startup complete.
INFO:     Uvicorn running on http://0.0.0.0:8001 (Press CTRL+C to quit)
```

### 10. Probar la Aplicación

1. Abrir navegador web
2. Ir a: `http://localhost:8001`
3. Debe aparecer el formulario de mantenimiento

## Configuración Avanzada

### Cambiar el Puerto

Si el puerto 8001 está en uso:

1. Editar `.env`:
```env
API_PORT=9000  # o cualquier puerto disponible
```

2. Acceder a: `http://localhost:9000`

### Usar Ruta Absoluta para shared_repo

Si deseas almacenar archivos en otra ubicación:

1. Editar `.env`:
```env
SHARED_REPO_PATH=C:\Datos\Informes_Mantenimiento
```

2. Ejecutar script de creación:
```bash
python scripts/create_shared_repo.py --shared-repo "C:\Datos\Informes_Mantenimiento"
```

### Acceso desde Otros Dispositivos en la Red

Para acceder desde otros ordenadores/tablets en la misma red:

1. Verificar que `.env` tenga:
```env
API_HOST=0.0.0.0
```

2. Obtener IP del servidor:
```bash
# Windows
ipconfig

# Linux/macOS
ifconfig
```

3. Desde otros dispositivos, acceder a:
```
http://<IP_DEL_SERVIDOR>:8001
```

Por ejemplo: `http://192.168.1.100:8001`

## Solución de Problemas

### Error: "python no se reconoce como comando"

**Solución**: Python no está en el PATH del sistema.
- Reinstalar Python y marcar "Add Python to PATH"
- O añadir manualmente Python al PATH del sistema

### Error: "No module named 'fastapi'"

**Solución**: Dependencias no instaladas o entorno virtual no activado.
```bash
# Activar entorno virtual
.venv\Scripts\activate

# Reinstalar dependencias
pip install -r requirements.txt
```

### Error: "Address already in use"

**Solución**: El puerto 8001 está en uso.
- Cambiar `API_PORT` en `.env` a otro puerto
- O cerrar la aplicación que usa ese puerto

### Error: "Permission denied" al activar entorno virtual (Windows)

**Solución**: Política de ejecución de PowerShell.
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### PDF sin logos o foto de portada

**Solución**: Verificar que existen los archivos:
- `shared_repo/logos/logo_empresa.png`
- `shared_repo/logos/logo_propio.png`
- `shared_repo/portada/{INSTRUMENTO}_general.jpg`

### Fotografías no se guardan

**Solución**: Verificar permisos de escritura en `shared_repo/fotos_informes/`

## Actualización

Para actualizar a una nueva versión:

```bash
# Activar entorno virtual
.venv\Scripts\activate

# Actualizar dependencias
pip install -r requirements.txt --upgrade

# Reiniciar el servidor
python main.py
```

## Desinstalación

Para eliminar completamente la aplicación:

```bash
# 1. Desactivar entorno virtual
deactivate

# 2. Eliminar carpeta del proyecto
# Windows: Supr o Shift+Supr
# Linux/macOS: rm -rf /ruta/al/proyecto
```

Nota: El `shared_repo` contiene todos los informes generados. Hacer backup antes de eliminar.

## Siguiente Paso

Una vez instalado, consultar:
- [README.md](README.md) - Uso de la aplicación
- [DEPLOY.md](DEPLOY.md) - Despliegue en producción
