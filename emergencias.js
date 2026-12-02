const formulario = document.getElementById("formEmergencia");
const tabla = document.getElementById("mostrar-emergencias");

formulario.addEventListener("submit", function (evento) {
     evento.preventDefault();

    fetch("guardar_emergencias.php", {method: "POST", body: new FormData(formulario)}).then(respuesta => respuesta.text()).then(html => {

        alert("Emergencia guardada");
        tabla.innerHTML = html;
        formulario.reset();
    });
});