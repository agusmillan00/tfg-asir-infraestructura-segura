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
curl -fSs -H 'Host: intranet.corp.empresa.test' http://127.0.0.1 | grep -Fq '<h1>Intranet corporativa</h1>'
printf '%s\n' 'OK: servicios, sintaxis, directivas SSH y contenido local de la intranet.'
printf '%s\n' 'Esta prueba local no sustituye la comprobacion de acceso desde PC01.'
