# ===================================================================
# BUILD EJECUTABLE - API DE MANTENIMIENTO
# ===================================================================
# Este script crea un ejecutable standalone usando PyInstaller.
# No requiere Python instalado en el sistema de destino.
# ===================================================================

param(
    [string]$OutputDir = ".\dist",
    [switch]$OneFile = $false,
    [switch]$Console = $true,
    [switch]$CreateZip = $false
)

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  BUILD EJECUTABLE STANDALONE" -ForegroundColor Cyan
Write-Host "  API de Mantenimiento v1.0" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# ===================================================================
# PASO 1: Verificar entorno virtual
# ===================================================================
Write-Host "[1/6] Verificando entorno virtual..." -ForegroundColor Yellow

if (-not (Test-Path ".venv\Scripts\python.exe")) {
    Write-Host "  ERROR: No se encontro el entorno virtual" -ForegroundColor Red
    Write-Host "  Ejecute primero: .\install_auto.ps1" -ForegroundColor Gray
    exit 1
}

$pythonExe = ".venv\Scripts\python.exe"
$pipExe = ".venv\Scripts\pip.exe"

Write-Host "  OK - Entorno virtual encontrado" -ForegroundColor Green

# ===================================================================
# PASO 2: Instalar PyInstaller
# ===================================================================
Write-Host "[2/6] Instalando PyInstaller..." -ForegroundColor Yellow

& $pythonExe -m pip install pyinstaller --quiet --disable-pip-version-check

if ($LASTEXITCODE -eq 0) {
    Write-Host "  OK - PyInstaller instalado" -ForegroundColor Green
}
else {
    Write-Host "  ERROR: Fallo la instalacion de PyInstaller" -ForegroundColor Red
    exit 1
}

# ===================================================================
# PASO 3: Crear spec file para PyInstaller
# ===================================================================
Write-Host "[3/6] Creando configuracion de build..." -ForegroundColor Yellow

$specContent = @"
# -*- mode: python ; coding: utf-8 -*-

block_cipher = None

a = Analysis(
    ['main.py'],
    pathex=[],
    binaries=[],
    datas=[
        ('app', 'app'),
        ('templates', 'templates'),
        ('static', 'static'),
        ('.env.example', '.'),
    ],
    hiddenimports=[
        'uvicorn.logging',
        'uvicorn.loops',
        'uvicorn.loops.auto',
        'uvicorn.protocols',
        'uvicorn.protocols.http',
        'uvicorn.protocols.http.auto',
        'uvicorn.protocols.websockets',
        'uvicorn.protocols.websockets.auto',
        'uvicorn.lifespan',
        'uvicorn.lifespan.on',
    ],
    hookspath=[],
    hooksconfig={},
    runtime_hooks=[],
    excludes=[],
    win_no_prefer_redirects=False,
    win_private_assemblies=False,
    cipher=block_cipher,
    noarchive=False,
)

pyz = PYZ(a.pure, a.zipped_data, cipher=block_cipher)

exe = EXE(
    pyz,
    a.scripts,
    [],
    exclude_binaries=True,
    name='API_Mantenimiento',
    debug=False,
    bootloader_ignore_signals=False,
    strip=False,
    upx=True,
    console=$($Console.ToString().ToLower()),
    disable_windowed_traceback=False,
    argv_emulation=False,
    target_arch=None,
    codesign_identity=None,
    entitlements_file=None,
    icon=None,
)

coll = COLLECT(
    exe,
    a.binaries,
    a.zipfiles,
    a.datas,
    strip=False,
    upx=True,
    upx_exclude=[],
    name='API_Mantenimiento',
)
"@

$specPath = "api_mantenimiento.spec"
Set-Content -Path $specPath -Value $specContent
Write-Host "  OK - Archivo .spec creado" -ForegroundColor Green

# ===================================================================
# PASO 4: Ejecutar PyInstaller
# ===================================================================
Write-Host "[4/6] Compilando aplicacion (esto puede tardar varios minutos)..." -ForegroundColor Yellow

$pyinstallerExe = "$pythonExe -m PyInstaller"

& $pythonExe -m PyInstaller $specPath --distpath $OutputDir --clean --noconfirm

if ($LASTEXITCODE -eq 0) {
    Write-Host "  OK - Compilacion completada" -ForegroundColor Green
}
else {
    Write-Host "  ERROR: Fallo la compilacion" -ForegroundColor Red
    exit 1
}

# ===================================================================
# PASO 5: Crear README para distribucion
# ===================================================================
Write-Host "[5/6] Creando documentacion para distribucion..." -ForegroundColor Yellow

$readmeContent = @"
========================================
  API DE MANTENIMIENTO v1.0
  EJECUTABLE STANDALONE
========================================

INICIO RAPIDO:

1. Ejecutar 'API_Mantenimiento.exe'

2. Esperar a que aparezca el mensaje:
   "Uvicorn running on http://0.0.0.0:8001"

3. Abrir navegador en:
   http://localhost:8001

4. Para detener: Cerrar la ventana de consola

========================================
CONFIGURACION:
========================================

El ejecutable busca configuracion en:
- .env (en la misma carpeta del ejecutable)
- Si no existe, usa valores por defecto

Para personalizar:
1. Copiar '.env.example' a '.env'
2. Editar '.env' con editor de texto
3. Reiniciar el ejecutable

========================================
REPOSITORIO COMPARTIDO:
========================================

El ejecutable usa 'shared_repo' en la misma carpeta.

Anadir logos:
- shared_repo\logos\logo_empresa.png
- shared_repo\logos\logo_propio.png

Anadir fotos de portada:
- shared_repo\portada\{INSTRUMENTO}_general.jpg

Los informes se guardan en:
- shared_repo\informes\ (PDFs)
- shared_repo\json\ (JSON)
- shared_repo\fotos_informes\ (Fotografias)

========================================
REQUISITOS:
========================================

- Windows 10 o superior
- 100 MB espacio en disco
- Puerto 8001 disponible

No requiere Python instalado.

========================================
SOLUCIONES A PROBLEMAS:
========================================

ERROR: "Address already in use"
- El puerto 8001 esta ocupado
- Solucion: Cambiar API_PORT en .env

ERROR: No aparece la interfaz web
- Verificar que el ejecutable esta corriendo
- Verificar URL: http://localhost:8001
- Revisar firewall de Windows

ERROR: PDFs sin logos
- Verificar que existen archivos en shared_repo\logos\

========================================
SOPORTE:
========================================

Para mas informacion consultar documentacion completa:
- README.md
- INSTALL.md
- DEPLOY.md

========================================
Generado: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')
========================================
"@

$distPath = Join-Path $OutputDir "API_Mantenimiento"
$readmePath = Join-Path $distPath "LEEME.txt"
Set-Content -Path $readmePath -Value $readmeContent -Encoding UTF8

Write-Host "  OK - LEEME.txt creado" -ForegroundColor Green

# Crear estructura de shared_repo vacia en la distribucion (no se empaqueta el contenido)
$sharedRepoPath = Join-Path $distPath "shared_repo"
foreach ($dir in @("logos","portada","informes","json","fotos_informes")) {
    $p = Join-Path $sharedRepoPath $dir
    if (-not (Test-Path $p)) {
        New-Item -ItemType Directory -Path $p | Out-Null
    }
}
Write-Host "  OK - Estructura shared_repo creada" -ForegroundColor Green

# ===================================================================
# PASO 6: Crear launcher.bat
# ===================================================================
Write-Host "[6/6] Creando script de inicio..." -ForegroundColor Yellow

$launcherContent = @"
@echo off
title API de Mantenimiento
echo ========================================
echo   API DE MANTENIMIENTO
echo ========================================
echo.
echo Iniciando servidor...
echo.
API_Mantenimiento.exe
echo.
echo El servidor se ha detenido.
pause
"@

$launcherPath = Join-Path $distPath "Iniciar_API.bat"
Set-Content -Path $launcherPath -Value $launcherContent

Write-Host "  OK - Iniciar_API.bat creado" -ForegroundColor Green

# ===================================================================
# RESUMEN FINAL
# ===================================================================
Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  BUILD COMPLETADO" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Ejecutable creado en:" -ForegroundColor Cyan
Write-Host "  $distPath" -ForegroundColor White
Write-Host ""
Write-Host "Archivos generados:" -ForegroundColor Cyan
Write-Host "  - API_Mantenimiento.exe" -ForegroundColor Gray
Write-Host "  - Iniciar_API.bat (script de inicio)" -ForegroundColor Gray
Write-Host "  - LEEME.txt (instrucciones)" -ForegroundColor Gray
Write-Host "  - app\ (codigo de la aplicacion)" -ForegroundColor Gray
Write-Host "  - templates\ (interfaz web)" -ForegroundColor Gray
Write-Host "  - static\ (recursos web)" -ForegroundColor Gray
Write-Host "  - shared_repo\ (repositorio de archivos - estructura vacia)" -ForegroundColor Gray
Write-Host ""
Write-Host "DISTRIBUCION:" -ForegroundColor Cyan
Write-Host "  1. Comprimir la carpeta 'API_Mantenimiento' en un ZIP" -ForegroundColor Gray
Write-Host "  2. Distribuir el ZIP al tercero" -ForegroundColor Gray
Write-Host "  3. El tercero solo debe extraer y ejecutar" -ForegroundColor Gray
Write-Host ""
Write-Host "TAMANO APROXIMADO:" -ForegroundColor Cyan

$distSize = (Get-ChildItem $distPath -Recurse | Measure-Object -Property Length -Sum).Sum / 1MB
Write-Host "  $([math]::Round($distSize, 2)) MB" -ForegroundColor White

Write-Host ""
Write-Host "NOTA: El ejecutable incluye Python embebido." -ForegroundColor Yellow
Write-Host "      No requiere Python instalado en el sistema destino." -ForegroundColor Yellow
Write-Host ""

# Crear ZIP opcionalmente sin prompts
if ($CreateZip) {
    Write-Host "" 
    Write-Host "Creando ZIP..." -ForegroundColor Yellow

    $zipPath = ".\API_Mantenimiento_Ejecutable.zip"

    if (Test-Path $zipPath) { Remove-Item $zipPath -Force }

    Compress-Archive -Path "$distPath\*" -DestinationPath $zipPath -CompressionLevel Optimal

    $zipSize = (Get-Item $zipPath).Length / 1MB
    Write-Host "" 
    Write-Host "ZIP creado:" -ForegroundColor Green
    Write-Host "  Archivo: $zipPath" -ForegroundColor White
    Write-Host "  Tamano: $([math]::Round($zipSize, 2)) MB" -ForegroundColor White
    Write-Host "" 
    Write-Host "LISTO PARA DISTRIBUIR!" -ForegroundColor Green
}

Write-Host ""
