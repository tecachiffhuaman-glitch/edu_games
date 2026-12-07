<?php
if (session_status() !== PHP_SESSION_ACTIVE) {
    session_start();
}

require_once __DIR__ . '/../includes/funciones.php';
require_once __DIR__ . '/../config/conexion.php';

header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store, no-cache, must-revalidate');

function eg_json($ok, $mensaje = '', $datos = []) {
    echo json_encode(
        array_merge([
            'ok' => (bool)$ok,
            'mensaje' => $mensaje
        ], $datos),
        JSON_UNESCAPED_UNICODE
    );
    exit;
}

function eg_usuario_actual() {
    return (int)($_SESSION['id_usuario'] ?? 0);
}

function eg_exigir_estudiante() {
    if (
        eg_usuario_actual() < 1 ||
        ($_SESSION['rol'] ?? '') !== 'estudiante'
    ) {
        http_response_code(403);
        eg_json(false, 'Debes iniciar sesión como estudiante.');
    }
}

function eg_validar_csrf() {
    $tokenSesion = $_SESSION['csrf'] ?? '';
    $tokenEnviado = $_POST['csrf'] ?? '';

    if (
        $tokenSesion === '' ||
        $tokenEnviado === '' ||
        !hash_equals($tokenSesion, $tokenEnviado)
    ) {
        http_response_code(403);
        eg_json(false, 'La sesión del formulario venció. Recarga la página.');
    }
}