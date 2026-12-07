$ErrorActionPreference = 'Stop'
$origen = Split-Path -Parent $MyInvocation.MyCommand.Path
$destino = 'C:\xampp\htdocs\edu_games'
if (Test-Path $destino) {
  $marca = Get-Date -Format 'yyyyMMdd_HHmmss'
  $respaldo = "C:\xampp\htdocs\edu_games_respaldo_$marca"
  Copy-Item $destino $respaldo -Recurse
  Write-Host "Respaldo creado: $respaldo" -ForegroundColor Green
}
New-Item -ItemType Directory -Force -Path $destino | Out-Null
Get-ChildItem $origen -Force | Where-Object { $_.Name -notin @('INSTALAR_EN_XAMPP.ps1') } | ForEach-Object {
  Copy-Item $_.FullName $destino -Recurse -Force
}
Write-Host 'Archivos copiados. Ahora importa sql\INSTALACION_DESDE_CERO.sql en phpMyAdmin.' -ForegroundColor Cyan
Write-Host 'Luego abre http://localhost/edu_games/crear_admin.php' -ForegroundColor Cyan
