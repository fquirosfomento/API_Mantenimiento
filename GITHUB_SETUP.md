# Guía para Subir el Proyecto a GitHub

Esta guía te llevará paso a paso para subir el proyecto API de Mantenimiento a tu repositorio de GitHub.

## 📋 Requisitos Previos

1. **Cuenta de GitHub**: Tener una cuenta en [github.com](https://github.com)
2. **Git instalado**: Descargar de [git-scm.com](https://git-scm.com/downloads)

## 🚀 Pasos para Subir el Proyecto

### Paso 1: Instalar Git (si no está instalado)

1. Descarga Git desde: https://git-scm.com/downloads
2. Ejecuta el instalador
3. Acepta las opciones por defecto
4. Verifica la instalación abriendo PowerShell:
   ```powershell
   git --version
   ```

### Paso 2: Configurar Git (primera vez)

Abre PowerShell en la carpeta del proyecto y ejecuta:

```powershell
# Configurar tu nombre (aparecerá en los commits)
git config --global user.name "Tu Nombre"

# Configurar tu email (mismo que usas en GitHub)
git config --global user.email "tu.email@ejemplo.com"
```

### Paso 3: Inicializar el Repositorio Local

En la carpeta del proyecto (`API/`), ejecuta:

```powershell
# Navegar a la carpeta del proyecto
cd "c:\Users\fquiros\OneDrive - MITMA\Documents\2024-MANTENIMIENTO_ESTACIONES\scripts\API"

# Inicializar repositorio Git
git init

# Verificar que se creó correctamente
git status
```

### Paso 4: Añadir Archivos al Repositorio

```powershell
# Añadir todos los archivos (respetando .gitignore)
git add .

# Verificar qué archivos se añadieron
git status

# Hacer el primer commit
git commit -m "Initial commit: API de Mantenimiento v1.0.0"
```

### Paso 5: Crear el Repositorio en GitHub

#### Opción A: Desde el Navegador Web

1. Ve a [github.com](https://github.com) e inicia sesión
2. Haz clic en el botón **"+"** (arriba derecha) → **"New repository"**
3. Completa los datos:
   - **Repository name**: `api-mantenimiento-estaciones`
   - **Description**: `Sistema de generación de informes de mantenimiento en PDF y JSON`
   - **Visibility**: Selecciona **Public** o **Private**
   - ⚠️ **NO marques**: "Initialize with README" (ya lo tienes)
4. Haz clic en **"Create repository"**
5. Copia la URL que aparece (ejemplo: `https://github.com/tu-usuario/api-mantenimiento-estaciones.git`)

#### Opción B: Usar GitHub CLI (Avanzado)

Si tienes GitHub CLI instalado:

```powershell
# Crear repositorio público
gh repo create api-mantenimiento-estaciones --public --source=. --remote=origin

# O crear repositorio privado
gh repo create api-mantenimiento-estaciones --private --source=. --remote=origin
```

### Paso 6: Conectar el Repositorio Local con GitHub

Usando la URL que copiaste de GitHub:

```powershell
# Añadir el repositorio remoto (reemplaza con tu URL)
git remote add origin https://github.com/TU-USUARIO/api-mantenimiento-estaciones.git

# Verificar que se añadió correctamente
git remote -v
```

### Paso 7: Subir el Código a GitHub

```powershell
# Renombrar la rama principal a 'main' (si es necesario)
git branch -M main

# Subir los archivos a GitHub
git push -u origin main
```

Si es la primera vez, te pedirá autenticación:
- **Usuario**: Tu nombre de usuario de GitHub
- **Contraseña**: Token de acceso personal (ver abajo)

### Paso 8: Crear Token de Acceso Personal (si es necesario)

GitHub ya no acepta contraseñas para push. Necesitas un token:

1. Ve a: https://github.com/settings/tokens
2. Haz clic en **"Generate new token"** → **"Generate new token (classic)"**
3. Dale un nombre: `API Mantenimiento`
4. Marca el scope: `repo` (acceso completo a repositorios)
5. Haz clic en **"Generate token"**
6. **⚠️ IMPORTANTE**: Copia el token (no podrás verlo de nuevo)
7. Úsalo como contraseña cuando hagas `git push`

### Paso 9: Verificar en GitHub

1. Ve a tu repositorio en el navegador: `https://github.com/TU-USUARIO/api-mantenimiento-estaciones`
2. Deberías ver todos los archivos del proyecto
3. Verifica que el README.md se muestre correctamente

## 🎉 ¡Listo!

Tu proyecto ya está en GitHub. Ahora puedes:

- **Compartir** el enlace con otros
- **Clonar** el proyecto en otras máquinas
- **Colaborar** con otros desarrolladores
- **Gestionar** issues y pull requests

## 📝 Comandos Git Útiles para el Futuro

### Hacer cambios y subirlos

```powershell
# Ver el estado de los archivos
git status

# Añadir archivos modificados
git add .

# Hacer commit con mensaje
git commit -m "Descripción del cambio"

# Subir cambios a GitHub
git push
```

### Descargar cambios de GitHub

```powershell
# Si hay cambios en GitHub que no tienes localmente
git pull
```

### Ver historial de commits

```powershell
git log --oneline
```

### Crear una nueva rama para features

```powershell
# Crear y cambiar a nueva rama
git checkout -b feature/nueva-funcionalidad

# Hacer cambios y commit
git add .
git commit -m "Add: nueva funcionalidad"

# Subir la rama a GitHub
git push -u origin feature/nueva-funcionalidad
```

## 🔐 Configurar SSH (Opcional, más seguro)

Para no tener que ingresar token cada vez:

### 1. Generar clave SSH

```powershell
ssh-keygen -t ed25519 -C "tu.email@ejemplo.com"
```

Presiona Enter para aceptar la ubicación por defecto.

### 2. Añadir clave a SSH agent

```powershell
# Iniciar SSH agent
ssh-agent -s

# Añadir la clave
ssh-add ~/.ssh/id_ed25519
```

### 3. Copiar clave pública

```powershell
# Mostrar la clave pública
cat ~/.ssh/id_ed25519.pub
```

Copia todo el contenido.

### 4. Añadir a GitHub

1. Ve a: https://github.com/settings/keys
2. Haz clic en **"New SSH key"**
3. Pega la clave pública
4. Dale un título: `PC MITMA`
5. Haz clic en **"Add SSH key"**

### 5. Cambiar URL del repositorio a SSH

```powershell
git remote set-url origin git@github.com:TU-USUARIO/api-mantenimiento-estaciones.git
```

Ahora puedes hacer `git push` sin ingresar credenciales.

## 🆘 Solución de Problemas

### Error: "fatal: not a git repository"
```powershell
# Inicializa el repositorio primero
git init
```

### Error: "remote origin already exists"
```powershell
# Elimina el remote y añádelo de nuevo
git remote remove origin
git remote add origin https://github.com/TU-USUARIO/api-mantenimiento-estaciones.git
```

### Error: "failed to push some refs"
```powershell
# Descarga los cambios de GitHub primero
git pull origin main --allow-unrelated-histories
git push -u origin main
```

### Error: "Permission denied (publickey)"
Si usas SSH, verifica:
```powershell
# Verificar que la clave está cargada
ssh-add -l

# Si no está, añádela
ssh-add ~/.ssh/id_ed25519
```

## 📚 Recursos Adicionales

- **Documentación oficial de Git**: https://git-scm.com/doc
- **GitHub Guides**: https://guides.github.com/
- **Aprender Git interactivo**: https://learngitbranching.js.org/
- **Git Cheat Sheet**: https://education.github.com/git-cheat-sheet-education.pdf

## 🎯 Próximos Pasos Recomendados

1. **Crear releases**: Etiqueta versiones estables
   ```powershell
   git tag -a v1.0.0 -m "Primera versión estable"
   git push origin v1.0.0
   ```

2. **Añadir GitHub Actions**: Automatiza tests y builds

3. **Configurar Issues templates**: Para reportes de bugs estructurados

4. **Crear Wiki**: Documentación extensa del proyecto

5. **Configurar GitHub Pages**: Para documentación web

---

**¿Necesitas ayuda?** Abre un issue en el repositorio o consulta la documentación de GitHub.
