# Infraestructura empresarial segura — TFG ASIR

Autor: Agustín Millán. Entorno de laboratorio en VMware.
Estado documentado: 6 de diciembre de 2026.

Repositorio de documentación, configuraciones revisadas y comprobaciones del laboratorio. No contiene máquinas virtuales, copias de seguridad, contraseñas ni claves privadas.

## Alcance implantado y validado

- Dominio `corp.empresa.test`, AD DS/DNS, grupos AGDLP, recursos compartidos y GPO: trabajo de las fases anteriores del TFG.
- Segmentación entre servidores y clientes mediante OPNsense; acceso remoto WireGuard validado en una fase anterior.
- Intranet estática en Nginx, alojada en TFG-LNX01, con HTTPS validado desde PC01 y redirección HTTP 301 hacia HTTPS.
- CA propia del laboratorio, confiada únicamente en PC01; no es un certificado de confianza pública.
- Reserva DHCP de PC01 en `192.168.40.100`, conservando DNS de dominio y las excepciones de firewall específicas.
- SSH por clave en LNX01 y WAZ01, sin acceso root ni autenticación por contraseña.
- Wazuh central en WAZ01 y cuatro agentes activos: LNX01, DC01, FS01 y PC01.
- Detección real de un intento SSH con usuario inexistente: regla 5710, nivel 5.
- Copia diaria del volumen de datos de FS01 a un disco virtual separado; recuperación de un archivo a una ubicación alternativa y comparación SHA-256 realizada en el laboratorio.
- Copia de FS01 del 6 de diciembre a las 20:00:10 comprobada con resultado 0 y cuatro versiones disponibles; programación diaria a las 20:00.

Estos resultados no equivalen a una auditoría completa ni a una recuperación integral de toda la infraestructura. Las limitaciones se recogen en [validación y pendientes](docs/validacion_y_limitaciones.md).

## Contenido

| Ruta | Contenido |
|---|---|
| `docs/` | Inventario, red, copias, validaciones, evidencias y operación |
| `config/nginx/` | HTTPS de la intranet y redirección desde HTTP |
| `config/ssh/` | Directivas de endurecimiento verificadas |
| `scripts/linux/` | Comprobaciones de servicios, SSH y HTTPS; no aplican cambios |
| `scripts/windows/` | Comprobaciones de segmentación, HTTPS, copias y restauración |
| `evidencias/` | Instrucciones para incorporar capturas revisadas |

## Uso seguro

1. Leer [inventario y red](docs/inventario_y_red.md) y confirmar la máquina de destino.
2. Leer el script antes de ejecutarlo. Los scripts incluidos son de comprobación, no de despliegue.
3. Las configuraciones de `config/` son copias de referencia: no se instalan automáticamente.
4. Probar una nueva conexión SSH por clave antes de deshabilitar contraseñas; mantener disponible la consola de VMware.
5. No importar configuraciones completas de OPNsense ni archivos de instalación/credenciales de Wazuh a este repositorio.

Ejemplos de comprobación, ejecutados dentro de cada máquina correspondiente:

```bash
# En TFG-LNX01; copiar antes únicamente este script a la máquina.
sudo bash comprobar_lnx01.sh

# En TFG-WAZ01.
sudo bash comprobar_waz01.sh
```

```powershell
# En PC01 (192.168.40.100), desde la carpeta que contenga el script:
# Requiere la CA de laboratorio previamente instalada y verificada.
.\Comprobar-SegmentacionPC01.ps1

# En FS01, PowerShell como administrador:
.\Comprobar-CopiasFS01.ps1
.\Validar-RestauracionFS01.ps1
```

No se debe deshabilitar globalmente la política de ejecución de PowerShell para ejecutar estos archivos. Si la política los bloquea, revisar la procedencia y aplicar el procedimiento autorizado del laboratorio.

El 6 de diciembre ejecuté los cinco scripts: LNX01 y PC01 con la revisión HTTPS (evidencias 50 y 51), WAZ01 (45) y los dos scripts de FS01. En FS01 la primera carga del módulo de copias mostró una colisión de alias; repetí la comprobación correctamente en un proceso nuevo con `powershell.exe -NoProfile`. El script de restauración verificó hashes idénticos y `Contenido identico: True` (evidencia 52). Los resultados y sus límites se recogen en el [control de validaciones](docs/validacion_y_limitaciones.md).

## Documentación

- [Inventario y comunicaciones](docs/inventario_y_red.md)
- [HTTPS y reserva DHCP de PC01](docs/https_y_reserva_dhcp.md)
- [Copias y recuperación de FS01](docs/copias_fs01.md)
- [Validaciones y limitaciones](docs/validacion_y_limitaciones.md)
- [Índice de evidencias](docs/evidencias.md)
- [Operación y tratamiento de secretos](docs/operacion_y_seguridad.md)
- [Fuentes técnicas oficiales](docs/fuentes.md)

## Historial y autoría

Inicialicé el repositorio durante la consolidación de la documentación. El historial Git recoge los cambios desde ese momento; no representa la fecha de todos los trabajos anteriores del laboratorio. El registro de horas del proyecto se mantiene por separado.

Repositorio del proyecto: [agusmillan00/tfg-asir-infraestructura-segura](https://github.com/agusmillan00/tfg-asir-infraestructura-segura).

La rama `main` está sincronizada con `origin/main` tras la publicación del commit `d4d42dd` sobre HTTPS y DHCP. Los commits anteriores incluyen `8ea4157` (documentación y comprobaciones iniciales) y `e9b14b5` (corrección de la lectura de la IP origen). Son referencias históricas reales, no una lista que deba mantenerse como el último commit después de cada cambio.

Publiqué la actualización documental en el commit `90d0937`, con `main` sincronizada y árbol limpio. El 6 de diciembre comprobé que podía consultar los archivos y el README desde una ventana de incógnito sin iniciar sesión. La lectura pública quedó verificada; la entrega del enlace y su revisión por el tutor se gestionan por separado.
