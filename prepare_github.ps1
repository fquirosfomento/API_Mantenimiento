# ===================================================================
# SCRIPT DE PREPARACIÓN PARA GITHUB
# ===================================================================
# Este script automatiza la preparación del repositorio Git local
# para subir el proyecto a GitHub.
# ===================================================================

param(
    [string]$RepoName = "api-mantenimiento-estaciones",
    [string]$GitHubUsername = "",
    [switch]$SkipCommit = $false
)

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  PREPARACIÓN PARA GITHUB" -ForegroundColor Cyan
Write-Host "  API de Mantenimiento v1.0" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# ===================================================================
# PASO 1: Verificar Git instalado
# ===================================================================
Write-Host "[1/5] Verificando Git..." -ForegroundColor Yellow

try {
    $gitVersion = git --version
    Write-Host "  OK - $gitVersion" -ForegroundColor Green
}
catch {
    Write-Host "  ERROR: Git no está instalado" -ForegroundColor Red
    Write-Host ""
    Write-Host "Descarga Git desde: https://git-scm.com/downloads" -ForegroundColor Yellow
    Write-Host ""
    exit 1
}

# ===================================================================
# PASO 2: Verificar configuración de Git
# ===================================================================
Write-Host "[2/5] Verificando configuracion de Git..." -ForegroundColor Yellow

$userName = git config --global user.name 2>$null
$userEmail = git config --global user.email 2>$null

if (-not $userName -or -not $userEmail) {
    Write-Host '  ADVERTENCIA: Git no esta configurado completamente (user.name / user.email)' -ForegroundColor Yellow
    Write-Host "  Puedes configurarlo mas tarde con:" -ForegroundColor Gray
    Write-Host '    git config --global user.name "Tu Nombre"' -ForegroundColor Gray
    Write-Host '    git config --global user.email "tu.email@ejemplo.com"' -ForegroundColor Gray
}
else {
    Write-Host "  OK - Usuario: $userName ($userEmail)" -ForegroundColor Green
}

# ===================================================================
# PASO 3: Inicializar repositorio Git (si no existe)
# ===================================================================
Write-Host "[3/5] Inicializando repositorio Git..." -ForegroundColor Yellow

if (Test-Path ".git") {
    Write-Host "  OK - Repositorio ya existe" -ForegroundColor Green
}
else {
    git init
    Write-Host "  OK - Repositorio inicializado" -ForegroundColor Green
}

# ===================================================================
# PASO 4: Añadir archivos al staging
# ===================================================================
Write-Host "[4/5] Añadiendo archivos..." -ForegroundColor Yellow

git add .

$stagedFiles = git diff --cached --name-only
$fileCount = ($stagedFiles | Measure-Object).Count

Write-Host "  OK - $fileCount archivos listos para commit" -ForegroundColor Green

# ===================================================================
# PASO 5: Crear commit inicial (opcional)
# ===================================================================
if (-not $SkipCommit) {
    Write-Host "[5/5] Creando commit inicial..." -ForegroundColor Yellow
    
    try {
        git commit -m "Initial commit: API de Mantenimiento v1.0.0"
        Write-Host "  OK - Commit creado exitosamente" -ForegroundColor Green
    }
    catch {
        Write-Host "  ADVERTENCIA: No se pudo crear el commit" -ForegroundColor Yellow
    }
}
else {
    Write-Host "[5/5] Omitiendo commit (flag -SkipCommit)" -ForegroundColor Gray
}

# ===================================================================
# RESUMEN E INSTRUCCIONES
# ===================================================================
Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  PREPARACIÓN COMPLETADA" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

Write-Host "PRÓXIMOS PASOS:" -ForegroundColor Cyan
Write-Host ""

Write-Host "1. Crear repositorio en GitHub:" -ForegroundColor Yellow
Write-Host "   - Ve a: https://github.com/new" -ForegroundColor Gray
Write-Host "   - Nombre: $RepoName" -ForegroundColor Gray
Write-Host "   - Descripción: Sistema de generación de informes de mantenimiento" -ForegroundColor Gray
Write-Host "   - Visibilidad: Public o Private" -ForegroundColor Gray
Write-Host "   - NO marcar 'Initialize with README'" -ForegroundColor Red
Write-Host ""

Write-Host "2. Conectar repositorio local con GitHub:" -ForegroundColor Yellow
if ($GitHubUsername) {
    $repoUrl = "https://github.com/$GitHubUsername/$RepoName.git"
    Write-Host "   git remote add origin $repoUrl" -ForegroundColor Gray
}
else {
    Write-Host "   git remote add origin https://github.com/TU-USUARIO/$RepoName.git" -ForegroundColor Gray
}
Write-Host ""

Write-Host "3. Subir el código a GitHub:" -ForegroundColor Yellow
Write-Host "   git branch -M main" -ForegroundColor Gray
Write-Host "   git push -u origin main" -ForegroundColor Gray
Write-Host ""

Write-Host "NOTAS:" -ForegroundColor Cyan
Write-Host "  - Necesitarás un token de acceso personal" -ForegroundColor Gray
Write-Host "  - Créalo en: https://github.com/settings/tokens" -ForegroundColor Gray
Write-Host "  - Scope requerido: repo" -ForegroundColor Gray
Write-Host ""

Write-Host "DOCUMENTACIÓN COMPLETA:" -ForegroundColor Cyan
Write-Host "  Ver GITHUB_SETUP.md para guía paso a paso" -ForegroundColor Gray
Write-Host ""

# Mostrar archivos que se subirán
Write-Host "ARCHIVOS PREPARADOS PARA SUBIR:" -ForegroundColor Cyan
Write-Host ""
git status --short | ForEach-Object { 
    Write-Host "  $_" -ForegroundColor Gray 
} | Select-Object -First 20

$totalFiles = (git status --short | Measure-Object).Count
if ($totalFiles -gt 20) {
    Write-Host "  ... y $($totalFiles - 20) archivos más" -ForegroundColor Gray
}

Write-Host ""
Write-Host "¿Todo listo? Sigue las instrucciones anteriores para subir a GitHub." -ForegroundColor Green
Write-Host ""
