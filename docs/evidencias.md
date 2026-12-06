# Índice de evidencias seleccionadas

Se mantiene la numeración global del proyecto. No se necesitan capturas de cada instalación o comando: conservar configuración relevante y resultados de pruebas.

| Nº | Archivo en el árbol original | Contenido |
|---|---|---|
| 33 | `08_Linux_Intranet/33_lnx01_ssh_clave_endurecimiento.png` | SSH de LNX01 |
| 34 | `08_Linux_Intranet/34_intranet_acceso_pc01.png` | Intranet personalizada por DNS desde PC01 |
| 35 | `09_Wazuh/35_wazuh_cuatro_agentes_activos.png` | Cuatro endpoints activos |
| 36 | `09_Wazuh/36_wazuh_alerta_ssh_usuario_inexistente.png` | Detección de la prueba SSH |
| 37 | `10_Copias_Seguridad/37_fs01_copia_completada.png` | Versión disponible en el catálogo de copias |
| 38 | `10_Copias_Seguridad/38_fs01_restauracion_verificada_sha256.png` | Rutas y hashes iguales; comprobación True |
| 39 | `10_Copias_Seguridad/39_fs01_estado_programacion_y_espacio.png` | Estado, horario y espacio libre |
| 40 | `09_Wazuh/40_waz01_ssh_clave_endurecimiento.png` | SSH de WAZ01 |
| 41 | `07_Configuraciones/41_git_publicacion_sincronizada.png` | Primera publicación y sincronización Git |
| 42 | `06_Red_Firewall/42_pc01_validacion_segmentacion.png` | Script inicial de segmentación conforme, tras corregir la lectura de IP origen |
| 43 | `10_Copias_Seguridad/43_fs01_copia_automatica_y_dos_versiones.png` | Copia automática de las 20:00 y dos versiones |
| 44 | `08_Linux_Intranet/44_lnx01_validacion_servicios_y_seguridad.png` | Script de LNX01 previo a HTTPS |
| 45 | `09_Wazuh/45_waz01_validacion_servicios_y_seguridad.png` | Script de servicios centrales y SSH de WAZ01 |
| 46 | `08_Linux_Intranet/46_intranet_https_validacion_local.png` | HTTPS local con certificado y contenido comprobados |
| 47 | `06_Red_Firewall/47_pc01_ip100_acceso_https_y_wazuh.png` | Origen .100 y acceso TCP a HTTPS y agente Wazuh |
| 48 | `08_Linux_Intranet/48_intranet_https_confiable_desde_pc01.png` | Navegador de PC01 con conexión segura |
| 49 | `08_Linux_Intranet/49_intranet_redireccion_http_a_https.png` | HTTP 301 hacia HTTPS y respuesta 200 |
| 50 | `08_Linux_Intranet/50_lnx01_script_validacion_https.png` | Script actualizado de LNX01 satisfactorio |
| 51 | `06_Red_Firewall/51_pc01_script_segmentacion_y_https.png` | Siete pruebas TCP conformes, HTTPS correcto y política Restricted restaurada |
| 52 | `10_Copias_Seguridad/52_fs01_script_restauracion_sha256.png` | Script de FS01: rutas original y recuperada, SHA-256 idéntico y Contenido identico: True |

Este índice registra los nombres y rutas indicados al alumno. Verificar que los archivos existen y conservan contenido legible antes de enlazarlos en la memoria. Las salidas revisadas en la conversación no prueban que cada imagen esté guardada bajo ese nombre en el ordenador del alumno.

Para el repositorio puede bastar una selección de resultados de intranet, Wazuh, restauración y segmentación; no es necesario duplicar todas las capturas intermedias. Las imágenes no se incorporan automáticamente al repositorio con este parche. Conservar las evidencias anteriores como historial de las fases correspondientes, no como prueba de que el servicio sigue en HTTP ni de que el script antiguo es la revisión final.

Antes de copiar una imagen, revisar contraseñas, tokens, claves privadas, códigos de recuperación, correos personales y pestañas ajenas al laboratorio. No recrear una captura para fingir que una prueba se realizó.
