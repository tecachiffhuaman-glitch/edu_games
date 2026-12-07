document.addEventListener('DOMContentLoaded', () => {
  document.querySelectorAll('.alerta').forEach((alerta) => {
    if (!alerta.hasAttribute('role')) alerta.setAttribute('role', 'status');
  });
});
