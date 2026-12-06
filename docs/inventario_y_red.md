# Inventario y comunicaciones

Se documenta únicamente el entorno del TFG. Las máquinas de otras prácticas quedan fuera de alcance y no deben modificarse.

## Direccionamiento observado

| Equipo / interfaz | Dirección | Función |
|---|---|---|
| FW01 — WAN em0 | `192.168.190.129/24`, DHCP | Salida del laboratorio; dirección no garantizada tras renovar DHCP |
| Gateway WAN | `192.168.190.2` | Gateway de la red WAN virtual |
| FW01 — LAN em1 | `192.168.30.1/24` | Gateway de servidores |
| FW01 — OPT1 em2 | `192.168.40.1/24` | Gateway de clientes |
| FW01 — WireGuard | `10.50.0.1/24` | Túnel de administración |
| Peer de administración | `10.50.0.5/32` | Peer WireGuard validado en fase anterior |
| DC01 | `192.168.30.10/24` | AD DS y DNS |
| FS01 | `192.168.30.20/24` | Ficheros y copia de su volumen de datos |
| LNX01 | `192.168.30.30/24` | Ubuntu Server 24.04.5 LTS, Nginx y agente Wazuh |
| WAZ01 | `192.168.30.40/24` | Ubuntu Server 24.04.5 LTS; componentes centrales Wazuh |
| TFG-PC01 / Windows PC-ADM01 | `192.168.40.100/24`, reserva DHCP | Cliente Windows 11 del dominio; agente Wazuh tfg-pc01 |

LNX01 y WAZ01 utilizan `ens33`, gateway `192.168.30.1`, DNS `192.168.30.10` y dominio de búsqueda `corp.empresa.test`. Se conectan a VMnet3. La correspondencia de las demás interfaces con redes VMnet queda pendiente de una comprobación específica en VMware.

PC01 recibe DHCP de Kea en FW01 (`192.168.40.1`). Se reservó `.100` para la MAC `00:0c:29:96:44:43`, hostname `pc-adm01`, y el rango dinámico de OPT1 quedó en `192.168.40.101 - 192.168.40.199`. Se conservaron gateway `192.168.40.1`, DNS `192.168.30.10` y dominio `corp.empresa.test`. El nombre de la VM, el hostname de Windows y el nombre del agente Wazuh no son el mismo identificador.

## Recursos de WAZ01

4 vCPU, 8 GiB de RAM asignada y disco de 60 GiB. La raíz ocupa prácticamente todo el disco. Los cuatro agentes observados usan Wazuh 4.14.11; comprobar la versión exacta del servidor directamente antes de cualquier actualización coordinada.

## Servicios

- DNS de la intranet: `intranet.corp.empresa.test` → `192.168.30.30`.
- Web: `https://intranet.corp.empresa.test`, TCP 443, TLS 1.2/1.3 y certificado firmado por la CA de laboratorio. Confianza instalada únicamente en PC01.
- HTTP: TCP 80 conservado para redirigir con 301 a HTTPS; ya no sirve directamente el contenido de la intranet.
- Panel Wazuh: `https://192.168.30.40`, TCP 443, certificado inicial no confiado por defecto.
- SSH: TCP 22, con clave pública en LNX01 y WAZ01.
- DNS de DC01: reenviador externo corregido a `8.8.8.8`; los equipos mantienen DC01 como DNS, no se sustituyó el DNS del dominio por un DNS público en los clientes.

## Excepciones relevantes de OPT1

Las reglas de permiso se colocan antes del bloqueo hacia la red de servidores. No se requiere publicar estos servicios en WAN ni cambiar NAT para esta comunicación interna.

| Origen | Destino | Protocolo / puerto | Resultado comprobado |
|---|---|---|---|
| OPT1 network | LNX01 `192.168.30.30` | TCP 80 | Puerto accesible; redirección a HTTPS comprobada localmente |
| OPT1 network | LNX01 `192.168.30.30` | TCP 443 | HTTPS accesible y certificado aceptado desde PC01 |
| PC01 `192.168.40.100/32` | WAZ01 `192.168.30.40/32` | TCP 1514 y 1515 | Comunicación y registro del agente permitidos |
| PC01 | LNX01 | TCP 22 | Prueba TCP False; conforme a la política esperada |
| PC01 | WAZ01 | TCP 22 y 443 | Ambas pruebas TCP False; conforme a la política esperada, evidencia 51 |

El alias `WAZUH_AGENT_PORTS`, tipo Ports, contiene `1514:1515`.
Las pruebas negativas de TCP no identifican por sí solas el dispositivo que deniega el acceso; revisar reglas y logs si se necesita atribuir el bloqueo.
Las excepciones previas de DNS, servicios de dominio y SMB se conservan. El desglose exacto del alias `AD_PORTS` no se recoge en esta revisión.

La administración desde el host físico conectado a VMnet3 puede alcanzar directamente la LAN de servidores: las reglas de OPT1 no filtran ese trayecto. No se ha documentado una política UFW adicional en estas dos VMs.
