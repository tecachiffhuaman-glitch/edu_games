<?php
// Configuración local para XAMPP. Ajusta estos valores si tu MySQL usa otra cuenta.
$host = '127.0.0.1';
$usuario = 'root';
$password = '';
$base_datos = 'edu_games';
try {
    $conexion = new PDO(
        "mysql:host={$host};dbname={$base_datos};charset=utf8mb4",
        $usuario, $password,
        [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION, PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC, PDO::ATTR_EMULATE_PREPARES => false]
    );
    $conexion->exec("SET time_zone = '-05:00'");
} catch (PDOException $e) {
    http_response_code(500);
    exit('No se pudo conectar a EDU GAMES. Verifica MySQL, importa sql/INSTALACION_DESDE_CERO.sql y revisa config/conexion.php.');
}
