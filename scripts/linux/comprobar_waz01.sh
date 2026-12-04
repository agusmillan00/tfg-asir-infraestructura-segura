#!/usr/bin/env bash
# Solo lectura. Ejecutar exclusivamente en TFG-WAZ01.
set -euo pipefail

if [[ "$(hostname -s)" != "tfg-waz01" ]]; then
    printf '%s\n' 'ERROR: este script solo corresponde a tfg-waz01.' >&2
    exit 1
fi
if [[ "$EUID" -ne 0 ]]; then
    printf '%s\n' 'Ejecuta: sudo bash comprobar_waz01.sh' >&2
    exit 1
fi

hostnamectl
ip -br address
systemctl is-active wazuh-manager wazuh-indexer wazuh-dashboard filebeat ssh
/usr/sbin/sshd -t
configuracion_tfg=$(/usr/sbin/sshd -T)
for directiva_tfg in 'permitrootlogin no' 'pubkeyauthentication yes' 'passwordauthentication no' 'kbdinteractiveauthentication no'; do
    if ! grep -Fxq "$directiva_tfg" <<< "$configuracion_tfg"; then
        printf 'ERROR: no coincide la directiva %s\n' "$directiva_tfg" >&2
        exit 1
    fi
    printf '%s\n' "$directiva_tfg"
done
if [[ ! -f /etc/apt/sources.list.d/wazuh.list ]]; then
    printf '%s\n' 'ERROR: no se encuentra el fichero de repositorio esperado; revisar manualmente.' >&2
    exit 1
fi
if grep -Eq '^[[:space:]]*deb[[:space:]]' /etc/apt/sources.list.d/wazuh.list; then
    printf '%s\n' 'AVISO: repositorio APT de Wazuh activo; revisar politica de actualizacion coordinada.' >&2
    exit 1
fi
printf '%s\n' 'OK: servicios centrales, sintaxis y directivas SSH; repositorio APT de Wazuh deshabilitado en wazuh.list.'
printf '%s\n' 'Confirmar los agentes y las alertas en el panel; este script no prueba la recepcion extremo a extremo.'
