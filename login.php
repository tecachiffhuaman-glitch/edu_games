<?php
require_once __DIR__ . "/includes/funciones.php";

if (!empty($_SESSION["id_usuario"])) {
    ir("/edu_games/index.php");
}

$error = "";

if ($_SERVER["REQUEST_METHOD"] === "POST") {
    csrf_validar();

    $usuario = trim($_POST["usuario"] ?? "");
    $password = $_POST["password"] ?? "";

    $q = $conexion->prepare(
        "SELECT * FROM usuarios WHERE usuario = ? OR dni = ? LIMIT 1"
    );
    $q->execute([$usuario, $usuario]);
    $u = $q->fetch();

    if ($u && password_verify($password, $u["password"])) {
        if ($u["estado"] !== "Activo") {
            $error = "Tu cuenta está desactivada. Comunícate con el administrador o docente.";
        } else {
            session_regenerate_id(true);

            $_SESSION["id_usuario"] = $u["id_usuario"];
            $_SESSION["nombres"] = $u["nombres"];
            $_SESSION["apellidos"] = $u["apellidos"];
            $_SESSION["rol"] = $u["rol"];

            ir("/edu_games/index.php");
        }
    } else {
        $error = "Usuario, DNI o contraseña incorrectos.";
    }
}
?>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Iniciar sesión | EDU GAMES</title>
    <link rel="stylesheet" href="css/estilos.css?v=20261204">
    <link rel="stylesheet" href="css/tema-futurista.css?v=20261207-estrellas">
    <script defer src="js/principal.js?v=20261204"></script>
    <script defer src="js/interfaz.js?v=20261204"></script>
</head>
<body>
<div class="login-fondo">
    <div class="login-caja">
        <div class="login-marca"><span class="login-marca-icono">✦</span><span class="login-marca-texto">EDU GAMES<small>APRENDE · JUEGA · SUPÉRATE</small></span></div>
        <p class="sub">Aprender jugando es más divertido</p>

        <?php
        mostrarMensaje();

        if ($error) {
            echo '<div class="alerta error">' . limpiar($error) . '</div>';
        }
        ?>

        <form method="post">
            <?= csrf_campo() ?>

            <div class="campo">
                <label>Usuario o DNI</label>
                <input name="usuario" required autocomplete="username">
            </div>

            <div class="campo">
                <label>Contraseña</label>
                <input type="password" name="password" required autocomplete="current-password">
            </div>

            <button class="btn" type="submit">Ingresar</button>
        </form>
        <p class="sub login-ayuda">¿Eres estudiante? Inicia sesión para acceder a tus cuestionarios y a la Aventura de conocimientos.</p>
    </div>
</div>
</body>
</html>
