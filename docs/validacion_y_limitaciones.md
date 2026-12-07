# Control de validaciones y pendientes

Revisión: 7 de diciembre de 2026. Se distinguen las pruebas de fases anteriores de las nuevas comprobaciones.

## Resultados del laboratorio

| Prueba | Resultado / evidencia |
|---|---|
| SSH de LNX01 | Acceso por clave y directivas efectivas verificadas; captura 33 |
| Intranet HTTP desde PC01 | DNS y página comprobados inicialmente; captura 34. Actualmente HTTP redirige a HTTPS |
| SSH de LNX01 desde PC01 | TCP 22 devuelve False en el script actualizado; captura 51 |
| Wazuh | Cuatro agentes activos con sus IP; captura 35 |
| Alerta SSH | Regla 5710, nivel 5, sobre tfg-lnx01; captura 36 |
| Copia de FS01 | Versión recuperable en E:; captura 37 |
| Archivo recuperado | Comparación manual SHA-256 correcta; captura 38 publicada en `evidencias/` |
| Operación inicial de copias | Estado, programación a las 20:00 y espacio disponible; captura 39 |
| SSH de WAZ01 | Usuario, hostname y cuatro directivas efectivas; captura 40 |
| TCP 22 / 443 de WAZ01 desde PC01 | Ambos False, con Cumple=True; capturas 42 y 51. No atribuir la causa únicamente a una prueba TCP negativa |
| Publicación Git | Primera publicación documentada en la captura 41; 52 capturas publicadas en el commit fd62605 y sincronización con origin/main comprobada |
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
| Recuperación de una versión Git | El 07/12/2026 recuperé d4d42dd desde GitHub en una copia independiente; README presente, copia recuperada limpia y repositorio original sincronizado al cierre |

El [índice de evidencias](evidencias.md) enlaza las 52 capturas publicadas en `evidencias/`. Revisé las imágenes antes de subirlas para evitar la publicación de secretos y contenido ajeno al laboratorio. La memoria incorpora una selección de las evidencias esenciales, incluida la captura 52 de la comprobación SHA-256.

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

## Recuperación de una versión Git

El 7 de diciembre de 2026 comprobé la recuperación de una revisión anterior desde el repositorio remoto. Cloné GitHub con `git clone --no-checkout` en una carpeta temporal independiente y ejecuté `git checkout --detach d4d42dd` únicamente en esa copia. No cambié la rama ni restablecí archivos del repositorio de trabajo.

Comprobé que existía `README.md`, que podía leer su contenido y que `git status --porcelain` no devolvía cambios en la copia recuperada. La revisión recuperada fue:

```text
d4d42ddcc00aab59ddf7d40e1b4615d28bc5fe48 Documentar HTTPS interno y validar scripts y reserva DHCP de PC01
```

El README de esa revisión conserva su estado histórico de 4 de diciembre de 2026. La salida de la comprobación fue:

```text
OK: version anterior recuperada desde GitHub.
README presente y copia de trabajo limpia.
```

En la revisión final del repositorio original obtuve:

```text
On branch main
Your branch is up to date with 'origin/main'.

nothing to commit, working tree clean
```

Durante el cierre apareció un archivo local sin seguimiento. Lo conservé fuera del repositorio, sin publicarlo ni borrar su contenido, antes de repetir la consulta de estado.

La prueba valida la recuperación de archivos versionados desde una revisión anterior. No demuestra una restauración de servicios, máquinas virtuales, copias de FS01, secretos o archivos excluidos de Git. La salida se documenta como texto; no se presenta como una captura adicional.

## Limitaciones y tareas pendientes

- HTTPS: implantado con CA propia, confiada únicamente en PC01. No hay confianza pública, renovación automática ni CRL/OCSP; se trata de una PKI de laboratorio, no de una implantación de producción.
- Administración del panel: las pruebas TCP negativas desde PC01 están registradas. El host físico accede directamente a la LAN de servidores y no atraviesa OPT1; no se implantó aquí un filtro UFW adicional.
- Secretos: la CA permanece cifrada fuera del repositorio y la clave del servidor en LNX01 con permisos 600 root:root. Queda pendiente revisar la custodia y el respaldo del material sensible de Wazuh. El respaldo offline de las claves no forma parte de las comprobaciones realizadas.
- Retención: gestión por capacidad disponible, sin plazo fijo garantizado ni pruebas de agotamiento del destino.
- Respaldo global: el procedimiento validado cubre datos de FS01, no AD ni todos los servidores.
- Git: commits, remoto, push, lectura pública y recuperación de una revisión anterior comprobados. La entrega del enlace y la confirmación de revisión por el tutor siguen siendo gestiones independientes; no he comprobado la accesibilidad desde una segunda red.
- Evidencias: las 52 capturas revisadas están publicadas y enlazadas desde el índice. La memoria integra las esenciales; cualquier incorporación posterior requiere la misma revisión de contenido y coherencia.
- Memoria: mantener coherentes el PDF de depósito, el inventario, los diagramas, las horas reales y los resultados documentados. El gráfico de dedicación representa horas acumuladas, no fechas de ejecución por actividad.
- Defensa: preparar la exposición de 10 minutos y preguntas.

La VPN y otros resultados de fases anteriores se documentan como tales, no como pruebas repetidas durante la consolidación de este repositorio.
