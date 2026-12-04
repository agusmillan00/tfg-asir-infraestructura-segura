# Infraestructura empresarial segura — TFG ASIR

Autor: Agustín Millán. Entorno de laboratorio en VMware.
Estado documentado: 4 de diciembre de 2026.

Repositorio de documentación, configuraciones revisadas y comprobaciones del laboratorio. No contiene máquinas virtuales, copias de seguridad, contraseñas ni claves privadas.

## Alcance implantado y validado

- Dominio `corp.empresa.test`, AD DS/DNS, grupos AGDLP, recursos compartidos y GPO: trabajo de las fases anteriores del TFG.
- Segmentación entre servidores y clientes mediante OPNsense; acceso remoto WireGuard validado en una fase anterior.
- Intranet estática en Nginx, alojada en TFG-LNX01 y accesible por nombre desde PC01.
- SSH por clave en LNX01 y WAZ01, sin acceso root ni autenticación por contraseña.
- Wazuh central en WAZ01 y cuatro agentes activos: LNX01, DC01, FS01 y PC01.
- Detección real de un intento SSH con usuario inexistente: regla 5710, nivel 5.
- Copia diaria del volumen de datos de FS01 a un disco virtual separado; recuperación de un archivo a una ubicación alternativa y comparación SHA-256 realizada en el laboratorio.

Estos resultados no equivalen a una auditoría completa ni a una recuperación integral de toda la infraestructura. Las limitaciones se recogen en [validación y pendientes](docs/validacion_y_limitaciones.md).

## Contenido

| Ruta | Contenido |
|---|---|
| `docs/` | Inventario, red, copias, validaciones, evidencias y operación |
| `config/nginx/` | Bloque de servidor de la intranet |
| `config/ssh/` | Directivas de endurecimiento verificadas |
| `scripts/linux/` | Comprobaciones de servicios y SSH; no aplican cambios |
| `scripts/windows/` | Comprobaciones de segmentación, copias y restauración |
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
.\Comprobar-SegmentacionPC01.ps1

# En FS01, PowerShell como administrador:
.\Comprobar-CopiasFS01.ps1
.\Validar-RestauracionFS01.ps1
```

No se debe deshabilitar globalmente la política de ejecución de PowerShell para ejecutar estos archivos. Si la política los bloquea, revisar la procedencia y aplicar el procedimiento autorizado del laboratorio.

Los comandos base se ejecutaron durante la implantación; los archivos de script de este paquete son una consolidación posterior. Su ejecución completa en las VMs debe registrarse sin inventar resultados. Véase [control de validaciones](docs/validacion_y_limitaciones.md).

## Documentación

- [Inventario y comunicaciones](docs/inventario_y_red.md)
- [Copias y recuperación de FS01](docs/copias_fs01.md)
- [Validaciones y limitaciones](docs/validacion_y_limitaciones.md)
- [Índice de evidencias](docs/evidencias.md)
- [Operación y tratamiento de secretos](docs/operacion_y_seguridad.md)
- [Fuentes técnicas oficiales](docs/fuentes.md)

## Historial y autoría

El historial Git comienza cuando se inicializa y se realizan commits reales. No se pretende reconstruir fechas ni commits de trabajos anteriores. Las horas reales del proyecto deben mantenerse en el registro del alumno; este paquete no las estima ni las inventa.

El acceso remoto al repositorio y su URL todavía deben configurarse. No se incluye una URL ficticia.
