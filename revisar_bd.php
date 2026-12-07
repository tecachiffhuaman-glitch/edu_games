<?php
require_once "config/conexion.php";

echo "<h2>ESTRUCTURA DE EDU GAMES</h2>";

$tablas = $conexion->query("SHOW TABLES")->fetchAll(PDO::FETCH_COLUMN);

foreach ($tablas as $tabla) {
    echo "<h3>TABLA: " . htmlspecialchars($tabla) . "</h3>";

    $consulta = $conexion->query("DESCRIBE `$tabla`");

    echo "<table border='1' cellpadding='7'>";
    echo "<tr><th>Campo</th><th>Tipo</th><th>Nulo</th><th>Clave</th><th>Default</th></tr>";

    foreach ($consulta->fetchAll(PDO::FETCH_ASSOC) as $columna) {
        echo "<tr>";
        foreach (["Field", "Type", "Null", "Key", "Default"] as $campo) {
            echo "<td>" . htmlspecialchars((string)($columna[$campo] ?? "NULL")) . "</td>";
        }
        echo "</tr>";
    }

    echo "</table>";
}
?>