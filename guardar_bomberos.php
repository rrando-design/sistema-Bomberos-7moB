<?php
include "conexion.php";

$nombreB   = $_POST["nombreBomb"] ?? "";
$apellidoB = $_POST["apellidoBomb"] ?? "";
$dniB      = (int) ($_POST["dniBomb"] ?? 0);
$telefonoB = $_POST["telefonoBomb"] ?? "";
$legajoB   = (int) ($_POST["legajoBomb"] ?? 0);


if ($nombreB != "") {
    $consulta= "INSERT INTO bomberos (nombre, apellido, telefono, DNI, legajo) VALUES ('$nombreB', '$apellidoB', '$telefonoB', $dniB, $legajoB)"; 
    mysqli_query($conn, $consulta);

    $id_bombero = mysqli_insert_id($conn);

} echo "";

if (isset($_POST["bomberos"])) {
    foreach ($_POST["bomberos"] as $id_bombero) {
        $id_bombero = (int) $id_bombero;
        mysqli_query($conn, "INSERT INTO participacion_bomberos (id_bombero, id_emergencia, presente, salio_emergencia) VALUES ($id_bombero, $id_emergencia, 1, 1)");
    }
}


$resultado = mysqli_query($conn, "SELECT * FROM bomberos");

?>

<table>
    <tr>
        <th>N°</th>
        <th>Nombre</th>
        <th>Apellido</th>
        <th>DNI</th>
        <th>Teléfono</th>
        <th>Legajo</th>
    </tr>
    <?php while ($fila = mysqli_fetch_assoc($resultado)) { ?>
        <tr>
            <td><?php echo $fila["id_bombero"]; ?></td>
            <td><?php echo $fila["nombre"]; ?></td>
            <td><?php echo $fila["apellido"]; ?></td>
            <td><?php echo $fila["DNI"]; ?></td>
            <td><?php echo $fila["telefono"]; ?></td>
            <td><?php echo $fila["legajo"]; ?></td>
        </tr>
    <?php } ?>
</table>
