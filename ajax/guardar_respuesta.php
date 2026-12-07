<?php
require_once __DIR__ . '/_comun.php';

eg_exigir_estudiante();
eg_validar_csrf();

$idPartidaPregunta = (int)($_POST['id_partida_pregunta'] ?? 0);
$idOpcion = (int)($_POST['id_opcion'] ?? 0);

if ($idPartidaPregunta < 1 || $idOpcion < 1) {
    eg_json(false, 'Faltan datos para registrar la respuesta.');
}

$stmt = $conexion->prepare("
    SELECT
        pp.id_partida_pregunta,
        pp.id_partida,
        pp.id_pregunta,
        p.explicacion
    FROM partida_preguntas pp
    INNER JOIN partidas pa
        ON pa.id_partida = pp.id_partida
    INNER JOIN preguntas p
        ON p.id_pregunta = pp.id_pregunta
    WHERE pp.id_partida_pregunta = ?
      AND pa.id_estudiante = ?
      AND pa.estado = 'En curso'
      AND NOT EXISTS (
          SELECT 1
          FROM partida_preguntas anterior
          LEFT JOIN respuestas_estudiantes ra
              ON ra.id_partida_pregunta = anterior.id_partida_pregunta
          WHERE anterior.id_partida = pp.id_partida
            AND anterior.orden < pp.orden
            AND ra.id_respuesta IS NULL
      )
    LIMIT 1
");

$stmt->execute([
    $idPartidaPregunta,
    eg_usuario_actual()
]);

$fila = $stmt->fetch();

if (!$fila) {
    eg_json(false, 'La pregunta no corresponde al turno actual de tu partida.');
}

$stmt = $conexion->prepare("
    SELECT es_correcta
    FROM opciones
    WHERE id_opcion = ?
      AND id_pregunta = ?
    LIMIT 1
");

$stmt->execute([
    $idOpcion,
    $fila['id_pregunta']
]);

$opcion = $stmt->fetch();

if (!$opcion) {
    eg_json(false, 'La opción seleccionada no pertenece a esta pregunta.');
}

try {
    $stmt = $conexion->prepare("
        INSERT INTO respuestas_estudiantes
            (id_partida_pregunta, id_opcion, es_correcta)
        VALUES (?, ?, ?)
    ");

    $correcta = (int)$opcion['es_correcta'];

    $stmt->execute([
        $idPartidaPregunta,
        $idOpcion,
        $correcta
    ]);

} catch (PDOException $e) {
    eg_json(false, 'No se pudo guardar la respuesta. Puede que ya haya sido registrada.');
}

eg_json(true, 'Respuesta guardada.', [
    'correcta' => (bool)$correcta,
    'explicacion' => $fila['explicacion'] ?? ''
]);