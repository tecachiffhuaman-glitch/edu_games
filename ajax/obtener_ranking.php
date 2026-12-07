<?php
require_once __DIR__ . '/_comun.php';

if (eg_usuario_actual() < 1) {
    http_response_code(403);
    eg_json(false, 'Debes iniciar sesión.');
}

$stmt = $conexion->prepare("
    SELECT
        u.id_usuario,
        CONCAT(u.nombres, ' ', u.apellidos) AS estudiante,
        MAX(p.puntaje) AS mejor_puntaje,
        COUNT(p.id_partida) AS partidas_finalizadas
    FROM usuarios u
    INNER JOIN partidas p
        ON p.id_estudiante = u.id_usuario
    WHERE u.rol = 'estudiante'
      AND u.estado = 'Activo'
      AND p.estado = 'Finalizada'
    GROUP BY
        u.id_usuario,
        u.nombres,
        u.apellidos
    ORDER BY
        mejor_puntaje DESC,
        partidas_finalizadas DESC,
        estudiante ASC
    LIMIT 10
");

$stmt->execute();

eg_json(true, 'Ranking obtenido.', [
    'ranking' => $stmt->fetchAll()
]);