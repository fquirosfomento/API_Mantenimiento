# Changelog

Todos los cambios notables en este proyecto serán documentados en este archivo.

El formato está basado en [Keep a Changelog](https://keepachangelog.com/es-ES/1.0.0/),
y este proyecto adhiere a [Semantic Versioning](https://semver.org/lang/es/).

## [1.0.0] - 2025-11-02

### Añadido
- ✨ Sistema completo de generación de informes PDF
- ✨ Exportación de datos en formato JSON
- ✨ Interfaz web intuitiva para creación de informes
- ✨ Sistema de nomenclatura estandarizada para archivos
- ✨ Gestión centralizada de fotografías por instrumento
- ✨ Repositorio compartido independiente del código
- ✨ Instalador automático (install_auto.ps1)
- ✨ Constructor de ejecutable standalone (build_exe.ps1)
- ✨ Script de empaquetado para distribución (package.ps1)
- ✨ Scripts de inicio rápido (Iniciar_API.bat, Detener_API.bat)
- ✨ Documentación completa del proyecto
- ✨ Soporte para logos empresariales en PDFs
- ✨ Portadas personalizadas con fotografía de instrumento
- ✨ Sistema de tareas con múltiples fotografías
- ✨ Validación de datos con Pydantic

### Documentación
- 📚 README.md principal con documentación completa
- 📚 INSTALL.md - Guía de instalación detallada
- 📚 DEPLOY.md - Instrucciones de despliegue
- 📚 GUIA_RAPIDA.md - Inicio rápido para usuarios
- 📚 INSTALACION_AUTOMATICA.md - Uso del instalador
- 📚 NOTAS_ENTREGA.md - Notas de versión
- 📚 RESUMEN_EJECUTIVO.md - Visión general
- 📚 CONTRIBUTING.md - Guía de contribución
- 📚 CODE_OF_CONDUCT.md - Código de conducta
- 📚 LICENSE - Licencia MIT

### Técnico
- 🔧 API REST con FastAPI 0.104.1
- 🔧 Servidor Uvicorn 0.24.0
- 🔧 Generación de PDFs con ReportLab 4.0.7
- 🔧 Procesamiento de imágenes con Pillow 10.1.0
- 🔧 Validación de datos con Pydantic 2.4.2
- 🔧 Gestión de variables de entorno con python-dotenv
- 🔧 Soporte para Python 3.12+
- 🔧 Compatibilidad multiplataforma (Windows/Linux/macOS)

### Seguridad
- 🔒 Validación de entrada de datos
- 🔒 Gestión segura de archivos subidos
- 🔒 Configuración mediante variables de entorno
- 🔒 Aislamiento del repositorio compartido

## [Unreleased]

### Planificado
- 🎯 Autenticación de usuarios
- 🎯 Base de datos para historial de informes
- 🎯 API de consulta de informes generados
- 🎯 Exportación a Excel
- 🎯 Plantillas personalizables de PDF
- 🎯 Integración con sistemas de ticketing
- 🎯 Notificaciones por email
- 🎯 Dashboard de estadísticas
- 🎯 Soporte multiidioma
- 🎯 Modo oscuro en interfaz web

---

## Guía de Versionado

- **MAJOR** (X.0.0): Cambios incompatibles con versiones anteriores
- **MINOR** (0.X.0): Nueva funcionalidad compatible
- **PATCH** (0.0.X): Correcciones de bugs

## Tipos de Cambios

- `Añadido` - Nueva funcionalidad
- `Cambiado` - Cambios en funcionalidad existente
- `Deprecado` - Funcionalidad que será removida
- `Removido` - Funcionalidad eliminada
- `Corregido` - Corrección de bugs
- `Seguridad` - Vulnerabilidades corregidas

[1.0.0]: https://github.com/tu-usuario/api-mantenimiento/releases/tag/v1.0.0
