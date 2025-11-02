# 🚀 INICIO RÁPIDO: Subir a GitHub en 3 Pasos

## ⚡ Opción Rápida (5 minutos)

### ✅ Requisitos
- [ ] Cuenta en GitHub (crea una en https://github.com si no tienes)
- [ ] Git instalado (descarga de https://git-scm.com/downloads si no tienes)

---

## 📍 PASO 1: Preparar el Proyecto

Abre **PowerShell** en esta carpeta y ejecuta:

```powershell
powershell -ExecutionPolicy Bypass -File prepare_github.ps1
```

Este script:
- ✅ Verifica que Git esté instalado
- ✅ Inicializa el repositorio local
- ✅ Crea el commit inicial
- ✅ Te muestra los próximos pasos

---

## 📍 PASO 2: Crear Repositorio en GitHub

1. **Abre tu navegador** e inicia sesión en https://github.com

2. **Haz clic en el botón `+`** (arriba a la derecha) → **"New repository"**

3. **Completa el formulario**:
   ```
   Repository name: api-mantenimiento-estaciones
   Description: Sistema de generación de informes de mantenimiento
   Visibility: ✓ Public (o Private si prefieres)
   
   ⚠️ NO MARCAR:
   ❌ Add a README file
   ❌ Add .gitignore
   ❌ Choose a license
   ```

4. **Haz clic en** `Create repository`

5. **Copia la URL** que aparece (algo como):
   ```
   https://github.com/TU-USUARIO/api-mantenimiento-estaciones.git
   ```

---

## 📍 PASO 3: Subir el Código

De vuelta en **PowerShell**, ejecuta estos 3 comandos (reemplaza `TU-USUARIO`):

```powershell
# Conectar con GitHub (reemplaza TU-USUARIO con tu usuario real)
git remote add origin https://github.com/TU-USUARIO/api-mantenimiento-estaciones.git

# Renombrar rama a 'main'
git branch -M main

# Subir el código
git push -u origin main
```

### 🔐 Autenticación

Cuando pida credenciales:
- **Username**: Tu usuario de GitHub
- **Password**: Necesitas un **token** (no tu contraseña)

#### Crear Token:
1. Ve a: https://github.com/settings/tokens
2. Click en `Generate new token` → `Generate new token (classic)`
3. Nombre: `API Mantenimiento`
4. Marca: `repo` (acceso completo a repositorios)
5. Click `Generate token`
6. **COPIA EL TOKEN** (no podrás verlo después)
7. Úsalo como contraseña en el `git push`

---

## ✅ ¡LISTO!

Ve a tu repositorio en:
```
https://github.com/TU-USUARIO/api-mantenimiento-estaciones
```

Deberías ver:
- ✅ Todos tus archivos
- ✅ README.md formateado
- ✅ 12 archivos de documentación
- ✅ Tu código fuente completo

---

## 🎯 Próximos Pasos (Opcionales)

### 1. Crear tu Primera Release

```powershell
git tag -a v1.0.0 -m "Primera versión estable"
git push origin v1.0.0
```

Luego en GitHub:
1. Ve a tu repositorio
2. Click en `Releases` → `Create a new release`
3. Selecciona el tag `v1.0.0`
4. Añade descripción y archivos ZIP
5. Click `Publish release`

### 2. Mejorar el README

Añade capturas de pantalla:
1. Toma screenshots de la interfaz
2. Súbelos a una carpeta `docs/images/` en el repo
3. Añádelos al README.md:
   ```markdown
   ![Interfaz Principal](docs/images/interfaz.png)
   ```

### 3. Configurar Topics

En GitHub, en tu repositorio:
1. Click en el ⚙️ junto a "About"
2. Añade topics: `fastapi`, `python`, `pdf-generation`, `maintenance`, `api-rest`
3. Guarda

---

## 🆘 Problemas Comunes

### ❌ "Git no se reconoce como comando"

**Solución**: Instala Git desde https://git-scm.com/downloads y reinicia PowerShell.

### ❌ "Permission denied"

**Solución**: Verifica que usaste el token (no tu contraseña de GitHub).

### ❌ "Remote origin already exists"

**Solución**:
```powershell
git remote remove origin
git remote add origin https://github.com/TU-USUARIO/api-mantenimiento-estaciones.git
```

### ❌ "Failed to push"

**Solución**:
```powershell
git pull origin main --allow-unrelated-histories
git push -u origin main
```

---

## 📚 Documentación Completa

Si necesitas más detalles:

- **GITHUB_SETUP.md** → Guía completa paso a paso
- **GITHUB_READY.md** → Resumen de todo lo preparado
- **README.md** → Documentación del proyecto

---

## 💬 Comandos Útiles para el Futuro

### Ver estado del repositorio
```powershell
git status
```

### Hacer cambios y subirlos
```powershell
git add .
git commit -m "Descripción del cambio"
git push
```

### Descargar cambios de GitHub
```powershell
git pull
```

### Ver historial
```powershell
git log --oneline --graph
```

---

## 🎉 ¡Felicidades!

Has subido tu proyecto a GitHub exitosamente. Ahora puedes:

✅ Compartir el enlace con otros
✅ Colaborar con tu equipo
✅ Hacer backup automático de tu código
✅ Gestionar versiones y releases
✅ Recibir contribuciones de otros

---

**¿Necesitas ayuda?** Lee **GITHUB_SETUP.md** para instrucciones detalladas.
