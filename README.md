# F01 Remote Support

Versión modificada de FluxDesk para soporte remoto de F01. Disponible como proyecto de escritorio para Windows, macOS y Linux. La edición Full incluye las funciones de compartir y conectar en la misma aplicación.

## Sesión con autorización

1. Ambos participantes abren la misma versión del programa. El EXE de Windows permite usarlo una vez o instalarlo. Para el ZIP, extrae toda la carpeta y abre F01RemoteSupport.exe.
2. El cliente selecciona los permisos y elige **Mostrar código**. Comparte los 12 dígitos en privado con el técnico que solicitó.
3. El técnico escribe el código y pulsa **Conectar**. Ambos comparan los seis dígitos que aparecen en pantalla.
4. El cliente pulsa **Permitir** únicamente si coinciden y reconoce al técnico. Al terminar, cierra la sesión. No habilites acceso permanente para una visita puntual.

La aplicación utiliza los servicios de conexión predeterminados del proyecto original. La versión de escritorio conserva sus opciones de idioma y las capacidades de administración del original. Compartir pantalla en macOS y Linux es experimental.

## Compilación

La configuración de la marca está en [f01/brand.json](f01/brand.json). Define FLUX_BRAND_FILE con la ruta absoluta de ese archivo antes de ejecutar los scripts de la [guía de escritorio](guides/desktop.md). Usa la tarea manual F01 Remote Support de GitHub Actions para generar los paquetes Full. Se requiere un entorno nativo por arquitectura.

## Código y licencia

Based on FluxDesk, Copyright (C) 2026 The FluxDesk authors,
https://github.com/Fluxdeskk/FluxDesk

Esta modificación cambia la marca, la identificación de la aplicación y el empaquetado. El código fuente correspondiente se distribuye en https://github.com/eltenedormx/F01RemoteSupport bajo [AGPL 3.0](LICENSE) con los [términos adicionales](NOTICE). Consulta también [TRADEMARKS.md](TRADEMARKS.md) y las licencias de terceros incluidas en cada paquete.

