<?php
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "sistema_bomberos";

$conn = mysqli_connect($servername, $username, $password, $dbname);

// Check conexion
if (!$conn) {
  die("Conexión fallo: " . mysqli_connect_error());
}
//echo "Conexión exitosa";
?>