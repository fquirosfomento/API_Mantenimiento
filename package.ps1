# ===================================================================
# Script de Empaquetado - API de Mantenimiento
# ===================================================================
# Este script crea un paquete ZIP listo para distribuir a terceros.
# Incluye todo el código necesario, documentación y archivos de ejemplo.
# Excluye archivos temporales, caché y el entorno virtual.
# ===================================================================

param(
    [string]$OutputPath = ".\API_Mantenimiento_Package.zip",
    [switch]$IncludeVenv = $false
)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Empaquetador API de Mantenimiento" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Obtener ruta del proyecto (carpeta actual)
$ProjectPath = Get-Location

Write-Host "[1/5] Verificando estructura del proyecto..." -ForegroundColor Yellow

# Verificar archivos esenciales
$EssentialFiles = @(
    "main.py",
    "requirements.txt",
    "README.md",
    "INSTALL.md",
    "DEPLOY.md",
    ".env.example"
)

$Missing = @()
foreach ($file in $EssentialFiles) {
    if (-not (Test-Path (Join-Path $ProjectPath $file))) {
        $Missing += $file
    }
}

if ($Missing.Count -gt 0) {
    Write-Host "ERROR: Faltan archivos esenciales:" -ForegroundColor Red
    $Missing | ForEach-Object { Write-Host "  - $_" -ForegroundColor Red }
    exit 1
}

Write-Host "  OK - Archivos esenciales encontrados" -ForegroundColor Green

# Verificar carpetas
$EssentialDirs = @(
    "app",
    "scripts",
    "static",
    "templates",
    "shared_repo"
)

foreach ($dir in $EssentialDirs) {
    if (-not (Test-Path (Join-Path $ProjectPath $dir))) {
        Write-Host "ERROR: Falta carpeta esencial: $dir" -ForegroundColor Red
        exit 1
    }
}

Write-Host "  OK - Estructura de carpetas correcta" -ForegroundColor Green

# Crear carpeta temporal para el empaquetado
$TempPath = Join-Path $env:TEMP "API_Mantenimiento_Package_$(Get-Date -Format 'yyyyMMdd_HHmmss')"
Write-Host ""
Write-Host "[2/5] Creando carpeta temporal..." -ForegroundColor Yellow
Write-Host "  $TempPath" -ForegroundColor Gray
New-Item -ItemType Directory -Path $TempPath -Force | Out-Null

# Lista de archivos/carpetas a incluir
$ToInclude = @(
    "app",
    "scripts",
    "static",
    "templates",
    "shared_repo",
    "main.py",
    "requirements.txt",
    "requirements_build.txt",
    "README.md",
    "INSTALL.md",
    "DEPLOY.md",
    "INSTALACION_AUTOMATICA.md",
    ".env.example",
    "install_auto.ps1",
    "build_exe.ps1",
    "package.ps1"
)

Write-Host ""
Write-Host "[3/5] Copiando archivos al paquete..." -ForegroundColor Yellow

foreach ($item in $ToInclude) {
    $SourcePath = Join-Path $ProjectPath $item
    $DestPath = Join-Path $TempPath $item
    
    if (Test-Path $SourcePath) {
        Write-Host "  Copiando: $item" -ForegroundColor Gray
        
        if (Test-Path $SourcePath -PathType Container) {
            # Es un directorio
            Copy-Item -Path $SourcePath -Destination $DestPath -Recurse -Force
        } else {
            # Es un archivo
            Copy-Item -Path $SourcePath -Destination $DestPath -Force
        }
    }
}

# Limpiar archivos innecesarios del paquete
Write-Host ""
Write-Host "[4/5] Limpiando archivos innecesarios..." -ForegroundColor Yellow

# Eliminar __pycache__
Get-ChildItem -Path $TempPath -Recurse -Directory -Filter "__pycache__" | 
    ForEach-Object { 
        Write-Host "  Eliminando: $($_.FullName)" -ForegroundColor Gray
        Remove-Item $_.FullName -Recurse -Force 
    }

# Eliminar archivos .pyc
Get-ChildItem -Path $TempPath -Recurse -Filter "*.pyc" | 
    ForEach-Object { 
        Write-Host "  Eliminando: $($_.Name)" -ForegroundColor Gray
        Remove-Item $_.FullName -Force 
    }

# Eliminar .env si existe (no queremos incluir configuración local)
$EnvPath = Join-Path $TempPath ".env"
if (Test-Path $EnvPath) {
    Write-Host "  Eliminando: .env" -ForegroundColor Gray
    Remove-Item $EnvPath -Force
}

# Limpiar shared_repo de archivos de prueba (conservar estructura)
$SharedRepoInPackage = Join-Path $TempPath "shared_repo"

# Limpiar informes de prueba
$InformesPath = Join-Path $SharedRepoInPackage "informes"
if (Test-Path $InformesPath) {
    Get-ChildItem $InformesPath -File | Where-Object { $_.Name -like "*test*" -or $_.Name -like "*PRUEBA*" } | 
        ForEach-Object { 
            Write-Host "  Eliminando informe de prueba: $($_.Name)" -ForegroundColor Gray
            Remove-Item $_.FullName -Force 
        }
}

# Limpiar JSON de prueba
$JsonPath = Join-Path $SharedRepoInPackage "json"
if (Test-Path $JsonPath) {
    Get-ChildItem $JsonPath -File | Where-Object { $_.Name -like "*test*" -or $_.Name -like "*PRUEBA*" } | 
        ForEach-Object { 
            Write-Host "  Eliminando JSON de prueba: $($_.Name)" -ForegroundColor Gray
            Remove-Item $_.FullName -Force 
        }
}

# Crear archivo README_PACKAGE.txt con instrucciones rápidas
$ReadmePackage = @"
========================================
  API DE MANTENIMIENTO - PAQUETE
========================================

OPCION 1: INSTALACION AUTOMATICA (RECOMENDADO)

1. Extraer este ZIP

2. Abrir PowerShell en la carpeta extraida

3. Ejecutar:
   .\install_auto.ps1

4. Seguir las instrucciones en pantalla

5. Al finalizar, ejecutar con:
   .\ejecutar.bat

OPCION 2: INSTALACION MANUAL

1. Extraer este ZIP en la ubicacion deseada

2. Abrir PowerShell o CMD en la carpeta extraida

3. Crear entorno virtual:
   python -m venv .venv

4. Activar entorno virtual:
   .venv\Scripts\activate

5. Instalar dependencias:
   pip install -r requirements.txt

6. Configurar:
   copy .env.example .env

7. Preparar repositorio:
   python scripts\create_shared_repo.py --shared-repo ./shared_repo

8. Ejecutar:
   python main.py

9. Acceder a:
   http://localhost:8001

========================================
OPCION 3: EJECUTABLE STANDALONE
========================================

Para crear ejecutable que NO requiere Python:

1. Instalar primero (Opcion 1 o 2)

2. Ejecutar:
   .\build_exe.ps1

3. Se crea: dist\API_Mantenimiento\

4. Distribuir esa carpeta (incluye .exe)

========================================
DOCUMENTACION COMPLETA:
========================================

- README.md: Descripcion general
- INSTALL.md: Instalacion manual detallada
- DEPLOY.md: Despliegue en produccion
- INSTALACION_AUTOMATICA.md: Instalacion automatica y ejecutable

========================================
SCRIPTS DISPONIBLES:
========================================

- install_auto.ps1: Instalacion automatica completa
- build_exe.ps1: Crear ejecutable standalone
- ejecutar.bat: Iniciar aplicacion (se crea tras instalar)
- package.ps1: Empaquetar para distribucion

========================================
SOPORTE:
========================================
Para problemas:
1. Revisar INSTALACION_AUTOMATICA.md
2. Revisar INSTALL.md
3. Verificar Python 3.12+ instalado

========================================
Generado: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')
========================================
"@

$ReadmePackagePath = Join-Path $TempPath "README_PACKAGE.txt"
Set-Content -Path $ReadmePackagePath -Value $ReadmePackage -Encoding UTF8

Write-Host "  OK - Archivos limpiados y documentacion anadida" -ForegroundColor Green

# Crear el ZIP
Write-Host ""
Write-Host "[5/5] Creando archivo ZIP..." -ForegroundColor Yellow

# Verificar que no existe ya el archivo de salida
if (Test-Path $OutputPath) {
    Write-Host "  ADVERTENCIA: El archivo ya existe y será sobrescrito" -ForegroundColor Yellow
    Write-Host "  $OutputPath" -ForegroundColor Gray
    Remove-Item $OutputPath -Force
}

# Comprimir
try {
    Compress-Archive -Path "$TempPath\*" -DestinationPath $OutputPath -CompressionLevel Optimal
    Write-Host "  OK - ZIP creado correctamente" -ForegroundColor Green
}
catch {
    Write-Host "  ERROR al crear ZIP: $_" -ForegroundColor Red
    exit 1
}

# Limpiar carpeta temporal
Write-Host ""
Write-Host "Limpiando archivos temporales..." -ForegroundColor Yellow
Remove-Item -Path $TempPath -Recurse -Force

# Información final
$ZipSize = (Get-Item $OutputPath).Length / 1MB
Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  ¡EMPAQUETADO COMPLETADO!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Archivo: $OutputPath" -ForegroundColor Cyan
Write-Host "Tamaño: $([math]::Round($ZipSize, 2)) MB" -ForegroundColor Cyan
Write-Host ""
Write-Host "Contenido del paquete:" -ForegroundColor White
Write-Host "  - Código fuente completo" -ForegroundColor Gray
Write-Host "  - Documentación (README, INSTALL, DEPLOY)" -ForegroundColor Gray
Write-Host "  - Scripts de utilidad" -ForegroundColor Gray
Write-Host "  - Estructura shared_repo con ejemplos" -ForegroundColor Gray
Write-Host "  - Archivo .env.example" -ForegroundColor Gray
Write-Host "  - README_PACKAGE.txt con inicio rápido" -ForegroundColor Gray
Write-Host ""
Write-Host "El paquete está listo para distribuir al tercero." -ForegroundColor Green
Write-Host ""
