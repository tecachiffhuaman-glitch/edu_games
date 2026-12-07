(() => {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    document.querySelectorAll('form').forEach(form => {
      form.addEventListener('submit', event => {
        if (form.dataset.confirm && !window.confirm(form.dataset.confirm)) event.preventDefault();
      });
    });
    const modalidad = document.querySelector('[name="modalidad"]');
    if (modalidad) modalidad.addEventListener('change', () => {
      modalidad.setAttribute('aria-label', `Modalidad seleccionada: ${modalidad.options[modalidad.selectedIndex].text}`);
    });
  });
})();
