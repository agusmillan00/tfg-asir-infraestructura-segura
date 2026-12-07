# Índice de evidencias publicadas

Revisión: 7 de diciembre de 2026.

He publicado las 52 capturas del laboratorio en el commit `fd62605`, después de revisar su contenido. Conservo la numeración global, los nombres originales y la organización por carpetas. Los enlaces siguientes abren los archivos dentro de `evidencias/`.

Las imágenes documentan distintas fases del proyecto: una captura de instalación o de HTTP inicial no describe necesariamente el estado final. Para HTTPS y las comprobaciones finales de los scripts utilizo las evidencias 45-52. La memoria integra una selección de evidencias esenciales y se entrega como un único PDF.

| Nº | Captura publicada | Contenido |
|---|---|---|
| 1 | [01_configuracion_vm_TFG-DC01.png](../evidencias/02_Windows_Server/01_configuracion_vm_TFG-DC01.png) | Configuración de la VM de DC01 |
| 2 | [02_windows_server_instalado.png](../evidencias/02_Windows_Server/02_windows_server_instalado.png) | Windows Server instalado |
| 3 | [03_nombre_e_ip_fija_DC01.png](../evidencias/02_Windows_Server/03_nombre_e_ip_fija_DC01.png) | Nombre e IP de DC01 durante la primera fase |
| 4 | [04_roles_AD_DS_y_DNS_instalados.png](../evidencias/02_Windows_Server/04_roles_AD_DS_y_DNS_instalados.png) | Roles AD DS y DNS |
| 5 | [05_dominio_corp_empresa_test_creado.png](../evidencias/02_Windows_Server/05_dominio_corp_empresa_test_creado.png) | Creación del dominio |
| 6 | [06_usuarios_y_grupos_creados.png](../evidencias/02_Windows_Server/06_usuarios_y_grupos_creados.png) | Usuarios y grupos |
| 7 | [07_estructura_organizativa_AD.png](../evidencias/02_Windows_Server/07_estructura_organizativa_AD.png) | Estructura de unidades organizativas |
| 8 | [08_cliente_unido_al_dominio.png](../evidencias/04_Cliente_Windows/08_cliente_unido_al_dominio.png) | Cliente unido al dominio |
| 9 | [09_grupos_permisos_AGDLP.png](../evidencias/03_Active_Directory/09_grupos_permisos_AGDLP.png) | Grupos y asignación de permisos mediante AGDLP |
| 10 | [10_recursos_compartidos_y_permisos.png](../evidencias/05_Carpetas_Permisos/10_recursos_compartidos_y_permisos.png) | Recursos compartidos y permisos |
| 11 | [11_acceso_permitido_y_denegado.png](../evidencias/05_Carpetas_Permisos/11_acceso_permitido_y_denegado.png) | Prueba de acceso permitido y denegado |
| 12 | [12_gpo_seguridad_aplicada.png](../evidencias/07_Configuraciones/12_gpo_seguridad_aplicada.png) | Aplicación de la GPO de seguridad |
| 13 | [13_firewall_fs01.png](../evidencias/06_Red_Firewall/13_firewall_fs01.png) | Firewall de FS01 |
| 14 | [14_fs01_configuracion.png](../evidencias/02_Windows_Server/14_fs01_configuracion.png) | Configuración de FS01 |
| 15 | [15_opnsense_reglas_segmentacion.png](../evidencias/06_Red_Firewall/15_opnsense_reglas_segmentacion.png) | Reglas de segmentación en OPNsense |
| 16 | [16_dc01_conectividad_opnsense.png](../evidencias/06_Red_Firewall/16_dc01_conectividad_opnsense.png) | Conectividad de DC01 mediante OPNsense |
| 17 | [17_pc01_servicios_permitidos_opt1.png](../evidencias/06_Red_Firewall/17_pc01_servicios_permitidos_opt1.png) | Servicios permitidos desde PC01 |
| 18 | [18_opnsense_log_bloqueo_opt1_lan.png](../evidencias/06_Red_Firewall/18_opnsense_log_bloqueo_opt1_lan.png) | Registro de bloqueo entre OPT1 y LAN |
| 19 | [19_wireguard_handshake_opnsense.png](../evidencias/06_Red_Firewall/19_wireguard_handshake_opnsense.png) | Handshake de WireGuard |
| 20 | [20_wireguard_acceso_remoto_lan.png](../evidencias/06_Red_Firewall/20_wireguard_acceso_remoto_lan.png) | Acceso remoto a la LAN mediante WireGuard |
| 21 | [21_wireguard_acceso_fs01_smb.png](../evidencias/06_Red_Firewall/21_wireguard_acceso_fs01_smb.png) | Acceso a SMB de FS01 por la VPN |
| 22 | [22_wireguard_pruebas_regla_definitiva.png](../evidencias/06_Red_Firewall/22_wireguard_pruebas_regla_definitiva.png) | Pruebas con la regla definitiva de WireGuard |
| 23 | [23_wireguard_regla_final.png](../evidencias/06_Red_Firewall/23_wireguard_regla_final.png) | Regla final de WireGuard |
| 24 | [24_lnx01_hardware_red.png](../evidencias/08_Linux_Intranet/24_lnx01_hardware_red.png) | Hardware y red de LNX01 |
| 25 | [25_lnx01_configuracion_ip.png](../evidencias/08_Linux_Intranet/25_lnx01_configuracion_ip.png) | Configuración IP de LNX01 |
| 26 | [26_dc01_reenviador_dns_validado.png](../evidencias/02_Windows_Server/26_dc01_reenviador_dns_validado.png) | Validación del reenviador DNS de DC01 |
| 27 | [27_lnx01_resolucion_dns_externa.png](../evidencias/08_Linux_Intranet/27_lnx01_resolucion_dns_externa.png) | Resolución DNS externa desde LNX01 |
| 28 | [28_lnx01_mirror_validado.png](../evidencias/08_Linux_Intranet/28_lnx01_mirror_validado.png) | Validación del mirror de paquetes |
| 29 | [29_lnx01_particionado.png](../evidencias/08_Linux_Intranet/29_lnx01_particionado.png) | Particionado de LNX01 |
| 30 | [30_lnx01_instalacion_openssh.png](../evidencias/08_Linux_Intranet/30_lnx01_instalacion_openssh.png) | Instalación de OpenSSH |
| 31 | [31_lnx01_instalacion_completada.png](../evidencias/08_Linux_Intranet/31_lnx01_instalacion_completada.png) | Finalización de la instalación de LNX01 |
| 32 | [32_lnx01_sistema_y_red.png](../evidencias/08_Linux_Intranet/32_lnx01_sistema_y_red.png) | Sistema y red de LNX01 tras la instalación |
| 33 | [33_lnx01_ssh_clave_endurecimiento.png](../evidencias/08_Linux_Intranet/33_lnx01_ssh_clave_endurecimiento.png) | SSH de LNX01 |
| 34 | [34_intranet_acceso_pc01.png](../evidencias/08_Linux_Intranet/34_intranet_acceso_pc01.png) | Intranet personalizada por DNS desde PC01 |
| 35 | [35_wazuh_cuatro_agentes_activos.png](../evidencias/09_Wazuh/35_wazuh_cuatro_agentes_activos.png) | Cuatro endpoints activos |
| 36 | [36_wazuh_alerta_ssh_usuario_inexistente.png](../evidencias/09_Wazuh/36_wazuh_alerta_ssh_usuario_inexistente.png) | Detección de la prueba SSH |
| 37 | [37_fs01_copia_completada.png](../evidencias/10_Copias_Seguridad/37_fs01_copia_completada.png) | Versión disponible en el catálogo de copias |
| 38 | [38_fs01_restauracion_verificada_sha256.png](../evidencias/10_Copias_Seguridad/38_fs01_restauracion_verificada_sha256.png) | Comparación manual de SHA-256 del original y del archivo recuperado |
| 39 | [39_fs01_estado_programacion_y_espacio.png](../evidencias/10_Copias_Seguridad/39_fs01_estado_programacion_y_espacio.png) | Estado, horario y espacio libre |
| 40 | [40_waz01_ssh_clave_endurecimiento.png](../evidencias/09_Wazuh/40_waz01_ssh_clave_endurecimiento.png) | SSH de WAZ01 |
| 41 | [41_git_publicacion_sincronizada.png](../evidencias/07_Configuraciones/41_git_publicacion_sincronizada.png) | Primera publicación y sincronización Git |
| 42 | [42_pc01_validacion_segmentacion.png](../evidencias/06_Red_Firewall/42_pc01_validacion_segmentacion.png) | Script inicial de segmentación conforme, tras corregir la lectura de IP origen |
| 43 | [43_fs01_copia_automatica_y_dos_versiones.png](../evidencias/10_Copias_Seguridad/43_fs01_copia_automatica_y_dos_versiones.png) | Copia automática de las 20:00 y dos versiones |
| 44 | [44_lnx01_validacion_servicios_y_seguridad.png](../evidencias/08_Linux_Intranet/44_lnx01_validacion_servicios_y_seguridad.png) | Script de LNX01 previo a HTTPS |
| 45 | [45_waz01_validacion_servicios_y_seguridad.png](../evidencias/09_Wazuh/45_waz01_validacion_servicios_y_seguridad.png) | Script de servicios centrales y SSH de WAZ01 |
| 46 | [46_intranet_https_validacion_local.png](../evidencias/08_Linux_Intranet/46_intranet_https_validacion_local.png) | HTTPS local con certificado y contenido comprobados |
| 47 | [47_pc01_ip100_acceso_https_y_wazuh.png](../evidencias/06_Red_Firewall/47_pc01_ip100_acceso_https_y_wazuh.png) | Origen .100 y acceso TCP a HTTPS y agente Wazuh |
| 48 | [48_intranet_https_confiable_desde_pc01.png](../evidencias/08_Linux_Intranet/48_intranet_https_confiable_desde_pc01.png) | Navegador de PC01 con conexión segura |
| 49 | [49_intranet_redireccion_http_a_https.png](../evidencias/08_Linux_Intranet/49_intranet_redireccion_http_a_https.png) | HTTP 301 hacia HTTPS y respuesta 200 |
| 50 | [50_lnx01_script_validacion_https.png](../evidencias/08_Linux_Intranet/50_lnx01_script_validacion_https.png) | Script actualizado de LNX01 satisfactorio |
| 51 | [51_pc01_script_segmentacion_y_https.png](../evidencias/06_Red_Firewall/51_pc01_script_segmentacion_y_https.png) | Siete pruebas TCP conformes, HTTPS correcto y política Restricted restaurada |
| 52 | [52_fs01_script_restauracion_sha256.png](../evidencias/10_Copias_Seguridad/52_fs01_script_restauracion_sha256.png) | Script de FS01: rutas original y recuperada, SHA-256 idéntico y Contenido identico: True |

## Organización y revisión

Las carpetas publicadas corresponden a Windows Server, Active Directory, cliente Windows, permisos, red y firewall, configuraciones, Linux e intranet, Wazuh y copias. Solo incorporé las capturas PNG revisadas: quedaron fuera las exportaciones completas de OPNsense, incluso la cifrada, el archivo de configuración de redes de VMware y el certificado público que estaba en el árbol original.

No incluyo discos de máquinas virtuales, respaldos de datos, claves privadas, contraseñas ni archivos de credenciales. Mantengo esta revisión antes de cualquier publicación nueva; las capturas conservan los resultados reales de las pruebas.

## Comprobación adicional de Git

El 7 de diciembre recuperé el commit `d4d42dd` desde GitHub en una copia independiente y comprobé el README y el estado limpio. El procedimiento y la salida textual figuran en el [control de validaciones](validacion_y_limitaciones.md). Esta comprobación no se contabiliza como una captura número 53: las imágenes publicadas siguen siendo 52.
