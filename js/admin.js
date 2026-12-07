(() => {
  'use strict';
  document.addEventListener('submit', event => {
    const form = event.target;
    if (!(form instanceof HTMLFormElement)) return;
    if (form.querySelector('[name="eliminar_usuario"], [name="eliminar_pregunta"]')) {
      if (!window.confirm('¿Deseas continuar? El registro podría quedar desactivado o eliminarse.')) event.preventDefault();
    }
  });
  document.addEventListener('DOMContentLoaded', () => {
    document.querySelectorAll('[data-buscar-tabla]').forEach(input => {
      const table = document.querySelector(input.dataset.buscarTabla);
      if (!table) return;
      input.addEventListener('input', () => {
        const term = input.value.toLocaleLowerCase('es');
        table.querySelectorAll('tbody tr').forEach(row => {
          row.hidden = !row.textContent.toLocaleLowerCase('es').includes(term);
        });
      });
    });
  });
})();
