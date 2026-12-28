# Cambios de F01Remote

F01Remote es una versión modificada de FluxDesk. Se conservan LICENSE, NOTICE, TRADEMARKS.md, los avisos de copyright y la línea «Based on FluxDesk» en los avisos legales de la aplicación.

## Diciembre de 2026

### FluxDesk 1.0.2
- Dos grabaciones que empiezan a la vez ya no usan el mismo nombre de archivo (una sobrescribía a la otra).
- El programa ya no se queda abierto mientras falta responder una búsqueda de nombre en la red.
- La compilación de Windows necesita zlib.

### Audio, video y HDR
- Cancelación de eco más ligera: cálculos vectorizados en x64 y sin valores subnormales.
- Quick Sync: tope de bits para imágenes pequeñas, búfer mayor a muchos cuadros por segundo y sin filtro de bloques por encima de Full HD.
- Conversión de color más fiel y datos de color (HDR/SDR) en cada cuadro.
- En Windows la prueba de audio toma la mejor de tres medidas, avisa sobre 2 % de CPU y falla a partir de 5 %.
- La prueba de USB espera a que se llene la cola antes de comprobarla.

### Nombre del producto
- El programa, sus ejecutables, la biblioteca de red, el instalador, los paquetes, los accesos directos y los textos se llaman F01Remote.
- El instalador quita la instalación hecha con el nombre anterior.
- Las categorías del registro empiezan por `f01remote.`.
- Se conservan sin cambio, por compatibilidad: los enlaces de invitación `flux://`, las variables `FLUX_*` y `FLUXDESK_*` y las etiquetas internas del protocolo.
