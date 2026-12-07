<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
require_once __DIR__ . "/../config/conexion.php";

if (!function_exists("limpiar")) {
    function limpiar($dato) {
        return htmlspecialchars((string)$dato, ENT_QUOTES, "UTF-8");
    }
}
if (!function_exists("csrf_token")) {
    function csrf_token() {
        if (empty($_SESSION["csrf"])) {
            $_SESSION["csrf"] = bin2hex(random_bytes(32));
        }
        return $_SESSION["csrf"];
    }
}
if (!function_exists("csrf_campo")) {
    function csrf_campo() {
        return '<input type="hidden" name="csrf" value="' . limpiar(csrf_token()) . '">';
    }
}
if (!function_exists("csrf_validar")) {
    function csrf_validar() {
        if ($_SERVER["REQUEST_METHOD"] === "POST") {
            if (!isset($_POST["csrf"]) || !hash_equals($_SESSION["csrf"] ?? "", $_POST["csrf"])) {
                http_response_code(403);
                exit("Formulario vencido. Regresa e inténtalo nuevamente.");
            }
        }
    }
}
if (!function_exists("verificarSesion")) {
    function verificarSesion() {
        if (empty($_SESSION["id_usuario"])) {
            header("Location: /edu_games/login.php");
            exit;
        }
    }
}
if (!function_exists("verificarRol")) {
    function verificarRol($rol) {
        verificarSesion();
        if ($_SESSION["rol"] !== $rol) {
            header("Location: /edu_games/index.php");
            exit;
        }
    }
}
if (!function_exists("nombreCompleto")) {
    function nombreCompleto() {
        return trim(($_SESSION["nombres"] ?? "") . " " . ($_SESSION["apellidos"] ?? ""));
    }
}
if (!function_exists("mensaje")) {
    function mensaje($tipo, $texto) {
        $_SESSION["mensaje"] = ["tipo"=>$tipo, "texto"=>$texto];
    }
}
if (!function_exists("mostrarMensaje")) {
    function mostrarMensaje() {
        if (!empty($_SESSION["mensaje"])) {
            $m = $_SESSION["mensaje"];
            echo '<div class="alerta '.limpiar($m["tipo"]).'">'.limpiar($m["texto"]).'</div>';
            unset($_SESSION["mensaje"]);
        }
    }
}
function ir($url) {
    header("Location: ".$url);
    exit;
}