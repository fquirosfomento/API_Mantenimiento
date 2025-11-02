# Guía de Instalación Automática y Ejecutable

Esta guía cubre las dos opciones automatizadas para instalar y distribuir la API:

1. **Instalación Automática** - Script que automatiza todo el proceso de instalación
2. **Ejecutable Standalone** - No requiere Python instalado

---

## Opción 1: Instalación Automática

### Descripción

El script `install_auto.ps1` automatiza completamente la instalación:
- ✅ Verifica Python
- ✅ Crea entorno virtual
- ✅ Instala todas las dependencias
- ✅ Configura variables de entorno
- ✅ Prepara el repositorio compartido
- ✅ Crea scripts de inicio (ejecutar.bat y ejecutar.ps1)
- ✅ Crea acceso directo en el escritorio (opcional)

### Requisitos

- Python 3.12 o superior instalado
- PowerShell 5.0 o superior

### Uso Básico

```powershell
# Ejecutar instalación automática
.\install_auto.ps1
```

El script hará todo automáticamente y al final preguntará si desea ejecutar la aplicación.

### Uso Avanzado

```powershell
# Instalar en ubicación específica
.\install_auto.ps1 -InstallPath "C:\MisAplicaciones\API"

# Especificar ruta del repositorio compartido
.\install_auto.ps1 -SharedRepoPath "D:\Datos\Informes"

# Proporcionar logo propio durante instalación
.\install_auto.ps1 -LogoPropio "C:\logos\mi_logo.png"

# No crear accesos directos
.\install_auto.ps1 -CreateShortcuts:$false

# Combinar opciones
.\install_auto.ps1 -SharedRepoPath "D:\Informes" -LogoPropio "C:\logo.png"
```

### Después de la Instalación

Una vez completada la instalación, puedes iniciar la aplicación de 3 formas:

1. **Doble clic en `ejecutar.bat`** (más simple)
2. **Ejecutar `.\ejecutar.ps1`** en PowerShell
3. **Acceso directo en el escritorio** (si se creó)

### Archivos Generados

```
API/
├── .venv/                    # Entorno virtual con Python
├── .env                      # Configuración (desde .env.example)
├── ejecutar.bat              # Script de inicio (Windows)
├── ejecutar.ps1              # Script de inicio (PowerShell)
└── Desktop/
    └── API Mantenimiento.lnk # Acceso directo (opcional)
```

### Ventajas

- ✅ Instalación en menos de 2 minutos
- ✅ Todo automatizado, sin pasos manuales
- ✅ Scripts de inicio creados automáticamente
- ✅ Ideal para usuarios con Python instalado

### Desventajas

- ❌ Requiere Python instalado en el sistema
- ❌ Cada usuario debe ejecutar la instalación

---

## Opción 2: Ejecutable Standalone

### Descripción

El script `build_exe.ps1` crea un ejecutable que **no requiere Python instalado**:
- ✅ Ejecutable .exe autocontenido
- ✅ Incluye Python embebido
- ✅ Incluye todas las dependencias
- ✅ Listo para distribuir

### Requisitos para BUILD

- Python 3.12 o superior instalado
- PowerShell 5.0 o superior
- Instalación previa completada (ejecutar `install_auto.ps1` primero)

### Crear el Ejecutable

```powershell
# 1. Instalar (si no está instalado)
.\install_auto.ps1

# 2. Construir ejecutable
.\build_exe.ps1
```

El proceso tarda varios minutos. Al finalizar, preguntará si desea crear un ZIP para distribución.

### Uso Avanzado del Build

```powershell
# Especificar directorio de salida
.\build_exe.ps1 -OutputDir "C:\Builds"

# Build con ventana de consola visible (recomendado)
.\build_exe.ps1 -Console

# Build sin ventana de consola (background)
.\build_exe.ps1 -Console:$false
```

### Estructura del Ejecutable

```
API_Mantenimiento/
├── API_Mantenimiento.exe     # Ejecutable principal
├── Iniciar_API.bat           # Script de inicio
├── LEEME.txt                 # Instrucciones
├── .env.example              # Plantilla de configuración
├── app/                      # Código de la aplicación
├── templates/                # Interfaz web
├── static/                   # Recursos web
├── shared_repo/              # Repositorio (con estructura)
└── _internal/                # Librerías Python embebidas
```

### Distribución al Tercero

#### Opción A: ZIP Automático

Al finalizar el build, responder "s" cuando pregunte:
```
Desea crear un ZIP para distribucion? (s/n): s
```

Se crea: `API_Mantenimiento_Ejecutable.zip`

#### Opción B: Manual

```powershell
# Comprimir carpeta dist/API_Mantenimiento
Compress-Archive -Path "dist\API_Mantenimiento" -DestinationPath "API_Ejecutable.zip"
```

### Uso por el Tercero

1. **Extraer** el ZIP en cualquier ubicación
2. **Ejecutar** `Iniciar_API.bat` o `API_Mantenimiento.exe`
3. **Acceder** a http://localhost:8001 en el navegador

**¡No requiere instalar Python!**

### Configuración del Ejecutable

El ejecutable busca configuración en `.env` (en la misma carpeta):

```env
SHARED_REPO_PATH=./shared_repo
API_PORT=8001
API_HOST=0.0.0.0
```

Si no existe `.env`, usa valores por defecto.

### Tamaño del Ejecutable

- **Carpeta completa**: ~80-100 MB
- **ZIP comprimido**: ~30-40 MB

El tamaño es mayor porque incluye Python embebido y todas las librerías.

### Ventajas

- ✅ No requiere Python instalado
- ✅ Funciona en cualquier Windows 10+
- ✅ Distribuir = copiar y ejecutar
- ✅ Ideal para usuarios finales sin conocimientos técnicos
- ✅ Todo autocontenido en una carpeta

### Desventajas

- ❌ Mayor tamaño (~100 MB vs ~5 MB del código fuente)
- ❌ Tarda más en iniciar (5-10 segundos vs 1-2 segundos)
- ❌ Requiere rebuild para actualizar código
- ❌ Solo Windows (para Linux/Mac usar otro método)

---

## Comparación de Opciones

| Característica | Instalación Auto | Ejecutable Standalone |
|----------------|------------------|----------------------|
| Requiere Python | ✅ Sí (3.12+) | ❌ No |
| Tiempo instalación | 1-2 minutos | 0 (solo extraer) |
| Tamaño distribución | ~5 MB | ~100 MB |
| Facilidad para usuario | Media | Muy fácil |
| Actualización | Fácil (git pull) | Rebuild completo |
| Plataformas | Windows/Linux/Mac | Solo Windows |
| Inicio aplicación | 1-2 seg | 5-10 seg |
| Ideal para | Desarrollo/IT | Usuarios finales |

---

## Escenarios de Uso

### Escenario 1: Distribución Interna (IT)

**Recomendación**: Instalación Automática

```powershell
# Distribuir:
# - Código fuente (ZIP)
# - Documento: "Ejecutar install_auto.ps1"

# Usuarios IT pueden instalar en 1 minuto
.\install_auto.ps1
```

**Ventajas**:
- Fácil actualizar (solo copiar archivos nuevos)
- Menor tamaño de distribución
- Rendimiento óptimo

### Escenario 2: Distribución a Usuario Final

**Recomendación**: Ejecutable Standalone

```powershell
# Build:
.\build_exe.ps1

# Distribuir:
# - API_Mantenimiento_Ejecutable.zip
# - Documento: "Extraer y ejecutar Iniciar_API.bat"
```

**Ventajas**:
- Usuario no necesita instalar nada
- Funciona inmediatamente
- Sin problemas de dependencias

### Escenario 3: Producción (Servidor)

**Recomendación**: Instalación Automática + Systemd/Windows Service

Ver [DEPLOY.md](DEPLOY.md) para configuración de servicios.

---

## Solución de Problemas

### Instalación Automática

**Error: "Python no está instalado"**
```powershell
# Solución:
# 1. Instalar Python desde python.org
# 2. Marcar "Add Python to PATH" durante instalación
# 3. Reiniciar PowerShell
# 4. Ejecutar install_auto.ps1 nuevamente
```

**Error: "No se puede ejecutar scripts"**
```powershell
# Solución:
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

# Luego ejecutar:
.\install_auto.ps1
```

**Error: "Pip install falló"**
```powershell
# Solución:
# 1. Verificar conexión a internet
# 2. Actualizar pip:
python -m pip install --upgrade pip

# 3. Reinstalar:
.\install_auto.ps1
```

### Build de Ejecutable

**Error: "Entorno virtual no encontrado"**
```powershell
# Solución:
# Primero ejecutar instalación:
.\install_auto.ps1

# Luego build:
.\build_exe.ps1
```

**Error: "PyInstaller failed"**
```powershell
# Solución:
# 1. Activar entorno virtual
.venv\Scripts\Activate.ps1

# 2. Reinstalar PyInstaller
pip uninstall pyinstaller
pip install pyinstaller==6.3.0

# 3. Intentar build nuevamente
.\build_exe.ps1
```

**Ejecutable muy grande**
```
Normal: El ejecutable incluye Python y todas las librerías.
Tamaño típico: 80-100 MB
ZIP comprimido: 30-40 MB
```

### Ejecutable

**Error: "Address already in use"**
```
Solución:
1. Crear archivo .env en la misma carpeta del .exe
2. Añadir: API_PORT=9000
3. Reiniciar ejecutable
```

**Error: "No se puede encontrar shared_repo"**
```
Solución:
Verificar que existe carpeta shared_repo junto al .exe
Si no existe, copiarla del proyecto original
```

---

## Actualización

### Actualizar Instalación Automática

```powershell
# 1. Obtener código nuevo
git pull  # o copiar archivos nuevos

# 2. Activar entorno
.venv\Scripts\Activate.ps1

# 3. Actualizar dependencias
pip install -r requirements.txt --upgrade

# 4. Reiniciar aplicación
.\ejecutar.bat
```

### Actualizar Ejecutable

```powershell
# 1. Actualizar código fuente
git pull

# 2. Rebuild
.\build_exe.ps1

# 3. Distribuir nuevo ZIP
```

---

## Scripts Disponibles

| Script | Descripción | Uso |
|--------|-------------|-----|
| `install_auto.ps1` | Instalación automática completa | `.\install_auto.ps1` |
| `build_exe.ps1` | Crear ejecutable standalone | `.\build_exe.ps1` |
| `package.ps1` | Empaquetar código fuente | `.\package.ps1` |
| `ejecutar.bat` | Iniciar aplicación (Windows) | Doble clic |
| `ejecutar.ps1` | Iniciar aplicación (PowerShell) | `.\ejecutar.ps1` |

---

## Preguntas Frecuentes

**¿Cuál opción debo usar?**
- Usuario técnico/IT: Instalación Automática
- Usuario final: Ejecutable Standalone

**¿El ejecutable funciona sin internet?**
Sí, el ejecutable no requiere conexión a internet.

**¿Puedo mover el ejecutable a otra carpeta?**
Sí, pero debes mover la carpeta completa (no solo el .exe).

**¿El ejecutable funciona en Windows 7?**
No, requiere Windows 10 o superior.

**¿Puedo crear ejecutable para Linux/Mac?**
Sí, pero debes usar PyInstaller en cada plataforma.

**¿Cómo actualizo el ejecutable?**
Debes hacer rebuild con el código nuevo.

**¿Los datos se conservan al actualizar?**
Sí, si mantienes el `shared_repo`.

---

## Siguiente Paso

### Para Desarrollo/IT
```powershell
.\install_auto.ps1
```

### Para Distribución a Usuarios
```powershell
.\install_auto.ps1
.\build_exe.ps1
# Distribuir: API_Mantenimiento_Ejecutable.zip
```

---

## Soporte

Para más información:
- [README.md](README.md) - Descripción general
- [INSTALL.md](INSTALL.md) - Instalación manual
- [DEPLOY.md](DEPLOY.md) - Despliegue en producción
