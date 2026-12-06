# Copias y recuperación de FS01

## Alcance real

| Elemento | Configuración observada |
|---|---|
| Origen | Volumen `D:` — DATOS |
| Datos compartidos | `D:\DatosEmpresa\Administracion`, `Comercial`, `Comun`, `Soporte` |
| Destino | `E:` — BACKUP_FS01, disco virtual nuevo de 60 GiB |
| Programación | Diaria, 20:00, zona `Romance Standard Time` (Madrid) |
| Modalidad VSS | Copia (`VSS copy`) |
| Estado del sistema / bare metal | No incluidos |
| Retención | Versiones locales sujetas a la gestión de espacio de Windows Server Backup; no se garantiza un número fijo de días |

El disco nuevo fue identificado como disco 2 RAW antes de inicializarlo. Ese número describe la operación realizada, no un número universal para reutilizar en otro equipo. Los scripts entregados no inicializan ni formatean discos.

El 4 de diciembre de 2026 se observó una versión disponible, última copia correcta a las 18:33:11, resultado 0 y siguiente ejecución a las 20:00. El destino tenía aproximadamente 56,8 GiB libres. Son datos puntuales, no un histórico de varias jornadas.

Una consulta posterior confirmó la ejecución automática programada del 4 de diciembre (evidencia 43):

| Campo | Resultado observado |
|---|---|
| LastSuccessfulBackupTime | 04/12/2026 20:00:03, hora local |
| LastBackupResultHR | 0 |
| NumberOfVersions | 2 |
| NextBackupTime en esa consulta | 05/12/2026 20:00:00 |
| Versiones del catálogo | `12/04/2026-17:33` y `12/04/2026-19:00` |

Esto demuestra una ejecución automática real y dos versiones disponibles en esa fecha. No acredita por sí solo las ejecuciones de días posteriores ni una retención fija; volver a consultar el estado actual en FS01.

## Recuperación realizada

Archivo de prueba: `D:\DatosEmpresa\Comun\prueba_restauracion_tfg.txt`.

1. Crear el archivo antes de realizar la copia.
2. Ejecutar una copia con la configuración programada: `wbadmin start backup`.
3. Consultar el catálogo: `wbadmin get versions -backupTarget:E:`.
4. Recuperar únicamente el archivo a `C:\TFG_Restauracion`, manteniendo el original.
5. Comparar SHA-256 de ambos archivos; la validación correcta fue confirmada por el alumno.

Identificador exacto empleado: `12/04/2026-17:33`. Su formato es MM/DD/YYYY-HH:MM. No convertirlo manualmente a la hora local ni reutilizarlo para una copia distinta.

```powershell
# Referencia histórica de la recuperación ejecutada; no ejecutar sin revisar el catálogo.
wbadmin start recovery -version:12/04/2026-17:33 -itemType:File -items:"D:\DatosEmpresa\Comun\prueba_restauracion_tfg.txt" -backupTarget:E: -machine:FS01 -recoveryTarget:C:\TFG_Restauracion -overwrite:Skip
```

El script `scripts/windows/Validar-RestauracionFS01.ps1` solo comprueba los archivos existentes. No vuelve a lanzar la recuperación ni borra datos.

La ejecución completa de ese script y de `Comprobar-CopiasFS01.ps1` todavía está pendiente de registrar. Las consultas y la comparación manuales ya realizadas se mantienen como pruebas distintas.

## Operación y límites

- FS01 debe estar encendido a la hora programada. Tener una programación no prueba que cada ejecución futura se haya completado.
- Revisar resultados, versiones y espacio libre después de las ejecuciones; ampliar almacenamiento o ajustar el alcance si es necesario.
- No se ha demostrado una retención de 7/30 días ni resistencia ante falta de espacio. No se deben afirmar esas garantías.
- No hay copia de estado del sistema de DC01, recuperación bare-metal de FS01 ni respaldo integral de Linux/Wazuh en este procedimiento.
- Un segundo VMDK en el mismo host no protege contra pérdida del host, de su disco físico o compromiso con acceso a ambas unidades. No equivale a una estrategia 3-2-1, copia externa, offline o inmutable.
- Un hash idéntico acredita el contenido del archivo de prueba; no valida por sí solo todos los permisos, recursos SMB, todas las carpetas ni la recuperación de una infraestructura completa.
