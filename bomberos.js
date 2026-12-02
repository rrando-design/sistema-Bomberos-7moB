const formulario = document.getElementById("formBombero");
const tabla = document.getElementById("tabla");


function mostrarBomberos() {

    fetch("guardar_bomberos.php").then(respuesta => respuesta.text()).then(html => {
            tabla.innerHTML = html;
    });

}mostrarBomberos();


formulario.addEventListener("submit", function (evento) {

    evento.preventDefault();

    if (formulario.nombreBomb.value == "") {
        alert("Falta el nombre");
        return;
    }

    fetch("guardar_bomberos.php", {
        method: "POST",
        body: new FormData(formulario)
    })
    .then(respuesta => respuesta.text()).then(html => {
        alert("Bombero guardado");
        tabla.innerHTML = html;
        formulario.reset();
    });
});