# ===================================================================
# INSTALADOR AUTOMATICO - API DE MANTENIMIENTO
# ===================================================================
# Este script automatiza completamente la instalacion:
# - Verifica Python
# - Crea entorno virtual
# - Instala dependencias
# - Configura .env
# - Prepara shared_repo
# - Ofrece crear accesos directos
# ===================================================================

param(
    [string]$InstallPath = $PWD,
    [string]$SharedRepoPath = ".\shared_repo",
    [string]$LogoPropio = "",
    [switch]$CreateShortcuts = $true
)

$ErrorActionPreference = "Stop"

# Colores
function Write-Success { param($msg) Write-Host $msg -ForegroundColor Green }
function Write-Info { param($msg) Write-Host $msg -ForegroundColor Cyan }
function Write-Warning2 { param($msg) Write-Host $msg -ForegroundColor Yellow }
function Write-Error2 { param($msg) Write-Host $msg -ForegroundColor Red }

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  INSTALADOR AUTOMATICO" -ForegroundColor Cyan
Write-Host "  API de Mantenimiento v1.0" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# ===================================================================
# PASO 1: Verificar Python
# ===================================================================
Write-Info "[1/8] Verificando Python..."

try {
    $pythonVersion = python --version 2>&1
    if ($LASTEXITCODE -ne 0) { throw }
    Write-Success "  OK - Python encontrado: $pythonVersion"
    
    # Verificar version minima (3.12)
    $versionMatch = $pythonVersion -match "Python (\d+)\.(\d+)"
    if ($versionMatch) {
        $major = [int]$Matches[1]
        $minor = [int]$Matches[2]
        
        if ($major -lt 3 -or ($major -eq 3 -and $minor -lt 12)) {
            Write-Warning2 "  ADVERTENCIA: Se recomienda Python 3.12 o superior"
            Write-Warning2 "  Version actual: $pythonVersion"
            $continue = Read-Host "  Desea continuar de todos modos? (s/n)"
            if ($continue -ne "s") { exit 1 }
        }
    }
}
catch {
    Write-Error2 "  ERROR: Python no esta instalado o no esta en PATH"
    Write-Host ""
    Write-Host "  Soluciones:" -ForegroundColor Yellow
    Write-Host "  1. Instalar Python desde: https://www.python.org/downloads/" -ForegroundColor Gray
    Write-Host "  2. Durante instalacion, marcar 'Add Python to PATH'" -ForegroundColor Gray
    Write-Host "  3. Reiniciar PowerShell y volver a ejecutar este script" -ForegroundColor Gray
    exit 1
}

# ===================================================================
# PASO 2: Crear entorno virtual
# ===================================================================
Write-Info "[2/8] Creando entorno virtual..."

$venvPath = Join-Path $InstallPath ".venv"

if (Test-Path $venvPath) {
    Write-Warning2 "  Entorno virtual ya existe"
    $recreate = Read-Host "  Desea recrearlo? (s/n)"
    if ($recreate -eq "s") {
        Remove-Item $venvPath -Recurse -Force
        python -m venv $venvPath
        Write-Success "  OK - Entorno virtual recreado"
    }
    else {
        Write-Info "  Usando entorno virtual existente"
    }
}
else {
    python -m venv $venvPath
    Write-Success "  OK - Entorno virtual creado en: .venv"
}

# ===================================================================
# PASO 3: Activar entorno virtual e instalar dependencias
# ===================================================================
Write-Info "[3/8] Instalando dependencias..."

$activateScript = Join-Path $venvPath "Scripts\Activate.ps1"
$pipExe = Join-Path $venvPath "Scripts\pip.exe"

if (-not (Test-Path $pipExe)) {
    Write-Error2 "  ERROR: No se pudo crear el entorno virtual correctamente"
    exit 1
}

Write-Host "  Instalando paquetes Python..." -ForegroundColor Gray
& $pipExe install -r (Join-Path $InstallPath "requirements.txt") --quiet --disable-pip-version-check

if ($LASTEXITCODE -eq 0) {
    Write-Success "  OK - Dependencias instaladas"
}
else {
    Write-Error2 "  ERROR: Fallo la instalacion de dependencias"
    exit 1
}

# ===================================================================
# PASO 4: Configurar .env
# ===================================================================
Write-Info "[4/8] Configurando variables de entorno..."

$envPath = Join-Path $InstallPath ".env"
$envExamplePath = Join-Path $InstallPath ".env.example"

if (Test-Path $envPath) {
    Write-Warning2 "  Archivo .env ya existe"
    $overwrite = Read-Host "  Desea sobrescribirlo? (s/n)"
    if ($overwrite -ne "s") {
        Write-Info "  Manteniendo .env existente"
    }
    else {
        Copy-Item $envExamplePath $envPath -Force
        Write-Success "  OK - Archivo .env creado desde .env.example"
    }
}
else {
    Copy-Item $envExamplePath $envPath -Force
    Write-Success "  OK - Archivo .env creado"
}

# Actualizar SHARED_REPO_PATH si se especifico
if ($SharedRepoPath -ne ".\shared_repo") {
    $content = Get-Content $envPath
    $content = $content -replace "SHARED_REPO_PATH=.*", "SHARED_REPO_PATH=$SharedRepoPath"
    Set-Content -Path $envPath -Value $content
    Write-Info "  SHARED_REPO_PATH actualizado a: $SharedRepoPath"
}

# ===================================================================
# PASO 5: Preparar shared_repo
# ===================================================================
Write-Info "[5/8] Preparando repositorio compartido..."

$pythonExe = Join-Path $venvPath "Scripts\python.exe"
$createRepoScript = Join-Path $InstallPath "scripts\create_shared_repo.py"

if ($LogoPropio -ne "") {
    & $pythonExe $createRepoScript --shared-repo $SharedRepoPath --logo_propio $LogoPropio
}
else {
    & $pythonExe $createRepoScript --shared-repo $SharedRepoPath
}

if ($LASTEXITCODE -eq 0) {
    Write-Success "  OK - Repositorio compartido preparado"
}
else {
    Write-Warning2 "  ADVERTENCIA: Hubo un problema al crear el repositorio"
}

# ===================================================================
# PASO 6: Verificar estructura de carpetas
# ===================================================================
Write-Info "[6/8] Verificando estructura..."

$requiredDirs = @("app", "static", "templates", "scripts", $SharedRepoPath)
$allOk = $true

foreach ($dir in $requiredDirs) {
    $fullPath = Join-Path $InstallPath $dir
    if (Test-Path $fullPath) {
        Write-Host "  OK - $dir" -ForegroundColor Gray
    }
    else {
        Write-Error2 "  ERROR - Falta: $dir"
        $allOk = $false
    }
}

if ($allOk) {
    Write-Success "  OK - Estructura correcta"
}
else {
    Write-Error2 "  ERROR: Estructura incompleta"
    exit 1
}

# ===================================================================
# PASO 7: Crear scripts de inicio
# ===================================================================
Write-Info "[7/8] Creando scripts de inicio..."

# Script BAT para ejecutar
$runBat = @"
@echo off
cd /d "%~dp0"
call .venv\Scripts\activate.bat
python main.py
pause
"@

$runBatPath = Join-Path $InstallPath "ejecutar.bat"
Set-Content -Path $runBatPath -Value $runBat
Write-Success "  OK - ejecutar.bat creado"

# Script PowerShell para ejecutar
$runPs1 = @"
`$scriptPath = Split-Path -Parent `$MyInvocation.MyCommand.Path
Set-Location `$scriptPath
& "`.venv\Scripts\Activate.ps1"
python main.py
"@

$runPs1Path = Join-Path $InstallPath "ejecutar.ps1"
Set-Content -Path $runPs1Path -Value $runPs1
Write-Success "  OK - ejecutar.ps1 creado"

# ===================================================================
# PASO 8: Crear accesos directos (opcional)
# ===================================================================
if ($CreateShortcuts) {
    Write-Info "[8/8] Creando accesos directos..."
    
    try {
        $WshShell = New-Object -ComObject WScript.Shell
        
        # Acceso directo en el escritorio
        $desktopPath = [Environment]::GetFolderPath("Desktop")
        $shortcutPath = Join-Path $desktopPath "API Mantenimiento.lnk"
        $shortcut = $WshShell.CreateShortcut($shortcutPath)
        $shortcut.TargetPath = $runBatPath
        $shortcut.WorkingDirectory = $InstallPath
        $shortcut.Description = "API de Mantenimiento"
        $shortcut.Save()
        
        Write-Success "  OK - Acceso directo creado en el escritorio"
    }
    catch {
        Write-Warning2 "  ADVERTENCIA: No se pudo crear el acceso directo"
    }
}
else {
    Write-Info "[8/8] Omitiendo accesos directos..."
}

# ===================================================================
# RESUMEN FINAL
# ===================================================================
Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  INSTALACION COMPLETADA" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "La API de Mantenimiento esta lista para usar." -ForegroundColor White
Write-Host ""
Write-Host "INICIO RAPIDO:" -ForegroundColor Cyan
Write-Host ""
Write-Host "  Opcion 1: Doble clic en 'ejecutar.bat'" -ForegroundColor Yellow
Write-Host "  Opcion 2: Ejecutar '.\ejecutar.ps1' en PowerShell" -ForegroundColor Yellow
Write-Host "  Opcion 3: python main.py (con entorno activado)" -ForegroundColor Yellow
Write-Host ""
Write-Host "ACCESO WEB:" -ForegroundColor Cyan
Write-Host "  http://localhost:8001" -ForegroundColor White
Write-Host ""
Write-Host "CONFIGURACION:" -ForegroundColor Cyan
Write-Host "  - Variables de entorno: .env" -ForegroundColor Gray
Write-Host "  - Repositorio compartido: $SharedRepoPath" -ForegroundColor Gray
Write-Host ""
Write-Host "PROXIMOS PASOS:" -ForegroundColor Cyan
Write-Host "  1. Anadir logos en: $SharedRepoPath\logos\" -ForegroundColor Gray
Write-Host "     - logo_empresa.png" -ForegroundColor Gray
Write-Host "     - logo_propio.png" -ForegroundColor Gray
Write-Host ""
Write-Host "  2. Anadir fotos de portada en: $SharedRepoPath\portada\" -ForegroundColor Gray
Write-Host "     - {INSTRUMENTO}_general.jpg" -ForegroundColor Gray
Write-Host ""
Write-Host "  3. Ejecutar la aplicacion con 'ejecutar.bat'" -ForegroundColor Gray
Write-Host ""
Write-Host "DOCUMENTACION:" -ForegroundColor Cyan
Write-Host "  - README.md: Descripcion general" -ForegroundColor Gray
Write-Host "  - INSTALL.md: Guia detallada" -ForegroundColor Gray
Write-Host "  - DEPLOY.md: Opciones de despliegue" -ForegroundColor Gray
Write-Host ""
Write-Success "Instalacion completada con exito!"
Write-Host ""

# Preguntar si desea ejecutar ahora
$ejecutar = Read-Host "Desea ejecutar la aplicacion ahora? (s/n)"
if ($ejecutar -eq "s") {
    Write-Info "Iniciando aplicacion..."
    Write-Host ""
    & $runBatPath
}
