# HTTPS de la intranet y reserva DHCP

Actualizacion del laboratorio: 6 de diciembre de 2026.

## HTTPS implantado y comprobado

- Servicio: `https://intranet.corp.empresa.test`, en LNX01 (`192.168.30.30`).
- Nginx permite TLS 1.2 y 1.3 y redirige HTTP a HTTPS con codigo 301.
- El certificado de servidor incluye el nombre DNS en SAN y el uso `serverAuth`.
- Lo firma `TFG ASIR Root CA`; no es un certificado de confianza publica.
- Certificado de servidor: del 06/12/2026 al 06/12/2027, a las 18:28:05 UTC.
- Certificado de CA: del 06/12/2026 al 05/12/2031, a las 18:24:16 UTC.
- La confianza se ha instalado unicamente en el almacen de raices de TFG-PC01.
- Se ha comprobado localmente HTTPS sin `-k`, con codigo 200 y el contenido de
  la intranet. El navegador de PC01 muestra que la conexion es segura.
- Se ha comprobado la secuencia HTTP 301 hacia HTTPS, seguida de HTTPS 200.

## Custodia y limitaciones

- La clave privada de la CA esta cifrada con contrasena y se conserva fuera del
  repositorio, en el ordenador fisico del administrador. No esta en LNX01.
- La clave privada del servidor permanece en LNX01, en
  `/etc/ssl/tfg-intranet/intranet.key.pem`, con permisos `600 root:root`.
- No se ha instalado la CA en el ordenador fisico ni distribuido por GPO.
- No se ha desplegado AD CS, ACME ni renovacion automatica. La renovacion de
  certificados es manual y debe realizarse antes de su caducidad.
- No se ha implementado CRL/OCSP ni una PKI de produccion con CA offline.
- No publicar claves, contrasenas, archivos PFX/P12 ni exportaciones privadas.

## Incidencia DHCP de PC01

- La VM TFG-PC01 se identifica en Windows como `PC-ADM01`.
- Recibio por DHCP `192.168.40.101`, en lugar de la `.100` prevista.
- Kea atiende DHCP en FW01 (`192.168.40.1`). Se consultaron las concesiones
  mediante `lease4-get`: no habia concesion para `.100`; `.101` pertenecia a
  la MAC de PC01, `00:0c:29:96:44:43`.
- Se configuro la reserva `.100` para esa MAC y el rango dinamico se ajusto a
  `192.168.40.101 - 192.168.40.199`, sin cambiar gateway ni DNS de la subred.
- Tras renovar, PC01 utiliza `.100`. Las pruebas TCP a LNX01:443 y WAZ01:1514
  resultaron True desde esa direccion, sin ampliar la regla de Wazuh.
- Se anadio una regla OPT1 TCP hacia LNX01:443 antes del bloqueo a servidores.
  Esto no autoriza el panel ni SSH de WAZ01 desde clientes.

## Evidencias y scripts

- 45: comprobacion de servicios y SSH de WAZ01, satisfactoria.
- 46: validacion HTTPS local, con CA explicita y contenido correcto.
- 47: PC01 con origen `.100`, TCP HTTPS y agente Wazuh accesibles.
- 48: navegador de PC01 con conexion HTTPS segura.
- 49: redireccion HTTP 301 hacia HTTPS y respuesta final 200.

Los scripts actualizados de LNX01 y PC01 se ejecutaron correctamente
el 6 de diciembre de 2026:
- Evidencia 50: servicios, SSH, redireccion HTTP y HTTPS local de LNX01.
- Evidencia 51: siete pruebas TCP conformes y HTTPS validado desde PC01.

En PC01 se utilizo RemoteSigned unicamente en el ambito Process y se
restauro la configuracion anterior, quedando la politica efectiva Restricted.
Los scripts no modifican las reglas del firewall.