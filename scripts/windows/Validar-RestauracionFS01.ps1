# Solo lectura: compara archivos ya existentes. No lanza una recuperacion ni borra datos.
[CmdletBinding()]
param(
    [string]$Original = 'D:\DatosEmpresa\Comun\prueba_restauracion_tfg.txt',
    [string]$CarpetaRestaurada = 'C:\TFG_Restauracion'
)
$ErrorActionPreference = 'Stop'

if (-not (Test-Path -LiteralPath $Original -PathType Leaf)) {
    throw "No existe el archivo original: $Original"
}
if (-not (Test-Path -LiteralPath $CarpetaRestaurada -PathType Container)) {
    throw "No existe el destino de restauracion: $CarpetaRestaurada"
}

$nombreTFG = Split-Path -Leaf $Original
$archivosTFG = @(Get-ChildItem -LiteralPath $CarpetaRestaurada -Recurse -File -Filter $nombreTFG)
if ($archivosTFG.Count -ne 1) {
    throw 'Debe existir exactamente un archivo restaurado con el nombre esperado.'
}
if ([string]::Equals((Get-Item -LiteralPath $Original).FullName, $archivosTFG[0].FullName, [StringComparison]::OrdinalIgnoreCase)) {
    throw 'El original y el restaurado deben ser archivos en rutas distintas.'
}

$originalTFG = Get-FileHash -LiteralPath $Original -Algorithm SHA256
$restauradoTFG = Get-FileHash -LiteralPath $archivosTFG[0].FullName -Algorithm SHA256
$originalTFG, $restauradoTFG | Format-List Path, Algorithm, Hash
$coincideTFG = $originalTFG.Hash -eq $restauradoTFG.Hash
Write-Output "Contenido identico: $coincideTFG"
if (-not $coincideTFG) {
    throw 'Los hashes no coinciden. No dar la recuperacion por validada.'
}
Write-Output 'Validado el contenido de este archivo; no equivale a una recuperacion completa del servidor.'
