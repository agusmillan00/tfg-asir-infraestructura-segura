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
| PC01 | `192.168.40.100/24` | Cliente Windows 11 del dominio |

LNX01 y WAZ01 utilizan `ens33`, gateway `192.168.30.1`, DNS `192.168.30.10` y dominio de búsqueda `corp.empresa.test`. Se conectan a VMnet3. No se presupone el número de VMnet usado por las demás interfaces sin comprobarlo en VMware.

## Recursos de WAZ01

4 vCPU, 8 GiB de RAM asignada y disco de 60 GiB. La raíz ocupa prácticamente todo el disco. Los cuatro agentes observados usan Wazuh 4.14.11; comprobar la versión exacta del servidor directamente antes de cualquier actualización coordinada.

## Servicios

- DNS de la intranet: `intranet.corp.empresa.test` → `192.168.30.30`.
- Web: `http://intranet.corp.empresa.test`, TCP 80, sin TLS en el estado documentado.
- Panel Wazuh: `https://192.168.30.40`, TCP 443, certificado inicial no confiado por defecto.
- SSH: TCP 22, con clave pública en LNX01 y WAZ01.
- DNS de DC01: reenviador externo corregido a `8.8.8.8`; los equipos mantienen DC01 como DNS, no se sustituyó el DNS del dominio por un DNS público en los clientes.

## Excepciones relevantes de OPT1

Las reglas de permiso se colocan antes del bloqueo hacia la red de servidores. No se requiere publicar estos servicios en WAN ni cambiar NAT para esta comunicación interna.

| Origen | Destino | Protocolo / puerto | Resultado comprobado |
|---|---|---|---|
| OPT1 network | LNX01 `192.168.30.30` | TCP 80 | Web accesible desde PC01 |
| PC01 `192.168.40.100/32` | WAZ01 `192.168.30.40/32` | TCP 1514 y 1515 | Comunicación y registro del agente permitidos |
| PC01 | LNX01 | TCP 22 | Bloqueado |
| PC01 | WAZ01 | TCP 22 y 443 | Pruebas solicitadas al cierre; confirmar y registrar sus valores antes de dar este control por validado |

El alias `WAZUH_AGENT_PORTS`, tipo Ports, contiene `1514:1515`.
Las excepciones previas de DNS, servicios de dominio y SMB se conservan; este documento no inventa el contenido exacto del alias `AD_PORTS`.

La administración desde el host físico conectado a VMnet3 puede alcanzar directamente la LAN de servidores: las reglas de OPT1 no filtran ese trayecto. No se ha documentado una política UFW adicional en estas dos VMs.
