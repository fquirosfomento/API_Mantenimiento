# Guía de Contribución

¡Gracias por tu interés en contribuir al proyecto API de Mantenimiento de Estaciones! 🎉

## Cómo Contribuir

### Reportar Bugs

Si encuentras un bug, por favor abre un issue con:

- **Descripción clara** del problema
- **Pasos para reproducir** el error
- **Comportamiento esperado** vs. comportamiento actual
- **Capturas de pantalla** (si aplica)
- **Entorno**: SO, versión de Python, etc.

### Sugerir Mejoras

Para sugerir nuevas características:

1. Abre un issue con la etiqueta `enhancement`
2. Describe el caso de uso
3. Explica cómo beneficiaría al proyecto
4. Proporciona ejemplos si es posible

### Pull Requests

1. **Fork** el repositorio
2. **Crea una rama** para tu feature:
   ```bash
   git checkout -b feature/mi-nueva-funcionalidad
   ```
3. **Haz commits** descriptivos:
   ```bash
   git commit -m "Add: nueva funcionalidad X"
   ```
4. **Push** a tu fork:
   ```bash
   git push origin feature/mi-nueva-funcionalidad
   ```
5. **Abre un Pull Request** con descripción detallada

## Estándares de Código

### Python

- Sigue [PEP 8](https://www.python.org/dev/peps/pep-0008/)
- Usa type hints cuando sea posible
- Documenta funciones con docstrings
- Mantén líneas de máximo 100 caracteres

### Commits

Formato de mensaje de commit:

```
Tipo: Descripción breve (máx 50 caracteres)

Descripción detallada (si es necesaria)
Puede incluir múltiples líneas

- Lista de cambios específicos
- Otro cambio
```

**Tipos de commit**:
- `Add`: Nueva funcionalidad
- `Fix`: Corrección de bug
- `Update`: Actualización de funcionalidad existente
- `Refactor`: Refactorización sin cambio de funcionalidad
- `Docs`: Cambios en documentación
- `Style`: Cambios de formato (sin afectar código)
- `Test`: Añadir o modificar tests
- `Chore`: Tareas de mantenimiento

## Testing

Antes de enviar un PR:

1. Verifica que el código funcione localmente
2. Prueba los endpoints modificados
3. Asegúrate de que no rompe funcionalidad existente

## Documentación

- Actualiza el README.md si cambias funcionalidad visible
- Documenta nuevas configuraciones en .env.example
- Actualiza INSTALL.md si cambias el proceso de instalación
- Añade comentarios en código complejo

## Proceso de Revisión

1. Un mantenedor revisará tu PR
2. Puede solicitar cambios o mejoras
3. Una vez aprobado, se fusionará con la rama principal
4. Los cambios se incluirán en la próxima release

## Código de Conducta

Este proyecto adhiere a un [Código de Conducta](CODE_OF_CONDUCT.md). Al participar, se espera que lo sigas.

## Preguntas

¿Tienes dudas? Abre un issue con la etiqueta `question`.

## Licencia

Al contribuir, aceptas que tus contribuciones se licenciarán bajo la misma licencia MIT del proyecto.

---

**¡Gracias por contribuir!** 🙌
