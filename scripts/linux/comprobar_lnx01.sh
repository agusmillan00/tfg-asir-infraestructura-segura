#!/usr/bin/env bash
# Solo lectura. Ejecutar exclusivamente en TFG-LNX01.
set -euo pipefail

if [[ "$(hostname -s)" != "tfg-lnx01" ]]; then
    printf '%s\n' 'ERROR: este script solo corresponde a tfg-lnx01.' >&2
    exit 1
fi
if [[ "$EUID" -ne 0 ]]; then
    printf '%s\n' 'Ejecuta: sudo bash comprobar_lnx01.sh' >&2
    exit 1
fi

hostnamectl
ip -br address
ip route
systemctl is-active nginx ssh wazuh-agent
nginx -t
/usr/sbin/sshd -t
configuracion_tfg=$(/usr/sbin/sshd -T)
for directiva_tfg in 'permitrootlogin no' 'pubkeyauthentication yes' 'passwordauthentication no' 'kbdinteractiveauthentication no'; do
    if ! grep -Fxq "$directiva_tfg" <<< "$configuracion_tfg"; then
        printf 'ERROR: no coincide la directiva %s\n' "$directiva_tfg" >&2
        exit 1
    fi
    printf '%s\n' "$directiva_tfg"
done
ca_tfg=/etc/ssl/tfg-intranet/tfg-root-ca.crt.pem
if [[ ! -r "$ca_tfg" ]]; then
    printf '%s\n' 'ERROR: no se puede leer el certificado publico de la CA.' >&2
    exit 1
fi

redireccion_tfg=$(curl --noproxy '*' --max-time 15 -fSs \
    --resolve intranet.corp.empresa.test:80:127.0.0.1 \
    -o /dev/null -w '%{http_code} %{redirect_url}' \
    http://intranet.corp.empresa.test/)
if [[ "$redireccion_tfg" != '301 https://intranet.corp.empresa.test/' ]]; then
    printf 'ERROR: redireccion HTTP inesperada: %s\n' "$redireccion_tfg" >&2
    exit 1
fi
printf 'HTTP: %s\n' "$redireccion_tfg"

respuesta_https_tfg=$(curl --noproxy '*' --max-time 15 -fSs \
    --cacert "$ca_tfg" \
    --resolve intranet.corp.empresa.test:443:127.0.0.1 \
    -w '\n%{http_code}' https://intranet.corp.empresa.test/)
if [[ "${respuesta_https_tfg##*$'\n'}" != '200' || \
      "$respuesta_https_tfg" != *'<h1>Intranet corporativa</h1>'* ]]; then
    printf '%s\n' 'ERROR: HTTPS no devuelve 200 con el contenido esperado.' >&2
    exit 1
fi
printf '%s\n' 'HTTPS: 200; certificado y nombre verificados; contenido correcto.'
printf '%s\n' 'OK: servicios, sintaxis, SSH, redireccion HTTP y contenido HTTPS local.'
printf '%s\n' 'Esta prueba local no sustituye la comprobacion de acceso desde PC01.'
