<?php
if (session_status() !== PHP_SESSION_ACTIVE) {
    session_start();
}

require_once __DIR__ . '/../includes/funciones.php';
require_once __DIR__ . '/../config/conexion.php';

if (
    empty($_SESSION['id_usuario']) ||
    ($_SESSION['rol'] ?? '') !== 'estudiante'
) {
    header('Location: /edu_games/login.php');
    exit;
}

$nombreArea = $areaBusqueda ?? '';

$stmt = $conexion->prepare("
    SELECT id_area, nombre, descripcion
    FROM areas
    WHERE LOWER(nombre) = LOWER(?)
      AND estado = 'Activo'
    LIMIT 1
");
$stmt->execute([$nombreArea]);
$area = $stmt->fetch();

$juegos = [];

if ($area) {
    $stmt = $conexion->prepare("
        SELECT id_juego, nombre, descripcion, instrucciones
        FROM juegos
        WHERE id_area = ?
          AND estado = 'Activo'
        ORDER BY nombre ASC
    ");
    $stmt->execute([$area['id_area']]);
    $juegos = $stmt->fetchAll();
}

function juego_h($valor) {
    return htmlspecialchars((string)$valor, ENT_QUOTES, 'UTF-8');
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= juego_h($nombreArea) ?> | EDU GAMES</title>
    <link rel="stylesheet" href="/edu_games/css/estilos.css">
    <script defer src="/edu_games/js/juegos.js"></script>
</head>
<body class="juegos-area-body">
    <main class="juegos-area-contenedor">
        <header class="juegos-area-cabecera">
            <a class="juegos-volver" href="/edu_games/estudiante/dashboard.php">
                ← Volver al panel
            </a>
            <span class="juegos-etiqueta">EDU GAMES</span>
            <h1><?= juego_h($nombreArea) ?></h1>
            <p>
                Aprende, practica y demuestra lo que sabes jugando.
            </p>
        </header>

        <?php if (!$area): ?>
            <section class="juegos-vacio">
                <h2>Área todavía no disponible</h2>
                <p>
                    Esta área no está registrada o se encuentra inactiva.
                    Comunícate con tu docente o administrador.
                </p>
            </section>
        <?php elseif (count($juegos) === 0): ?>
            <section class="juegos-vacio">
                <h2>Próximamente habrá juegos</h2>
                <p>
                    Todavía no hay juegos activos registrados para esta área.
                </p>
                <a href="/edu_games/estudiante/cuestionarios.php" class="juegos-boton">
                    Ver cuestionarios disponibles
                </a>
            </section>
        <?php else: ?>
            <section class="juegos-area-intro">
                <h2>¡Es momento de aprender!</h2>
                <p>
                    Estos son los juegos activos registrados para esta área.
                </p>
            </section>

            <section class="juegos-area-lista">
                <?php foreach ($juegos as $juego): ?>
                    <article class="juegos-area-tarjeta">
                        <div class="juegos-area-icono">🎮</div>
                        <div class="juegos-area-detalle">
                            <h2><?= juego_h($juego['nombre']) ?></h2>
                            <p>
                                <?= juego_h(
                                    $juego['descripcion'] ?: 'Actividad educativa'
                                ) ?>
                            </p>
                            <?php if (!empty($juego['instrucciones'])): ?>
                                <p class="juegos-instrucciones">
                                    <?= nl2br(juego_h($juego['instrucciones'])) ?>
                                </p>
                            <?php endif; ?>
                        </div>
                        <a
                            href="/edu_games/estudiante/cuestionarios.php"
                            class="juegos-boton"
                        >
                            Ver cuestionarios
                        </a>
                    </article>
                <?php endforeach; ?>
            </section>
        <?php endif; ?>
    </main>
</body>
</html>