<?php
include "conexion.php";

$nombre      = $_POST["m-nombre"] ?? "";
$categoria   = (int) ($_POST["m-categoria"] ?? 0);
$cantidad    = (int) ($_POST["m-cantidad"] ?? 0);
$estado      = $_POST["m-estado"] ?? "";
$descripcion = $_POST["m-descripcion"] ?? "";

$id_material = (int) ($_POST["mov-material"] ?? 0);
$fecha       = $_POST["mov-fecha"] ?? "";
$tipo        = $_POST["mov-tipo"] ?? "";
$ingreso     = (int) ($_POST["mov-ingreso"] ?? 0);
$retiro      = (int) ($_POST["mov-retiro"] ?? 0);
$obs         = $_POST["mov-obs"] ?? "";

if ($nombre != "") {
    $consulta = "INSERT INTO material (nombre, id_categoria, cantidad, estado, descripcion) VALUES ('$nombre', $categoria, $cantidad, '$estado', '$descripcion')";
    mysqli_query($conn, $consulta);
}

if ($id_material != 0) {
    $consulta2 = "INSERT INTO movimiento (id_material, fecha, tipo, ingreso, retiro, observaciones) VALUES ($id_material, '$fecha', '$tipo', $ingreso, $retiro, '$obs')";
    mysqli_query($conn, $consulta2);
}

header("Location: materiales.php");
?>