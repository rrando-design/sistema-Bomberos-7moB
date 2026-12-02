<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bomberos</title>
    <link rel="stylesheet" href="CSS/bomberos.css">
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

        <h1>Bomberos</h1>

        <div class="tarjeta">                
            <h2>Guardar bombero</h2>
            <form id="formBombero">
                <input type="text"   name="nombreBomb"   placeholder="Nombre">
                <input type="text"   name="apellidoBomb" placeholder="Apellido">
                <input type="number" name="dniBomb"      placeholder="DNI">
                <input type="text"   name="telefonoBomb" placeholder="Teléfono">
                <input type="number" name="legajoBomb"   placeholder="Legajo">
                <button type="submit">Guardar bombero</button>
            </form>
        </div>                             

        <div class="tarjeta">                 
            <h2>Bomberos registrados</h2>
            <div id="tabla"></div>
        </div>                               

    </div>                                 

    <script src="bomberos.js"></script>
</body>
</html>