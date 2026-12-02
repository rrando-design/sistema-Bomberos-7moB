<?php
include "conexion.php";

$hora        = $_POST["hora"];
$tipo        = (int) $_POST["tipo"];
$direccion   = $_POST["direccion"];
$nombre      = $_POST["p-nombre"];
$apellido    = $_POST["p-apellido"];
$dni         = (int) $_POST["p-dni"];
$telefono    = $_POST["p-telefono"];
$edad        = (int) $_POST["p-edad"];
$sexo        = $_POST["p-sexo"];
$obs         = $_POST["p-observaciones"];

// 1) Guardar la emergencia (la fecha se pone sola con la de hoy)
$consulta = "INSERT INTO emergencia (id_tipo, fecha, hora, direccion)
        VALUES ($tipo, CURDATE(), '$hora', '$direccion')";
mysqli_query($conn, $consulta);

// Id de la emergencia que se acaba de guardar
$id_emergencia = mysqli_insert_id($conn);

// 2) Guardar la persona accidentada, solo si se escribió un nombre
if ($nombre != "") {
    $consulta2 = "INSERT INTO persona_accidentada (id_emergencia, nombre, apellido, telefono, DNI, observaciones, sexo, edad)
             VALUES ($id_emergencia, '$nombre', '$apellido', '$telefono', $dni, '$obs', '$sexo', $edad)";
    mysqli_query($conn, $consulta2);
}

echo "Emergencia guardada con éxito";

$resultado = mysqli_query($conn, "SELECT nombre FROM tipo_emergencia WHERE id_tipo = $tipo");
$fila = mysqli_fetch_assoc($resultado);
$nombre_tipo = $fila["nombre"];

?>



<h2>Emergencia guardada con éxito</h2>

<h3>Datos de la emergencia</h3>
<table border="1" cellpadding="8">
    <tr>
        <th>N°</th>
        <th>Tipo</th>
        <th>Hora</th>
        <th>Dirección</th>
    </tr>
    <tr>
        <td><?php echo $id_emergencia; ?></td>
        <td><?php echo $nombre_tipo; ?></td>
        <td><?php echo $hora; ?></td>
        <td><?php echo $direccion; ?></td>
    </tr>
</table>

<?php if ($nombre != "") { ?>
    <h3>Persona accidentada</h3>
    <table border="1" cellpadding="8">
        <tr>
            <th>Nombre</th>
            <th>Apellido</th>
            <th>DNI</th>
            <th>Teléfono</th>
            <th>Edad</th>
            <th>Sexo</th>
            <th>Observaciones</th>
        </tr>
        <tr>
            <td><?php echo $nombre; ?></td>
            <td><?php echo $apellido; ?></td>
            <td><?php echo $dni; ?></td>
            <td><?php echo $telefono; ?></td>
            <td><?php echo $edad; ?></td>
            <td><?php echo $sexo; ?></td>
            <td><?php echo $obs; ?></td>
        </tr>
    </table>
<?php } ?>

<br>
<a href="emergencias.php">Cargar otra emergencia</a>