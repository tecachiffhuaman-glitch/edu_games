(() => {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const timer = document.querySelector('[data-temporizador]');
    if (!timer) return;
    let remaining = Number(timer.dataset.segundos || 0);
    if (!Number.isFinite(remaining) || remaining <= 0) return;
    const target = timer.dataset.formulario ? document.getElementById(timer.dataset.formulario) : null;
    const render = () => {
      const minutes = Math.floor(remaining / 60);
      const seconds = remaining % 60;
      timer.textContent = `${String(minutes).padStart(2, '0')}:${String(seconds).padStart(2, '0')}`;
      timer.classList.toggle('temporizador-alerta', remaining <= 60);
    };
    render();
    const interval = window.setInterval(() => {
      remaining = Math.max(0, remaining - 1); render();
      if (remaining === 0) {
        window.clearInterval(interval);
        timer.textContent = 'Tiempo terminado';
        if (target) target.requestSubmit();
        timer.dispatchEvent(new CustomEvent('temporizador:finalizado'));
      }
    }, 1000);
  });
})();
