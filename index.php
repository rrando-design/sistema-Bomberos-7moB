<?php
include 'conexion.php';
?>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Panel de control</title>
  <link rel="stylesheet" href="CSS/style.css">
</head>
<body>
  <div id="menu">
    <h1> BOMBEROS</h1>
    <P>Sistema de emergencias</P>
      <nav>
        <a href="index.php" id="inicio-menu">Inicio</a>
        <div id="textos-azules">
        <a href="emergencias.php">Incidentes</a>
        <a href="materiales.php">Materiales</a>
        <a href="vehiculos.php">Vehículos</a>
        <a href="bomberos.php">Bomberos</a>

        </div>
      </nav>
  </div>


  <div id="principal">
    <header>
      <h1>Bomberos</h1>
      <p>Guardia General Daniel Cerri</p>
      <img src="Imagenes\INICIO.png">
      <p id="fecha"><?php echo date("d/m/Y"); ?></p>
    </header>
    
    <h1>Panel de control</h1>
    <h2>Bienvenido, bombero/a</h2>
    <p>Aqui podras verificar y gestionar las emergencias en el sistema.</p>

    <button id="boton-emergencias"> <a href="emergencias.php">+ Agregar emergencia</a></button>

    <div id="tablas">

      <div id="emergencias-vista">
          <h1>Ultimas emergencias</h1>
          <p>Vista previa de las emergencias</p>      
          <table class="tabla-emergencias">  

            <thead>
              <tr>
                <th>Tipo</th>
                <th>Dirección</th>
              </tr>

            </thead>

            <tbody>
             <?php
                $ultimas = mysqli_query($conn, "SELECT tipo_emergencia.nombre, emergencia.direccion FROM emergencia JOIN tipo_emergencia ON emergencia.id_tipo = tipo_emergencia.id_tipo ORDER BY emergencia.id_emergencia DESC LIMIT 4");
                while ($f = mysqli_fetch_assoc($ultimas)) {
                ?>
                <tr>
                    <td><?php echo $f["nombre"]; ?></td>
                    <td><?php echo $f["direccion"]; ?></td>
                </tr>
              <?php } ?>
            </tbody>     

          </table>
        </div>


      <div id="tabla-materiales">
        <div id="textos4">
          <h1>Alerta de materiales</h1>
          <p>Si los materiales aparecen acá, es necesario revisar o cambiarlos</p>
        </div>

        <table>
          <head>
            <tr>
              <th>Material</th>
              <th>Estado</th>
            </tr>
          </head>

          <tbody>
            <tr class="fila-roja">
              <?php
                $alertas = mysqli_query($conn, "SELECT nombre, estado FROM material WHERE estado = 'malo' OR estado = 'regular'");
                while ($f = mysqli_fetch_assoc($alertas)) {
                ?>
                <tr class="<?php if ($f["estado"] == "malo") { echo "fila-roja"; } else { echo "fila-amarilla"; } ?>">
                    <td><?php echo $f["nombre"]; ?></td>
                    <td><?php echo $f["estado"]; ?></td>
                </tr>
              <?php } ?>
            </tr>
          </tbody>
        </table>
        
      </div>

    </div>




  </div>
   
  <footer>
    <p>	© 2026 Rando Rihana Bomberos voluntarios - Todos los derechos reservados.</p>
    <img src="Imagenes\fondoPantallaA.jpg">
  </footer>

  
</body>
</html>