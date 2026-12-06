# Solo lectura. Ejecutar en PC01, no en el ordenador fisico administrador.
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'

if (-not (Get-NetIPAddress -AddressFamily IPv4 | Where-Object IPAddress -eq '192.168.40.100')) {
    throw 'No se encuentra la IP de PC01 (192.168.40.100). No ejecutar en otra maquina.'
}

$dnsTFG = @(Resolve-DnsName 'intranet.corp.empresa.test' -Type A -DnsOnly)
if (-not ($dnsTFG | Where-Object IPAddress -eq '192.168.30.30')) {
    throw 'La intranet no resuelve a 192.168.30.30.'
}

$pruebasTFG = @(
    @{ Servicio = 'Intranet HTTP'; IP = '192.168.30.30'; Puerto = 80; Esperado = $true }
    @{ Servicio = 'Intranet HTTPS'; IP = '192.168.30.30'; Puerto = 443; Esperado = $true }
    @{ Servicio = 'SSH LNX01'; IP = '192.168.30.30'; Puerto = 22; Esperado = $false }
    @{ Servicio = 'Agente Wazuh'; IP = '192.168.30.40'; Puerto = 1514; Esperado = $true }
    @{ Servicio = 'Registro Wazuh'; IP = '192.168.30.40'; Puerto = 1515; Esperado = $true }
    @{ Servicio = 'Panel Wazuh'; IP = '192.168.30.40'; Puerto = 443; Esperado = $false }
    @{ Servicio = 'SSH WAZ01'; IP = '192.168.30.40'; Puerto = 22; Esperado = $false }
)

$resultadosTFG = @(foreach ($pruebaTFG in $pruebasTFG) {
    $conexionTFG = Test-NetConnection -ComputerName $pruebaTFG.IP -Port $pruebaTFG.Puerto -WarningAction SilentlyContinue
    [pscustomobject]@{
        Servicio = $pruebaTFG.Servicio
        Destino = $pruebaTFG.IP
        Origen = [string]$conexionTFG.SourceAddress.IPAddress
        Puerto = $pruebaTFG.Puerto
        Esperado = $pruebaTFG.Esperado
        Obtenido = [bool]$conexionTFG.TcpTestSucceeded
        Cumple = (($conexionTFG.TcpTestSucceeded -eq $pruebaTFG.Esperado) -and ([string]$conexionTFG.SourceAddress.IPAddress -eq '192.168.40.100'))
    }
})
$resultadosTFG | Format-Table -AutoSize
if ($resultadosTFG | Where-Object { -not $_.Cumple }) {
    throw 'Hay controles que no coinciden con la politica esperada. No cambiar reglas automaticamente.'
}
Write-Output 'OK: DNS y pruebas TCP desde PC01 coinciden con la politica esperada.'
Write-Output 'Un puerto inaccesible por si solo no identifica la causa: revisar reglas/logs si se requiere atribuir el bloqueo.'

# Requiere la CA del laboratorio instalada previamente en PC01.
# No se omite ni se modifica la validacion de certificados de Windows.
$webTFG = Invoke-WebRequest -Uri 'https://intranet.corp.empresa.test/' -UseBasicParsing -MaximumRedirection 0 -TimeoutSec 20 -ErrorAction Stop
if (($webTFG.StatusCode -ne 200) -or
    (-not ([string]$webTFG.Content).Contains('<h1>Intranet corporativa</h1>'))) {
    throw 'HTTPS no devuelve 200 con el contenido esperado de la intranet.'
}
Write-Output 'OK: HTTPS devuelve 200 con certificado aceptado por Windows y contenido correcto.'
