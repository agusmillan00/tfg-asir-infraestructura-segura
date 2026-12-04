# Operación y tratamiento de secretos

## SSH

Directivas efectivas verificadas en LNX01 y WAZ01:

```text
PermitRootLogin no
PubkeyAuthentication yes
PasswordAuthentication no
KbdInteractiveAuthentication no
```

Fichero de referencia: `config/ssh/00-tfg-hardening.conf`.
Puerto actual: 22. Usuario administrativo del laboratorio: `agustin`, mediante sudo. No se incluyen claves ni contraseñas.

Las claves privadas dedicadas permanecen en el ordenador administrador. No copiar al repositorio los ficheros `tfg_lnx01_ed25519` ni `tfg_waz01_ed25519`, ni sus frases de protección. Las exclusiones de Git son una ayuda, no un escáner de secretos ni una garantía absoluta.

Antes de cualquier modificación de SSH: conservar una sesión abierta, disponer de consola VMware, validar con `sudo /usr/sbin/sshd -t`, recargar solo si no hay errores y probar otra conexión. No deshabilitar globalmente la comprobación de la huella del servidor.

## Wazuh

- Componentes centrales: manager, indexer y dashboard, con Filebeat para el envío al indexer.
- Cuatro agentes observados: tfg-lnx01, tfg-dc01, tfg-fs01 y tfg-pc01.
- Panel de administración: HTTPS en la IP de WAZ01. El certificado inicial requiere revisión de confianza; no se ha desplegado aquí una CA interna.
- Repositorio APT de Wazuh deshabilitado tras instalar para evitar actualizaciones descoordinadas. Las actualizaciones de Ubuntu no se deshabilitaron.
- Planificar las actualizaciones de Wazuh entre componentes y agentes, revisando antes compatibilidad, respaldo y versión.
- `wazuh-install-files.tar` y `wazuh-passwords.txt` contienen material sensible. Custodiarlos con acceso restringido; no subirlos al repositorio ni adjuntarlos a la memoria.
- La contraseña inicial del panel no se registra en este repositorio. Guardarla en un gestor de contraseñas; no utilizarla en líneas de comandos que se publiquen.

## Publicación

- Conservar el `.gitignore` ya creado en el repositorio local.
- No usar `git add .` sobre la carpeta general `C:\TFG_ASIR_50`.
- Revisar `git status --short`, los nombres y los contenidos antes de cada commit.
- Antes de publicar, revisar también el historial, no solo el árbol actual. Eliminar un secreto del último archivo no lo elimina de commits anteriores; si se expone, revocarlo o rotarlo.
- No publicar exports completos de OPNsense ni perfiles WireGuard. Documentar reglas mediante tablas revisadas.
- No cambiar la configuración global de Git ni añadir un remoto o hacer push hasta confirmar identidad, destino y visibilidad.
