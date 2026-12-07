$ErrorActionPreference = 'Stop'
$origen = $PSScriptRoot
$destino = 'C:\xampp\htdocs\edu_games'

if (-not (Test-Path $destino)) {
    throw "No se encontró la carpeta del proyecto: $destino. Verifica que EDU GAMES esté instalado en XAMPP."
}

$archivos = @(
    'app.php',
    'login.php',
    'estudiante\aventura.php',
    'css\tema-futurista.css',
    'css\aventura.css',
    'js\aventura.js'
)

foreach ($archivo in $archivos) {
    $fuente = Join-Path $origen $archivo
    if (-not (Test-Path $fuente)) {
        throw "Falta el archivo de actualización: $archivo"
    }
    $rutaDestino = Join-Path $destino $archivo
    $carpeta = Split-Path -Parent $rutaDestino
    New-Item -ItemType Directory -Force -Path $carpeta | Out-Null
    Copy-Item -LiteralPath $fuente -Destination $rutaDestino -Force
    Write-Host "Actualizado: $archivo" -ForegroundColor Green
}

Write-Host ''
Write-Host 'Diseño blanco y guinda aplicado.' -ForegroundColor Cyan
Write-Host 'No se creó respaldo y no se modificó la base de datos.' -ForegroundColor Cyan
Write-Host 'Abre http://localhost/edu_games/ y presiona Ctrl + F5.' -ForegroundColor Yellow
