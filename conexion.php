<?php
$servidor  = "localhost";
$baseDatos = "tecnostock";
$usuarioBd = "root";
$claveBd   = "";

try {
    $conexion = new PDO(
        "mysql:host=$servidor;dbname=$baseDatos;charset=utf8mb4",
        $usuarioBd,
        $claveBd
    );

    $conexion->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    $conexion->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);

} catch (PDOException $error) {
    die("No se pudo conectar a la base de datos.");
}
