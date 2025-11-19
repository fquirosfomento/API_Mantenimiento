# API de Mantenimiento de Estaciones

[![Python 3.12+](https://img.shields.io/badge/python-3.12+-blue.svg)](https://www.python.org/downloads/)
[![FastAPI](https://img.shields.io/badge/FastAPI-0.104.1-009688.svg)](https://fastapi.tiangolo.com/)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

Sistema web profesional para la generación automatizada de informes de mantenimiento en formato PDF y JSON. Esta API REST permite crear informes estructurados y estandarizados con portada personalizada, solicitudes de trabajo, mensajes y tareas con documentación fotográfica.

## 📋 Tabla de Contenidos

- [Características](#-características)
- [Demo](#-demo)
- [Instalación](#-instalación)
- [Uso](#-uso)
- [Estructura del Proyecto](#-estructura-del-proyecto)
- [API Reference](#-api-reference)
- [Documentación](#-documentación)
- [Contribución](#-contribución)
- [Licencia](#-licencia)

## ✨ Características

### Generación de Informes
- 📄 **PDFs Profesionales**: Informes multipágina con diseño estandarizado
  - Portada con logos empresariales y fotografía del instrumento
  - Secciones para solicitudes, mensajes y tareas
  - Integración automática de fotografías con descripciones
- 💾 **Exportación JSON**: Respaldo estructurado completo de todos los datos
- 📸 **Gestión de Fotografías**: Sistema de nomenclatura estandarizada por instrumento y fecha

### Interfaz y Usabilidad
- 🌐 **Interfaz Web Intuitiva**: Formulario HTML responsivo para creación de informes
- 🎨 **Diseño Moderno**: CSS personalizado con experiencia de usuario optimizada
- ⚡ **API REST**: Endpoints documentados para integración con otros sistemas

### Arquitectura
- 📁 **Repositorio Compartido**: Almacenamiento centralizado independiente del código
- 🔧 **Configuración Flexible**: Variables de entorno para personalización
- 🚀 **Despliegue Simple**: Scripts automatizados de instalación y ejecución
- 📦 **Ejecutable Standalone**: Opción de distribución sin requerir Python instalado

## Estructura del Proyecto

```
API/
├── app/
│   ├── models/          # Esquemas de datos (Pydantic)
│   ├── routers/         # Endpoints de la API
│   └── utils/           # Utilidades (PDF, JSON, naming)
├── scripts/             # Scripts de utilidad
│   └── create_shared_repo.py
├── shared_repo/         # Repositorio de archivos (independiente)
│   ├── fotos_informes/  # Fotografías organizadas por instrumento y fecha
│   ├── informes/        # PDFs generados
│   ├── json/            # Archivos JSON generados
│   ├── logos/           # Logos de la empresa y propios
│   └── portada/         # Fotografías generales de instrumentos
├── static/              # Recursos estáticos de la web
│   ├── css/
│   └── js/
├── templates/           # Plantillas HTML
│   └── index.html
├── main.py              # Punto de entrada de la aplicación
├── requirements.txt     # Dependencias Python
├── .env.example         # Ejemplo de configuración
└── README.md            # Este archivo
```

## 🎥 Demo

### Interfaz Web
La interfaz permite crear informes de mantenimiento de forma intuitiva:

1. Accede a `http://localhost:8001`
2. Completa los datos del informe (solicitante, instrumento, fecha, etc.)
3. Añade solicitudes, mensajes y tareas con fotografías
4. Genera el informe en PDF y JSON con un solo clic

### Ejemplo de Informe Generado
```
📁 shared_repo/
  ├── 📄 informes/Instrumento_X_2025_11_01.pdf
  ├── 📊 json/Instrumento_X_2025_11_01_20251102_083937.json
  └── 📸 fotos_informes/Instrumento_X_2025_11_01/
       ├── Instrumento_X_2025_11_01_tarea_1_foto_1.jpg
       └── Instrumento_X_2025_11_01_tarea_2_foto_1.jpg
```

## 🚀 Instalación

### Opción 1: Instalación Automática (Recomendado)

Ejecuta el instalador que configura todo automáticamente:

```powershell
powershell -ExecutionPolicy Bypass -File install_auto.ps1
```

El script realizará:
- ✅ Creación de entorno virtual Python
- ✅ Instalación de dependencias
- ✅ Configuración de variables de entorno
- ✅ Creación de estructura shared_repo
- ✅ Generación de scripts de inicio

### Opción 2: Instalación Manual

Ver [INSTALL.md](INSTALL.md) para instrucciones paso a paso.

### Requisitos del Sistema

- **Python**: 3.12 o superior
- **Sistema Operativo**: Windows 10/11, Linux, macOS
- **Espacio en Disco**: ~200 MB
- **RAM**: 512 MB mínimo
- **Puerto**: 8001 disponible (configurable)

## 💻 Uso

### Inicio Rápido

1. **Inicia el servidor**:
   ```powershell
   # Opción 1: Usando el script de inicio
   .\Iniciar_API.bat
   
   # Opción 2: Directamente con Python
   python main.py
   ```

2. **Accede a la interfaz web**:
   ```
   http://localhost:8001
   ```

3. **Crea tu primer informe**:
   - Completa los datos básicos del informe
   - Añade solicitudes y mensajes
   - Agrega tareas con fotografías
   - Haz clic en "Generar Informe"

### Configuración del Repositorio Compartido

El sistema utiliza una estructura de carpetas centralizada:

```bash
shared_repo/
├── logos/              # Coloca aquí los logos empresariales
│   ├── logo_empresa.png
│   └── logo_propio.png
├── portada/            # Fotografías generales de instrumentos
│   └── {INSTRUMENTO}_general.jpg
├── informes/           # PDFs generados (automático)
├── json/               # JSON generados (automático)
└── fotos_informes/     # Fotografías de tareas (automático)
```

**Configurar logos**:
```powershell
# Copia tus logos al repositorio compartido
copy logo_empresa.png shared_repo\logos\
copy logo_propio.png shared_repo\logos\
```

**Añadir foto de portada**:
```powershell
# Nombre: {INSTRUMENTO}_general.jpg
copy instrumento_foto.jpg shared_repo\portada\MiInstrumento_general.jpg
```
## 🏗️ Estructura del Proyecto

```
API/
├── 📱 app/
│   ├── models/
│   │   └── schemas.py           # Modelos de datos Pydantic
│   ├── routers/
│   │   └── maintenance.py       # Endpoints API
│   └── utils/
│       ├── config.py             # Configuración y variables de entorno
│       ├── json_generator.py    # Generación de archivos JSON
│       ├── naming.py             # Sistema de nomenclatura estandarizada
│       └── pdf_generator.py     # Generación de PDFs
│
├── 📁 shared_repo/               # Repositorio compartido (datos)
│   ├── fotos_informes/          # Fotografías por instrumento/fecha
│   ├── informes/                # PDFs generados
│   ├── json/                    # JSON generados
│   ├── logos/                   # Logos empresariales
│   └── portada/                 # Fotos de portada de instrumentos
│
├── 🎨 static/                    # Recursos web estáticos
│   ├── css/
│   └── js/
│
├── 📄 templates/                 # Plantillas HTML
│   └── index.html               # Interfaz principal
│
├── 🔧 scripts/                   # Scripts de utilidad
│   └── create_shared_repo.py    # Inicializar estructura shared_repo
│
├── 📦 Distribución
│   ├── install_auto.ps1         # Instalador automático
│   ├── build_exe.ps1            # Constructor de ejecutable
│   ├── package.ps1              # Empaquetador de distribución
│   ├── Iniciar_API.bat          # Script de inicio rápido
│   └── Detener_API.bat          # Script de detención
│
├── 📚 Documentación
│   ├── README.md                # Este archivo
│   ├── INSTALL.md               # Guía de instalación detallada
│   ├── DEPLOY.md                # Guía de despliegue
│   ├── GUIA_RAPIDA.md          # Guía rápida de uso
│   ├── INSTALACION_AUTOMATICA.md # Documentación del instalador
│   ├── NOTAS_ENTREGA.md        # Notas de entrega
│   └── RESUMEN_EJECUTIVO.md    # Resumen ejecutivo
│
├── main.py                      # Punto de entrada
├── requirements.txt             # Dependencias Python
├── .env.example                 # Plantilla de configuración
└── .gitignore                   # Exclusiones de Git
```

## 🔌 API Reference

### Endpoint Principal

#### POST /maintenance/report
Crea un informe de mantenimiento completo.

**Request Body**:
```json
{
  "solicitante": "string",
  "instrumento": "string",
  "fecha": "YYYY-MM-DD",
  "tecnico_responsable": "string",
  "solicitudes": [
    {
      "numero": 1,
      "descripcion": "string"
    }
  ],
  "mensajes": [
    {
      "numero": 1,
      "texto": "string"
    }
  ],
  "tareas": [
    {
      "numero": 1,
      "nombre": "string",
      "descripcion": "string",
      "fotos": [
        {
          "numero": 1,
          "descripcion": "string",
          "archivo": "base64_string"
        }
      ]
    }
  ]
}
```

**Response**:
```json
{
  "message": "Informe generado exitosamente",
  "pdf_path": "shared_repo/informes/Instrumento_2025_11_01.pdf",
  "json_path": "shared_repo/json/Instrumento_2025_11_01_20251102_083937.json",
  "fotos_path": "shared_repo/fotos_informes/Instrumento_2025_11_01/"
}
```

### Endpoints de Recursos

- `GET /` - Interfaz web principal
- `GET /static/{file}` - Recursos estáticos (CSS, JS)
- `GET /shared/{path}` - Acceso a archivos generados

## 📚 Documentación

- **[INSTALL.md](INSTALL.md)** - Guía completa de instalación manual paso a paso
- **[DEPLOY.md](DEPLOY.md)** - Instrucciones para despliegue en producción
- **[GUIA_RAPIDA.md](GUIA_RAPIDA.md)** - Inicio rápido para usuarios finales
- **[INSTALACION_AUTOMATICA.md](INSTALACION_AUTOMATICA.md)** - Uso del instalador automático
- **[NOTAS_ENTREGA.md](NOTAS_ENTREGA.md)** - Información de versiones y cambios
- **[RESUMEN_EJECUTIVO.md](RESUMEN_EJECUTIVO.md)** - Visión general del proyecto

## 🛠️ Tecnologías Utilizadas

- **[FastAPI](https://fastapi.tiangolo.com/)** - Framework web moderno y rápido
- **[Uvicorn](https://www.uvicorn.org/)** - Servidor ASGI de alto rendimiento
- **[Pydantic](https://pydantic-docs.helpmanual.io/)** - Validación de datos
- **[ReportLab](https://www.reportlab.com/)** - Generación de PDFs
- **[Pillow](https://python-pillow.org/)** - Procesamiento de imágenes
- **[Python-dotenv](https://github.com/theskumar/python-dotenv)** - Gestión de variables de entorno
- **[Jinja2](https://jinja.palletsprojects.com/)** - Motor de plantillas HTML

## 🚢 Despliegue

### Ejecutable Standalone (Windows)

Genera un ejecutable que no requiere Python instalado:

```powershell
powershell -ExecutionPolicy Bypass -File build_exe.ps1 -CreateZip
```

Esto creará:
- `dist/API_Mantenimiento/` - Carpeta con el ejecutable
- `API_Mantenimiento_Ejecutable.zip` - ZIP listo para distribuir

Ver [DEPLOY.md](DEPLOY.md) para más opciones de despliegue.

### Docker (recomendado)

También puedes ejecutar la aplicación con Docker (recomendado para entornos reproducibles):

```bash
docker-compose up --build
# luego abrir http://localhost:8001
```

La documentación específica está en `DOCKER.md`.

## 🐛 Solución de Problemas

### Error: "Address already in use"
El puerto 8001 está ocupado. Cambia el puerto en `.env`:
```env
API_PORT=8002
```

### Error: "ModuleNotFoundError"
Activa el entorno virtual e instala dependencias:
```powershell
.venv\Scripts\activate
pip install -r requirements.txt
```

### PDFs sin logos
Verifica que existan los archivos en `shared_repo/logos/`:
- `logo_empresa.png`
- `logo_propio.png`

### Fotografías no aparecen en PDF
Asegúrate de que las fotos de portada estén en `shared_repo/portada/` con formato:
```
{INSTRUMENTO}_general.jpg
```

## 🤝 Contribución

Las contribuciones son bienvenidas. Para cambios importantes:

1. Fork el repositorio
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📝 Licencia

Este proyecto está bajo la Licencia MIT. Ver archivo `LICENSE` para más detalles.

## 👤 Autor

**MITMA - Ministerio de Transportes, Movilidad y Agenda Urbana**

## 📧 Soporte

Para soporte y preguntas:
- Revisa la [documentación completa](./docs)
- Abre un [Issue](https://github.com/tu-usuario/api-mantenimiento/issues)
- Consulta las [FAQ](INSTALL.md#preguntas-frecuentes)

## 🔄 Changelog

Ver [NOTAS_ENTREGA.md](NOTAS_ENTREGA.md) para historial de cambios y versiones.

---

**¿Te resultó útil este proyecto? ⭐ Dale una estrella en GitHub!**

## Uso

### Interfaz Web

1. Acceder a `http://localhost:8001`
2. Rellenar el formulario con:
   - Datos del ticket
   - Instrumento
   - Solicitud y mensajes
   - Fecha de realización
   - Operarios (separados por comas)
   - Tareas (formato CSV: nombre, descripción, photo_id)
   - Fotografías
3. Hacer clic en "Generar Informe"

### Formato de Tareas (CSV)

El campo de tareas acepta formato CSV con 3 columnas:

```
Nombre de la tarea,Descripción detallada,photo_id
Revisión visual,Se revisó el estado general,revision
Limpieza,Se limpió el equipo,limpieza
Calibración,Se calibró el sensor,calibracion
```

- **photo_id**: Identificador para nombrar las fotos (ej: `revision_20251101_1.jpg`)
- Si no se especifica photo_id, se usa la primera palabra del nombre de la tarea

## Nomenclatura de Archivos

El sistema utiliza nomenclatura estandarizada:

### Fotografías de Portada
```
{instrumento}_general.jpg
Ejemplo: ESTACION001_general.jpg
```

### Fotografías de Tareas
```
{photo_id}_{YYYYMMDD}_{numero}.jpg
Ejemplo: revision_20251101_1.jpg
```

### PDFs Generados
```
{instrumento}_INFORME_{YYYY_MM_DD}.pdf
Ejemplo: ESTACION001_INFORME_2025_11_01.pdf
```

### JSON Generados
```
{instrumento}_{YYYY_MM_DD}_{YYYYmmdd_HHMMSS}.json
Ejemplo: ESTACION001_2025_11_01_20251101_153045.json
```

## API Endpoints

### POST /maintenance/create

Crea un nuevo informe de mantenimiento.

**Parámetros (Form Data):**
- `ticket` (str): Número de ticket
- `fecha_ticket` (date): Fecha del ticket (YYYY-MM-DD)
- `instrumento` (str): Identificador del instrumento
- `solicitud` (str): Texto de la solicitud
- `mensajes` (str): Mensajes adicionales
- `fecha_realizacion` (date): Fecha de realización (YYYY-MM-DD)
- `operarios` (str): Operarios separados por comas
- `tareas` (str): Tareas en formato CSV
- `files` (List[File]): Fotografías

**Respuesta:**
```json
{
  "pdf_path": "/shared/informes/ESTACION001_INFORME_2025_11_01.pdf",
  "json_path": "/shared/json/ESTACION001_2025_11_01_20251101_153045.json"
}
```

## Despliegue

Para instrucciones de despliegue en producción, ver [DEPLOY.md](DEPLOY.md).

Opciones disponibles:
- Docker / Docker Compose
- Servidor con systemd (Linux)
- Windows Service
- Nube (AWS, Azure, Google Cloud)

## Estructura del PDF Generado

1. **Portada**: Logo de empresa, logo propio, nombre del instrumento, foto general
2. **Primera página**: Solicitud, mensajes, información del ticket
3. **Páginas de tareas**: Cada tarea con descripción y hasta 2 fotos por fila

## Soporte Técnico

Para problemas o consultas:
1. Revisar [INSTALL.md](INSTALL.md) para problemas de instalación
2. Revisar [DEPLOY.md](DEPLOY.md) para problemas de despliegue
3. Verificar logs en la consola donde se ejecuta la aplicación

## Licencia

Este software es de uso interno. Todos los derechos reservados.
