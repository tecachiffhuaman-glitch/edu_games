/* EDU GAMES | Temporizador de la aventura */
(() => {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const counter = document.getElementById('av-count');
    const bar = document.getElementById('av-bar');
    const timeoutForm = document.getElementById('av-timeout');
    const answerForm = document.getElementById('av-form');
    if (!counter || !bar || !timeoutForm || !answerForm) return;

    let seconds = Math.min(20, Math.max(0, Number(counter.dataset.seconds || 0)));
    let enviando = false;
    const total = 20;
    bar.style.width = `${Math.min(100, Math.max(0, Number(bar.dataset.progress || 0)))}%`;

    const timer = window.setInterval(() => {
      seconds = Math.max(0, seconds - 1);
      counter.textContent = String(seconds);
      bar.style.width = `${(seconds / total) * 100}%`;
      if (seconds <= 0 && !enviando) {
        enviando = true;
        window.clearInterval(timer);
        timeoutForm.requestSubmit();
      }
    }, 1000);

    answerForm.addEventListener('submit', () => {
      if (enviando) return;
      enviando = true;
      window.clearInterval(timer);
    }, { once: true });
  });
})();
