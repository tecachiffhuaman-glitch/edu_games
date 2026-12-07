function confirmarEliminacion() {
    return confirm("¿Estás seguro de eliminar este registro?");
}

document.addEventListener("DOMContentLoaded", function () {
    document.querySelectorAll(".alerta").forEach(function (mensaje) {
        setTimeout(function () {
            mensaje.style.display = "none";
        }, 5000);
    });
});
