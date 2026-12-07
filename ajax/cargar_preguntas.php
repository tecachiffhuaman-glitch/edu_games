<?php
require_once __DIR__ . '/_comun.php';

eg_exigir_estudiante();

$idPartida = (int)($_GET['id_partida'] ?? $_POST['id_partida'] ?? 0);
if ($idPartida < 1) eg_json(false, 'Partida no vÃ¡lida.');

$stmt = $conexion->prepare("
    SELECT pa.id_partida, pa.total_preguntas, pa.estado,
           c.tiempo_minutos,
           GREATEST(0, TIMESTAMPDIFF(SECOND, NOW(),
               DATE_ADD(pa.fecha_inicio, INTERVAL c.tiempo_minutos MINUTE)
           )) AS segundos_restantes
    FROM partidas pa
    INNER JOIN cuestionarios c ON c.id_cuestionario = pa.id_cuestionario
    WHERE pa.id_partida = ? AND pa.id_estudiante = ?
    LIMIT 1
");
$stmt->execute([$idPartida, eg_usuario_actual()]);
$partida = $stmt->fetch();

if (!$partida || $partida['estado'] !== 'En curso') {
    eg_json(false, 'La partida no existe o ya terminÃ³.');
}

$restante = (int)$partida['segundos_restantes'];
if ($restante <= 0) {
    $cerrar = $conexion->prepare("
        UPDATE partidas
        SET estado = 'Abandonada', fecha_fin = NOW()
        WHERE id_partida = ?
          AND id_estudiante = ?
          AND estado = 'En curso'
    ");
    $cerrar->execute([$idPartida, eg_usuario_actual()]);

    eg_json(true, 'Tiempo terminado. La prueba se ha cerrado.', [
        'tiempo_agotado' => true,
        'finalizada' => false,
        'segundos_restantes' => 0
    ]);
}

$stmt = $conexion->prepare("
    SELECT pp.id_partida_pregunta, pp.orden, p.id_pregunta,
           p.enunciado, p.dificultad
    FROM partida_preguntas pp
    INNER JOIN preguntas p ON p.id_pregunta = pp.id_pregunta
    LEFT JOIN respuestas_estudiantes r
        ON r.id_partida_pregunta = pp.id_partida_pregunta
    WHERE pp.id_partida = ? AND r.id_respuesta IS NULL
    ORDER BY pp.orden ASC
    LIMIT 1
");
$stmt->execute([$idPartida]);
$pregunta = $stmt->fetch();

if (!$pregunta) {
    eg_json(true, 'No quedan preguntas pendientes.', [
        'finalizada' => true,
        'segundos_restantes' => $restante
    ]);
}

$stmt = $conexion->prepare("
    SELECT id_opcion, texto_opcion
    FROM opciones
    WHERE id_pregunta = ?
    ORDER BY RAND()
");
$stmt->execute([$pregunta['id_pregunta']]);
$opciones = $stmt->fetchAll();

if (count($opciones) < 2) {
    eg_json(false, 'Esta pregunta no tiene suficientes alternativas.');
}

eg_json(true, 'Pregunta cargada.', [
    'finalizada' => false,
    'tiempo_agotado' => false,
    'segundos_restantes' => $restante,
    'pregunta' => $pregunta,
    'opciones' => $opciones,
    'total_preguntas' => (int)$partida['total_preguntas']
]);
