<?php
require_once __DIR__ . '/_comun.php';

eg_exigir_estudiante();
eg_validar_csrf();

$idPartida = (int)($_POST['id_partida'] ?? 0);

if ($idPartida < 1) {
    eg_json(false, 'Partida no válida.');
}

$stmt = $conexion->prepare("
    SELECT id_partida, total_preguntas, estado
    FROM partidas
    WHERE id_partida = ?
      AND id_estudiante = ?
    LIMIT 1
");

$stmt->execute([
    $idPartida,
    eg_usuario_actual()
]);

$partida = $stmt->fetch();

if (!$partida) {
    eg_json(false, 'No se encontró la partida.');
}

if ($partida['estado'] !== 'En curso') {
    eg_json(false, 'La partida ya no está disponible.');
}

$stmt = $conexion->prepare("
    SELECT
        COUNT(pp.id_partida_pregunta) AS asignadas,
        COUNT(r.id_respuesta) AS respondidas,
        COALESCE(SUM(r.es_correcta), 0) AS aciertos
    FROM partida_preguntas pp
    LEFT JOIN respuestas_estudiantes r
        ON r.id_partida_pregunta = pp.id_partida_pregunta
    WHERE pp.id_partida = ?
");

$stmt->execute([$idPartida]);
$conteo = $stmt->fetch();

$totalDeclarado = (int)$partida['total_preguntas'];
$totalAsignado = (int)$conteo['asignadas'];
$respondidas = (int)$conteo['respondidas'];
$aciertos = (int)$conteo['aciertos'];

if (
    $totalDeclarado < 1 ||
    $totalAsignado !== $totalDeclarado
) {
    eg_json(false, 'La cantidad de preguntas de esta partida no coincide.');
}

if ($respondidas !== $totalAsignado) {
    eg_json(false, 'Todavía hay preguntas sin responder.', [
        'respondidas' => $respondidas,
        'total' => $totalAsignado
    ]);
}

$errores = $totalAsignado - $aciertos;
$puntaje = round(($aciertos / $totalAsignado) * 20, 2);

$stmt = $conexion->prepare("
    UPDATE partidas
    SET
        puntaje = ?,
        aciertos = ?,
        errores = ?,
        estado = 'Finalizada',
        fecha_fin = NOW()
    WHERE id_partida = ?
      AND id_estudiante = ?
      AND estado = 'En curso'
");

$stmt->execute([
    $puntaje,
    $aciertos,
    $errores,
    $idPartida,
    eg_usuario_actual()
]);

if ($stmt->rowCount() !== 1) {
    eg_json(false, 'No se pudo finalizar la partida. Actualiza e inténtalo nuevamente.');
}

eg_json(true, 'Partida finalizada correctamente.', [
    'puntaje' => $puntaje,
    'aciertos' => $aciertos,
    'errores' => $errores,
    'total' => $totalAsignado
]);