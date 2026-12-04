# Control de validaciones y pendientes

## Resultados del laboratorio

| Prueba | Resultado / evidencia |
|---|---|
| SSH de LNX01 | Acceso por clave y directivas efectivas verificadas; captura 33 |
| Intranet desde PC01 | DNS correcto, TCP 80 permitido y página personalizada visible; captura 34 |
| SSH de LNX01 desde PC01 | TCP 22 devolvió False; resultado comunicado en la sesión |
| Wazuh | Cuatro agentes activos con sus IP; captura 35 |
| Alerta SSH | Regla 5710, nivel 5, sobre tfg-lnx01; captura 36 |
| Copia de FS01 | Versión recuperable en E:; captura 37 |
| Archivo recuperado | Comparación SHA-256 correcta confirmada por el alumno; captura 38 a incorporar |
| Operación de copias | Última copia correcta, próxima a las 20:00 y espacio del destino; captura 39 |
| SSH de WAZ01 | Usuario, hostname y cuatro directivas efectivas; captura 40 |
| TCP 22 / 443 de WAZ01 desde PC01 | Pendiente registrar los dos resultados explícitos antes de cerrar este control |

El índice de evidencias señala qué capturas deben copiarse: este paquete no las contiene y no inventa sus bytes ni sus metadatos.

## Scripts de este repositorio

Los scripts consolidan comandos de comprobación usados durante el despliegue. Su contenido puede revisarse y verificarse sintácticamente, pero no se ha ejecutado este paquete completo dentro de las VMs desde el asistente. Registrar después su ejecución real y el resultado. No alterar resultados esperados para hacer pasar un control fallido.

## Pendientes que no deben presentarse como terminados

- HTTPS de la intranet: sigue en HTTP. Para un nombre interno `.test` hace falta una solución de confianza interna o redefinir el alcance; no asumir que ya existe un certificado público.
- Política de administración del panel: comprobar las denegaciones desde PC01 y evaluar el acceso desde la LAN del host; no se implantó aquí un filtro de host adicional.
- Secretos: comprobar custodia de claves privadas y del archivo de instalación de Wazuh, sin publicarlos.
- Retención: gestión por capacidad disponible, sin plazo fijo garantizado ni pruebas de agotamiento del destino.
- Respaldo global: el procedimiento validado cubre datos de FS01, no AD ni todos los servidores.
- Git: commits, remoto, visibilidad y acceso del tutor deben crearse y verificarse realmente. Este paquete no incluye historial ficticio.
- Memoria: actualizar inventario, diagramas, incidencias, horas reales y Word/PDF; mantener la coherencia con lo implantado.
- Defensa: preparar la exposición de 10 minutos y preguntas.

La VPN y otros resultados de fases anteriores se documentan como tales, no como pruebas repetidas durante la consolidación de este repositorio.
