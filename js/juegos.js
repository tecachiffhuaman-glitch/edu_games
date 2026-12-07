(() => {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    document.querySelectorAll('.juegos-area-tarjeta').forEach((card, index) => {
      card.style.setProperty('--orden-tarjeta', String(index));
      card.classList.add('juego-listo');
    });
  });
})();
