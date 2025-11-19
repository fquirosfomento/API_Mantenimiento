He movido los scripts/extras de build a la carpeta `docs/advanced/` para dejar el flujo "Docker-first" como principal.

Archivos copiados a `docs/advanced/`:

- `build_exe.ps1`  (script de PyInstaller)
- `package.ps1`    (script de empaquetado)
- `api_mantenimiento.spec` (spec para PyInstaller)
- `requirements_build.txt` (dependencias de build, incluye pyinstaller)

Nota:
- He añadido las copias en `docs/advanced/` pero no he eliminado automáticamente las versiones originales en la raíz.
- Si quieres que elimine las copias raíz (o que deje stubs apuntando a `docs/advanced/`), dime y lo hago.

Rutas nuevas:

 - docs/advanced/build_exe.ps1
 - docs/advanced/package.ps1
 - docs/advanced/api_mantenimiento.spec
 - docs/advanced/requirements_build.txt
