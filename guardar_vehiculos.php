<?php
include "conexion.php";

$numero  = (int) ($_POST["v-numero"] ?? 0);
$tipo    = $_POST["v-tipo"] ?? "";
$patente = $_POST["v-patente"] ?? "";
$estado  = $_POST["v-estado"] ?? "";
$salida  = $_POST["v-salida"] ?? "";
$entrada = $_POST["v-entrada"] ?? "";

$mensaje = "No se guardo nada";

if ($numero != 0) {
    $consulta = "INSERT INTO vehiculos (numero, tipo, patente, estado, h_salida, h_entrada) VALUES ($numero, '$tipo', '$patente', '$estado', '$salida', '$entrada')";
    if (mysqli_query($conn, $consulta)) {
        $mensaje = "Vehiculo guardado";
    } else {
        $mensaje = "Error: " . addslashes(mysqli_error($conn));
    }
}

echo "<script>alert('$mensaje'); window.location='vehiculos.php';</script>";
?>