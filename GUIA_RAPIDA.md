# GUIA RAPIDA - INSTALACION Y DISTRIBUCION

## Dos Opciones Disponibles

### Opción 1: Instalación Automática ⚡
**Ideal para**: Usuarios con Python instalado, instalación en múltiples máquinas

**Ventajas**:
- ✅ Instalación en 1-2 minutos
- ✅ Todo automatizado
- ✅ Scripts de inicio creados automáticamente
- ✅ Acceso directo en escritorio (opcional)
- ✅ Fácil de actualizar

**Cómo usar**:
```powershell
# 1. Extraer API_Mantenimiento_Complete.zip

# 2. Ejecutar instalador
.\install_auto.ps1

# 3. Listo! Ejecutar con:
.\ejecutar.bat
```

---

### Opción 2: Ejecutable Standalone 📦
**Ideal para**: Usuarios finales sin Python, distribución masiva

**Ventajas**:
- ✅ NO requiere Python instalado
- ✅ Solo extraer y ejecutar
- ✅ ~100 MB autocontenido
- ✅ Funciona inmediatamente
- ✅ Ideal para usuarios no técnicos

**Cómo crear**:
```powershell
# 1. Instalar primero (solo una vez, en tu máquina)
.\install_auto.ps1

# 2. Construir ejecutable
.\build_exe.ps1

# 3. Distribuir: dist\API_Mantenimiento\
# o ZIP: API_Mantenimiento_Ejecutable.zip
```

**Cómo usar (tercero)**:
```
# 1. Extraer ZIP
# 2. Doble clic en: Iniciar_API.bat
# 3. Acceder a: http://localhost:8001
```

---

## Archivos Disponibles

### En tu Carpeta API/

| Archivo | Descripción | Uso |
|---------|-------------|-----|
| `API_Mantenimiento_Complete.zip` | Código fuente + instalador automático | Distribuir a usuarios con Python |
| `install_auto.ps1` | Instalador automático | Ejecutar para instalar |
| `build_exe.ps1` | Constructor de ejecutable | Ejecutar para crear .exe |
| `ejecutar.bat` | Iniciar aplicación | Creado tras `install_auto.ps1` |
| `package.ps1` | Empaquetador | Crear nuevos ZIPs |

### Documentación

- `README.md` - Descripción general
- `INSTALL.md` - Instalación manual detallada
- `DEPLOY.md` - Despliegue en producción
- `INSTALACION_AUTOMATICA.md` - Guía completa de ambas opciones

---

## Flujo de Trabajo Recomendado

### Para Desarrollo/IT Interno
```
Distribuir: API_Mantenimiento_Complete.zip
Instrucción: "Ejecutar install_auto.ps1"
```

### Para Usuario Final/Cliente
```
1. En tu máquina:
   .\install_auto.ps1
   .\build_exe.ps1
   
2. Distribuir:
   API_Mantenimiento_Ejecutable.zip
   
3. Instrucción:
   "Extraer y ejecutar Iniciar_API.bat"
```

---

## Comandos Útiles

### Instalación Automática
```powershell
# Instalación básica
.\install_auto.ps1

# Con repositorio en otra ubicación
.\install_auto.ps1 -SharedRepoPath "D:\Informes"

# Con logo propio
.\install_auto.ps1 -LogoPropio "C:\logos\mi_logo.png"

# Sin accesos directos
.\install_auto.ps1 -CreateShortcuts:$false
```

### Build de Ejecutable
```powershell
# Build básico
.\build_exe.ps1

# Build sin consola (background)
.\build_exe.ps1 -Console:$false

# Build en ubicación específica
.\build_exe.ps1 -OutputDir "C:\Builds"
```

### Empaquetado
```powershell
# Crear ZIP código fuente
.\package.ps1

# Con nombre personalizado
.\package.ps1 -OutputPath ".\MiPaquete.zip"
```

---

## Comparación Rápida

| | Instalación Auto | Ejecutable Standalone |
|---|---|---|
| **Requiere Python** | Sí | No |
| **Tiempo setup** | 1-2 min | 0 (solo extraer) |
| **Tamaño** | ~5 MB | ~100 MB |
| **Actualización** | Fácil | Rebuild completo |
| **Ideal para** | IT/Desarrollo | Usuario final |

---

## Próximos Pasos

### Si tienes Python instalado:
```powershell
.\install_auto.ps1
.\ejecutar.bat
```

### Si NO tienes Python O quieres distribuir:
```powershell
# Primero instalar (solo una vez)
.\install_auto.ps1

# Luego crear ejecutable
.\build_exe.ps1

# Distribuir: dist\API_Mantenimiento\
```

---

## Soporte

- **Problemas de instalación**: Ver `INSTALACION_AUTOMATICA.md`
- **Uso general**: Ver `README.md`
- **Despliegue producción**: Ver `DEPLOY.md`

---

**¡Ahora la instalación es automática y tienes dos formas de distribuir!**
