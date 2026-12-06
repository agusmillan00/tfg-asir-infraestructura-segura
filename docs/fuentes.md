# Fuentes técnicas oficiales consultadas

Referencias de operación, no evidencias de que una prueba se ejecutara en este laboratorio.

- Ubuntu, OpenSSH: https://ubuntu.com/server/docs/how-to/security/openssh-server/
- Ubuntu, Nginx: https://ubuntu.com/server/docs/how-to/web-services/install-nginx/
- OPNsense, reglas: https://docs.opnsense.org/manual/firewall.html
- OPNsense, aliases: https://docs.opnsense.org/manual/aliases.html
- Wazuh, despliegue central: https://documentation.wazuh.com/current/quickstart.html
- Wazuh, agentes: https://documentation.wazuh.com/current/installation-guide/wazuh-agent/index.html
- Wazuh, comunicaciones: https://documentation.wazuh.com/current/getting-started/architecture.html
- Wazuh, reglas SSH: https://documentation.wazuh.com/current/user-manual/ruleset/testing.html
- Microsoft, programación de copias: https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/wbadmin-enable-backup
- Microsoft, recuperación: https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/wbadmin-start-recovery
- Microsoft, historial: https://learn.microsoft.com/en-us/powershell/module/windowsserverbackup/get-wbsummary
- Microsoft, gestión de espacio: https://techcommunity.microsoft.com/blog/filecab/windows-server-backup-automatic-disk-usage-management/424142
- Git, exclusiones: https://git-scm.com/docs/gitignore

Fuentes adicionales consultadas para HTTPS, DHCP y validación de scripts:

- [Ubuntu: certificados TLS y CA interna](https://ubuntu.com/server/docs/how-to/security/obtain-tls-certificates/)
- [Nginx: configuración de servidores HTTPS](https://nginx.org/en/docs/http/configuring_https_servers.html)
- [OpenSSL 3.5: creación de claves](https://docs.openssl.org/3.5/man1/openssl-genpkey/)
- [OpenSSL 3.5: solicitudes y certificados](https://docs.openssl.org/3.5/man1/openssl-req/)
- [OpenSSL 3.5: firma de certificados](https://docs.openssl.org/3.5/man1/openssl-x509/)
- [OpenSSL 3.5: verificación de certificados](https://docs.openssl.org/3.5/man1/openssl-verify/)
- [OPNsense: DHCP y reservas](https://docs.opnsense.org/manual/dhcp.html)
- [OPNsense: Kea DHCP](https://docs.opnsense.org/manual/kea.html)
- [ISC Kea: API, incluida la consulta lease4-get](https://kea.readthedocs.io/en/stable/api.html)
- [Microsoft: Import-Certificate](https://learn.microsoft.com/en-us/powershell/module/pki/import-certificate?view=windowsserver2025-ps)
- [Microsoft: políticas de ejecución de PowerShell 5.1](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_execution_policies?view=powershell-5.1)
- [Microsoft: Invoke-WebRequest de PowerShell 5.1](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/invoke-webrequest?view=powershell-5.1)
- [curl: opciones de verificación y comprobación HTTP](https://curl.se/docs/manpage.html)

Las rutas `current` de Wazuh pueden cambiar con nuevas versiones: contrastarlas con la versión realmente instalada antes de actualizar.
