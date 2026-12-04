# Solo lectura. No crea, borra ni programa copias; no formatea discos.
# Ejecutar en FS01, PowerShell como administrador.
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
if ($env:COMPUTERNAME -ne 'FS01') {
    throw 'Este script corresponde al servidor FS01.'
}
Import-Module WindowsServerBackup -ErrorAction Stop

Get-Date
Get-TimeZone | Select-Object Id, DisplayName
Get-WBSummary | Format-List *
Get-Volume -DriveLetter E | Format-Table DriveLetter, FileSystemLabel, Size, SizeRemaining

# Sin parametros, enable backup consulta la configuracion existente.
wbadmin enable backup
if ($LASTEXITCODE -ne 0) { throw 'No se pudo consultar la programacion.' }
wbadmin get versions -backupTarget:E:
if ($LASTEXITCODE -ne 0) { throw 'No se pudo consultar una version de copia en E:.' }

Write-Output 'Consultas completadas. Revisar origen D:, destino E:, horario 20:00 y resultado de la ultima copia.'
Write-Output 'No se ha demostrado una retencion fija ni una recuperacion integral del servidor.'
