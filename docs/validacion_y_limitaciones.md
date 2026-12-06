# Control de validaciones y pendientes

Revisión: 6 de diciembre de 2026. Se distinguen las pruebas de fases anteriores de las nuevas comprobaciones.

## Resultados del laboratorio

| Prueba | Resultado / evidencia |
|---|---|
| SSH de LNX01 | Acceso por clave y directivas efectivas verificadas; captura 33 |
| Intranet HTTP desde PC01 | DNS y página comprobados inicialmente; captura 34. Actualmente HTTP redirige a HTTPS |
| SSH de LNX01 desde PC01 | TCP 22 devuelve False en el script actualizado; captura 51 |
| Wazuh | Cuatro agentes activos con sus IP; captura 35 |
| Alerta SSH | Regla 5710, nivel 5, sobre tfg-lnx01; captura 36 |
| Copia de FS01 | Versión recuperable en E:; captura 37 |
| Archivo recuperado | Comparación manual SHA-256 correcta; captura 38 pendiente de incorporación |
| Operación inicial de copias | Estado, programación a las 20:00 y espacio disponible; captura 39 |
| SSH de WAZ01 | Usuario, hostname y cuatro directivas efectivas; captura 40 |
| TCP 22 / 443 de WAZ01 desde PC01 | Ambos False, con Cumple=True; capturas 42 y 51. No atribuir la causa únicamente a una prueba TCP negativa |
| Publicación Git | Push y sincronización de main con origin/main comprobados; captura 41 y commit posterior d4d42dd |
| Copia automática de FS01 | 04/12/2026 20:00:03, resultado 0 y dos versiones; captura 43 |
| Script de LNX01 previo a HTTPS | Ejecución correcta; captura 44 |
| Script de WAZ01 | Servicios centrales, SSH y repositorio APT comprobados; captura 45 |
| HTTPS local de la intranet | Certificado validado sin -k, HTTP 200 y contenido correcto; captura 46 |
| Dirección de PC01 | Tras reservar y renovar, origen .100; acceso TCP a LNX01:443 y WAZ01:1514; captura 47 |
| HTTPS desde el navegador de PC01 | Conexión segura con CA de laboratorio confiada; captura 48 |
| Redirección HTTP a HTTPS | Respuesta 301 con Location HTTPS, seguida de 200; captura 49 |
| Script actualizado de LNX01 | Servicios, SSH, redirección y contenido HTTPS correctos; captura 50 |
| Script actualizado de PC01 | Siete pruebas TCP conformes y HTTPS 200 con contenido correcto; política restaurada a Restricted; captura 51 |
| Estado actual de copias de FS01 | Consulta del 06/12/2026: última copia a las 20:00:10, resultado 0, cuatro versiones y siguiente ejecución 07/12/2026 20:00 |
| Script de restauración de FS01 | SHA-256 idéntico en original y archivo recuperado; Contenido identico: True; evidencia 52 |
| Lectura pública del repositorio | Acceso a archivos y README comprobado en incógnito sin iniciar sesión el 06/12/2026 |

El [índice de evidencias](evidencias.md) recoge las rutas y la numeración de las capturas. Su incorporación a la memoria requiere comprobar que los archivos están guardados, son legibles y no contienen secretos.

## Scripts de este repositorio

Preparé los scripts a partir de los comandos utilizados durante el despliegue y los ejecuté en las máquinas virtuales correspondientes. La siguiente tabla resume los resultados obtenidos.

| Script | Estado observado |
|---|---|
| comprobar_lnx01.sh | Revisión HTTPS ejecutada correctamente el 06/12/2026; evidencia 50 |
| comprobar_waz01.sh | Ejecutado correctamente el 06/12/2026; evidencia 45 |
| Comprobar-SegmentacionPC01.ps1 | Revisión con HTTPS ejecutada correctamente el 06/12/2026; evidencia 51 |
| Comprobar-CopiasFS01.ps1 | Ejecutado el 06/12/2026; consultas correctas y colisión inicial de alias. Repetición sin esos errores en proceso nuevo con -NoProfile |
| Validar-RestauracionFS01.ps1 | Ejecutado el 06/12/2026 con -NoProfile; salida completa con rutas distintas, SHA-256 idéntico y Contenido identico: True |

Mantuve los resultados esperados de la política de segmentación durante las pruebas. Corregí la lectura de la IP origen en el script y la reserva DHCP del cliente, en lugar de ampliar los permisos de red para obtener un resultado conforme.

Registré la colisión de alias de WindowsServerBackup como una incidencia de carga del módulo. No modifiqué el módulo, no borré alias y no cambié la política de ejecución: FS01 ya tenía RemoteSigned en LocalMachine. No investigué la causa exacta de la duplicación; la repetición correcta en un proceso nuevo no permite determinar su origen.

## Limitaciones y tareas pendientes

- HTTPS: implantado con CA propia, confiada únicamente en PC01. No hay confianza pública, renovación automática ni CRL/OCSP; se trata de una PKI de laboratorio, no de una implantación de producción.
- Administración del panel: las pruebas TCP negativas desde PC01 están registradas. El host físico accede directamente a la LAN de servidores y no atraviesa OPT1; no se implantó aquí un filtro UFW adicional.
- Secretos: la CA permanece cifrada fuera del repositorio y la clave del servidor en LNX01 con permisos 600 root:root. Queda pendiente revisar la custodia y el respaldo del material sensible de Wazuh. El respaldo offline de las claves no forma parte de las comprobaciones realizadas.
- Retención: gestión por capacidad disponible, sin plazo fijo garantizado ni pruebas de agotamiento del destino.
- Respaldo global: el procedimiento validado cubre datos de FS01, no AD ni todos los servidores.
- Git: commits, remoto, push y lectura pública sin autenticar comprobados. Queda pendiente entregar el enlace al tutor y confirmar su revisión; no he comprobado la accesibilidad desde una segunda red.
- Evidencias: comprobar los archivos realmente guardados e incorporar la selección revisada a la memoria; el índice del repositorio no incluye las imágenes automáticamente.
- Memoria: actualizar inventario, diagramas, incidencias, horas reales y Word/PDF; mantener la coherencia con lo implantado.
- Defensa: preparar la exposición de 10 minutos y preguntas.

La VPN y otros resultados de fases anteriores se documentan como tales, no como pruebas repetidas durante la consolidación de este repositorio.
