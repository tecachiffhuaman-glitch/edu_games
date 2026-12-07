/* EDU GAMES | Interacciones visuales seguras */
(() => {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    // Mejora accesibilidad de mensajes sin cambiar su contenido.
    document.querySelectorAll('.alerta').forEach((alerta) => {
      if (!alerta.hasAttribute('role')) alerta.setAttribute('role', 'status');
      if (!alerta.hasAttribute('aria-live')) alerta.setAttribute('aria-live', 'polite');
    });

    // Efecto visual breve en botones. No intercepta formularios ni enlaces.
    document.querySelectorAll('.btn, button:not(.accion), input[type="submit"]').forEach((boton) => {
      boton.addEventListener('pointerdown', () => {
        boton.classList.add('presionado');
        window.setTimeout(() => boton.classList.remove('presionado'), 180);
      }, { passive: true });
    });

    // Evita que tablas anchas rompan el diseño en pantallas pequeñas.
    document.querySelectorAll('table').forEach((tabla) => {
      if (tabla.parentElement && !tabla.parentElement.classList.contains('tabla-contenedor')) {
        const contenedor = document.createElement('div');
        contenedor.className = 'tabla-contenedor';
        tabla.parentNode.insertBefore(contenedor, tabla);
        contenedor.appendChild(tabla);
      }
    });

    // No cambia el texto de los botones a "Procesando" ni bloquea acciones.
    document.querySelectorAll('form').forEach((formulario) => {
      formulario.addEventListener('submit', () => {
        formulario.classList.add('formulario-enviando');
      });
    });
  });
})();
