# sistema-Bomberos-7moB

SISTEMA DE BOMBEROS VOLUNTARIOS

Funcionamiento:
El sistema tiene 5 pantallas. Esas se pueden llegar a través desde el menú de la izquierda. A continuación explicaré y detallaré c/u.

INICIO: Panel de control con las ultimas emergencias y alertas de materiales en mal/regular estado.

Incidentes: En este se registra una emergencia (tipo, dirección, persona accidentada...). Luego se pueden marcar con tilde los bomberos y vehículos que participaron.

Materiales: Se agregan materiales al inventario y se registran su movimiento (algo similar que lo pedían en pasantías).

Vehículos: se agregan esta vez los vehículos con el listado, junto con las horas de salida y entrada.

Bomberos: se guardan nuevos bomberos y se ve un listado de los registrados.

  ¿QUE REQUISITOS ES NECESARIO TENER PARA QUE ESTE SISTEMA FUNCIONE?

  - XAMPP INSTALADO (apache, mysql y phpmyadmin)
  - Tener un navegador (chrome, brave)


INSTALACION:
1. Instalar XAMPP y abrir "XAMPP CONTROL PANEL".
2. Iniciar "APACHE" y "MYSQL" con el botón start.
3. Copiar la carpeta del proyecto dentro de "c:xampp/htdocs/".
4. Crear la base de datos.
   - Entrar a http://localhost/phpmyadmin. (mas rapido es: entrar a xampp y apretar en admin en "mysql")
   - crear una base de datos nueva llamada "sistema_bomberos".
   - entras en esa base haciendo clic y luego hacer clic en "importar" eligiendo el archivo en "sistema_bomberosTerminada.sql" y apretar en importar.
5. Abrir el sistema en el navegador que tengas con: http://localhost/16nov/index.php
