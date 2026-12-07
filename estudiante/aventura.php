
<?php
require_once __DIR__ . '/../includes/funciones.php';
verificarRol('estudiante');

$uid = (int)$_SESSION['id_usuario'];

$u = $conexion->prepare("
    SELECT u.id_grado, u.id_seccion,
           s.id_grado AS grado_seccion
    FROM usuarios u
    LEFT JOIN secciones s ON s.id_seccion = u.id_seccion
    WHERE u.id_usuario = ?
      AND u.rol = 'estudiante'
      AND u.estado = 'Activo'
");
$u->execute([$uid]);
$alumno = $u->fetch();

if (
    !$alumno ||
    !$alumno['id_grado'] ||
    !$alumno['id_seccion'] ||
    (int)$alumno['grado_seccion'] !== (int)$alumno['id_grado']
) {
    http_response_code(400);
    exit('Tu cuenta debe estar registrada por un docente en un grado y sección válidos para poder jugar.');
}

$grado = (int)$alumno['id_grado'];

// Avatar único del juego.
$avatarJuego = '🦸‍♂️';

function av_escape($v) {
    return htmlspecialchars((string)$v, ENT_QUOTES, 'UTF-8');
}

function av_nueva_pregunta(PDO $db, int $partida, int $grado): bool {

    $sql = "
        SELECT p.id_pregunta
        FROM preguntas p
        WHERE p.estado = 'Activo'
          AND (
              SELECT COUNT(*)
              FROM opciones o
              WHERE o.id_pregunta = p.id_pregunta
          ) >= 2
          AND NOT EXISTS (
              SELECT 1
              FROM aventura_preguntas_usadas x
              WHERE x.id_partida_aventura = ?
                AND x.id_pregunta = p.id_pregunta
          )
        ORDER BY RAND()
        LIMIT 1
    ";

    $q = $db->prepare($sql);
    $q->execute([$partida]);
    $id = (int)$q->fetchColumn();

    if (!$id) {
        $d = $db->prepare("
            DELETE FROM aventura_preguntas_usadas
            WHERE id_partida_aventura = ?
        ");
        $d->execute([$partida]);

        $q = $db->prepare("
            SELECT p.id_pregunta
            FROM preguntas p
            WHERE p.estado = 'Activo'
              AND (
                  SELECT COUNT(*)
                  FROM opciones o
                  WHERE o.id_pregunta = p.id_pregunta
              ) >= 2
            ORDER BY RAND()
            LIMIT 1
        ");

        $id = (int)$q->fetchColumn();
    }

    if (!$id) {
        return false;
    }

    $i = $db->prepare("
        INSERT IGNORE INTO aventura_preguntas_usadas
        (id_partida_aventura, id_pregunta)
        VALUES (?, ?)
    ");
    $i->execute([$partida, $id]);

    $up = $db->prepare("
        UPDATE aventura_partidas
        SET pregunta_actual = ?,
            pregunta_limite = DATE_ADD(NOW(), INTERVAL 20 SECOND)
        WHERE id_partida_aventura = ?
    ");
    $up->execute([$id, $partida]);

    return true;
}

function av_golpe(PDO $db, array &$p, bool $correcta, bool $tiempo = false): string {

    if ($correcta) {
        $p['total_correctas']++;
        $p['puntos'] += 10;
        $p['racha_correctas']++;

        $msg = '¡Correcto! +10 puntos.';

        if ($p['racha_correctas'] >= 3 && !(int)$p['escudo']) {
            $p['escudo'] = 1;
            $p['racha_correctas'] = 0;
            $msg .= ' ¡Ganaste un escudo!';
        }

    } else {
        $p['total_errores']++;
        $p['racha_correctas'] = 0;

        if ((int)$p['escudo']) {
            $p['escudo'] = 0;

            $msg = $tiempo
                ? '¡Se acabó el tiempo! El escudo bloqueó el ataque.'
                : '¡Respuesta incorrecta! El escudo bloqueó el ataque.';

        } else {
            $p['vidas']--;

            $msg = $tiempo
                ? '¡Tiempo agotado! Perdiste una vida.'
                : '¡El monstruo atacó! Perdiste una vida.';
        }
    }

    return $msg;
}

$flash = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    csrf_validar();

    $pid = (int)($_POST['partida'] ?? 0);

    $q = $conexion->prepare("
        SELECT *
        FROM aventura_partidas
        WHERE id_partida_aventura = ?
          AND id_estudiante = ?
          AND estado = 'En curso'
        FOR UPDATE
    ");

    $conexion->beginTransaction();

    try {

        $q->execute([$pid, $uid]);
        $p = $q->fetch();

        if (!$p) {
            throw new Exception('La partida ya no está activa.');
        }

        $pregunta = (int)$p['pregunta_actual'];

        if (!$pregunta) {
            throw new Exception('No hay pregunta activa.');
        }

        $opt = (int)($_POST['opcion'] ?? 0);
        $timeout = isset($_POST['tiempo_agotado']);
        $correcta = false;

        if (!$timeout) {
            $c = $conexion->prepare("
                SELECT es_correcta
                FROM opciones
                WHERE id_opcion = ?
                  AND id_pregunta = ?
            ");

            $c->execute([$opt, $pregunta]);
            $v = $c->fetchColumn();

            if ($v === false) {
                throw new Exception('Selecciona una opción válida.');
            }

            $correcta = (int)$v === 1;

        } else {
            $opt = 0;
        }

        $vence = $conexion->prepare("
            SELECT (
                pregunta_limite IS NULL
                OR pregunta_limite < NOW()
            )
            FROM aventura_partidas
            WHERE id_partida_aventura = ?
        ");

        $vence->execute([$pid]);
        $vencida = (bool)$vence->fetchColumn();

        if ($vencida) {
            $correcta = false;
            $timeout = true;
            $opt = 0;
        }

        $ins = $conexion->prepare("
            INSERT INTO aventura_respuestas
            (id_partida_aventura, id_pregunta, id_opcion, es_correcta, tipo)
            VALUES (?, ?, ?, ?, ?)
        ");

        $ins->execute([
            $pid,
            $pregunta,
            $opt ?: null,
            $correcta ? 1 : 0,
            $timeout ? 'tiempo' : 'respuesta'
        ]);

        $flash = av_golpe($conexion, $p, $correcta, $timeout);

        if ((int)$p['vidas'] <= 0) {

            $fin = $conexion->prepare("
                UPDATE aventura_partidas
                SET vidas = 0,
                    escudo = ?,
                    racha_correctas = ?,
                    puntos = ?,
                    total_correctas = ?,
                    total_errores = ?,
                    estado = 'Finalizada',
                    fecha_fin = NOW(),
                    pregunta_actual = NULL,
                    pregunta_limite = NULL
                WHERE id_partida_aventura = ?
            ");

            $fin->execute([
                $p['escudo'],
                $p['racha_correctas'],
                $p['puntos'],
                $p['total_correctas'],
                $p['total_errores'],
                $pid
            ]);

        } else {

            $up = $conexion->prepare("
                UPDATE aventura_partidas
                SET vidas = ?,
                    escudo = ?,
                    racha_correctas = ?,
                    puntos = ?,
                    total_correctas = ?,
                    total_errores = ?
                WHERE id_partida_aventura = ?
            ");

            $up->execute([
                $p['vidas'],
                $p['escudo'],
                $p['racha_correctas'],
                $p['puntos'],
                $p['total_correctas'],
                $p['total_errores'],
                $pid
            ]);

            if (!av_nueva_pregunta($conexion, $pid, $grado)) {

                $conexion->prepare("
                    UPDATE aventura_partidas
                    SET estado = 'Finalizada',
                        fecha_fin = NOW(),
                        pregunta_actual = NULL,
                        pregunta_limite = NULL
                    WHERE id_partida_aventura = ?
                ")->execute([$pid]);

                $flash .= ' No hay más preguntas activas disponibles.';
            }
        }

        $conexion->commit();

        $_SESSION['aventura_flash'] = $flash;

        // Al responder, vuelve directamente a las estadísticas y pregunta.
        header('Location: aventura.php#av-juego');
        exit;

    } catch (Throwable $e) {

        if ($conexion->inTransaction()) {
            $conexion->rollBack();
        }

        $flash = $e->getMessage();
    }
}

// Crear una nueva partida.
if (isset($_GET['nueva'])) {

    $conexion->beginTransaction();

    try {

        $ins = $conexion->prepare("
            INSERT INTO aventura_partidas (id_estudiante, id_grado)
            VALUES (?, ?)
        ");

        $ins->execute([$uid, $grado]);

        $pid = (int)$conexion->lastInsertId();

        if (!av_nueva_pregunta($conexion, $pid, $grado)) {
            throw new Exception(
                'Aún no hay preguntas activas disponibles. Pide a un docente que registre preguntas con al menos dos opciones.'
            );
        }

        $conexion->commit();

        header('Location: aventura.php#av-juego');
        exit;

    } catch (Throwable $e) {

        if ($conexion->inTransaction()) {
            $conexion->rollBack();
        }

        $flash = $e->getMessage();
    }
}

// Recuperar mensajes.
if (isset($_SESSION['aventura_flash'])) {
    $flash = $_SESSION['aventura_flash'];
    unset($_SESSION['aventura_flash']);
}

// Buscar partida activa.
$q = $conexion->prepare("
    SELECT *
    FROM aventura_partidas
    WHERE id_estudiante = ?
      AND estado = 'En curso'
    ORDER BY id_partida_aventura DESC
    LIMIT 1
");

$q->execute([$uid]);
$partida = $q->fetch();

$preg = null;
$opciones = [];
$restante = 0;

// Cargar pregunta y opciones.
if ($partida && $partida['pregunta_actual']) {

    $q = $conexion->prepare("
        SELECT id_pregunta, enunciado, explicacion
        FROM preguntas
        WHERE id_pregunta = ?
    ");

    $q->execute([$partida['pregunta_actual']]);
    $preg = $q->fetch();

    if ($preg) {

        $q = $conexion->prepare("
            SELECT id_opcion, texto_opcion
            FROM opciones
            WHERE id_pregunta = ?
            ORDER BY RAND()
        ");

        $q->execute([$preg['id_pregunta']]);
        $opciones = $q->fetchAll();

        $rt = $conexion->prepare("
            SELECT GREATEST(
                0,
                TIMESTAMPDIFF(SECOND, NOW(), pregunta_limite)
            )
            FROM aventura_partidas
            WHERE id_partida_aventura = ?
        ");

        $rt->execute([$partida['id_partida_aventura']]);
        $restante = (int)$rt->fetchColumn();
    }
}

// Historial.
$hist = $conexion->prepare("
    SELECT puntos, total_correctas, total_errores, fecha_inicio, estado
    FROM aventura_partidas
    WHERE id_estudiante = ?
    ORDER BY id_partida_aventura DESC
    LIMIT 5
");

$hist->execute([$uid]);
$historial = $hist->fetchAll();
?>

<!doctype html>
<html lang="es">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Aventura de conocimientos | EDU GAMES</title>

    <link rel="stylesheet" href="../css/estilos.css?v=20261207b">
    <link rel="stylesheet" href="../css/tema-futurista.css?v=20261207b">
    <link rel="stylesheet" href="../css/aventura.css?v=20261207b">

    <script defer src="../js/principal.js?v=20261207b"></script>
    <script defer src="../js/interfaz.js?v=20261207b"></script>
    <script defer src="../js/aventura.js?v=20261207b"></script>
</head>

<body>

<div class="av-wrap">

    <p>
        <a class="av-back" href="dashboard.php">
            ← Volver al panel
        </a>
    </p>

    <section class="av-hero">

        <div>
            <h1>⚔ Aventura de conocimientos</h1>

            <p>
                Responde correctamente, protege tus vidas
                y derrota al monstruo con tu conocimiento.
            </p>

            <p>
                <b>Reglas:</b>
                tienes 3 vidas; cada 3 aciertos seguidos
                consigues un escudo. El escudo bloquea un ataque.
                Cada pregunta tiene 20 segundos.
            </p>
        </div>

        <img
            src="../img/heroe_aventura.png"
            alt="Héroe escolar frente al monstruo mágico"
        >

    </section>

    <?php if ($flash): ?>
        <div class="av-flash">
            <?= av_escape($flash) ?>
        </div>
    <?php endif; ?>

    <?php if ($partida && $preg): ?>

        <div class="av-stats" id="av-juego">

            <div class="av-stat av-stat-avatar">
                <span>Mi héroe</span>
                <b><?= $avatarJuego ?></b>
            </div>

            <div class="av-stat">
                <span>Vidas</span>
                <b>
                    <?= str_repeat('❤️', (int)$partida['vidas']) ?>
                    <?= str_repeat('🖤', 3 - (int)$partida['vidas']) ?>
                </b>
            </div>

            <div class="av-stat">
                <span>Escudo</span>
                <b>
                    <?= $partida['escudo'] ? '🛡️ Activo' : '—' ?>
                </b>
            </div>

            <div class="av-stat">
                <span>Puntos</span>
                <b><?= (int)$partida['puntos'] ?></b>
            </div>

            <div class="av-stat">
                <span>Racha</span>
                <b><?= (int)$partida['racha_correctas'] ?> / 3</b>
            </div>

        </div>

        <section class="av-question" id="av-question">

            <div>
                <b>Pregunta</b>

                <span class="av-count-wrap">
                    ⏱
                    <strong
                        id="av-count"
                        data-seconds="<?= $restante ?>"
                    ><?= $restante ?></strong>
                    s
                </span>
            </div>

            <div class="av-time">
                <span
                    id="av-bar"
                    data-progress="<?= $restante / 20 * 100 ?>"
                ></span>
            </div>

            <h2><?= av_escape($preg['enunciado']) ?></h2>

            <form method="post" id="av-form">

                <?= csrf_campo() ?>

                <input
                    type="hidden"
                    name="partida"
                    value="<?= $partida['id_partida_aventura'] ?>"
                >

                <div class="av-options">

                    <?php foreach ($opciones as $i => $op): ?>

                        <label>
                            <input
                                type="radio"
                                name="opcion"
                                value="<?= $op['id_opcion'] ?>"
                                required
                            >

                            <?= chr(65 + $i) ?>.
                            <?= av_escape($op['texto_opcion']) ?>
                        </label>

                    <?php endforeach; ?>

                </div>

                <p>
                    <button class="av-btn" id="av-send">
                        Responder
                    </button>
                </p>

            </form>

            <form
                method="post"
                id="av-timeout"
                class="av-hidden"
            >

                <?= csrf_campo() ?>

                <input
                    type="hidden"
                    name="partida"
                    value="<?= $partida['id_partida_aventura'] ?>"
                >

                <input
                    type="hidden"
                    name="tiempo_agotado"
                    value="1"
                >

            </form>

        </section>

    <?php elseif ($partida): ?>

        <section class="av-question" id="av-juego">

            <h2>¡Aventura terminada!</h2>

            <p>
                Puntaje: <b><?= $partida['puntos'] ?></b>
                · Aciertos: <?= $partida['total_correctas'] ?>
                · Errores: <?= $partida['total_errores'] ?>
            </p>

            <a class="av-btn" href="aventura.php?nueva=1">
                Jugar otra vez
            </a>

        </section>

    <?php else: ?>

        <section class="av-question" id="av-juego">

            <h2>¿Listo para comenzar?</h2>

            <p>
                Tu partida tendrá tres vidas y preguntas aleatorias
                de todos los grados y áreas.
                Los resultados de esta aventura no alteran
                el ranking de cuestionarios.
            </p>

            <a class="av-btn" href="aventura.php?nueva=1">
                Comenzar aventura
            </a>

        </section>

    <?php endif; ?>

    <section class="av-question av-history">

        <h3>Mis últimas aventuras</h3>

        <?php if (!$historial): ?>

            <p>Aún no tienes partidas registradas.</p>

        <?php else: ?>

            <div class="av-history-table">

                <table>

                    <thead>
                        <tr>
                            <th>Fecha</th>
                            <th>Puntos</th>
                            <th>Aciertos</th>
                            <th>Errores</th>
                            <th>Estado</th>
                        </tr>
                    </thead>

                    <tbody>

                        <?php foreach ($historial as $h): ?>

                            <tr>
                                <td><?= av_escape($h['fecha_inicio']) ?></td>
                                <td><?= $h['puntos'] ?></td>
                                <td><?= $h['total_correctas'] ?></td>
                                <td><?= $h['total_errores'] ?></td>
                                <td><?= av_escape($h['estado']) ?></td>
                            </tr>

                        <?php endforeach; ?>

                    </tbody>

                </table>

            </div>

        <?php endif; ?>

    </section>

</div>

</body>
</html>
