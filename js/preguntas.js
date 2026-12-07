(() => {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('form-pregunta');
    const list = document.getElementById('lista-opciones');
    const add = document.getElementById('agregar-opcion');
    if (!form || !list || !add) return;

    const renumerar = () => {
      [...list.querySelectorAll('.pregunta-opcion-fila')].forEach((row, i) => {
        const label = row.querySelector('.campo label');
        if (label) label.textContent = `Alternativa ${i + 1}`;
        const remove = row.querySelector('.quitar-opcion');
        if (remove) remove.disabled = list.children.length <= 2;
      });
    };

    add.addEventListener('click', () => {
      const index = list.querySelectorAll('.pregunta-opcion-fila').length;
      const row = document.createElement('div');
      row.className = 'pregunta-opcion-fila';
      const radioLabel = document.createElement('label');
      radioLabel.className = 'pregunta-radio';
      const radio = document.createElement('input');
      radio.type = 'radio'; radio.name = 'correcta'; radio.value = String(index);
      const radioText = document.createElement('span'); radioText.textContent = 'Correcta';
      radioLabel.append(radio, radioText);
      const field = document.createElement('div'); field.className = 'campo';
      const label = document.createElement('label'); label.textContent = `Alternativa ${index + 1}`;
      const input = document.createElement('input'); input.type = 'text'; input.name = `opcion[${index}]`;
      input.maxLength = 2000; input.placeholder = `Escribe la alternativa ${index + 1}`;
      field.append(label, input);
      const remove = document.createElement('button'); remove.type = 'button'; remove.className = 'quitar-opcion';
      remove.textContent = '×'; remove.setAttribute('aria-label', 'Quitar alternativa');
      row.append(radioLabel, field, remove); list.append(row); renumerar(); input.focus();
    });

    list.addEventListener('click', event => {
      const button = event.target.closest('.quitar-opcion');
      if (!button || button.disabled) return;
      const row = button.closest('.pregunta-opcion-fila');
      const radio = row.querySelector('input[type=radio]');
      const wasCorrect = radio && radio.checked;
      row.remove();
      // Reindexar nombres y valores para que la respuesta correcta siempre apunte a su alternativa.
      [...list.querySelectorAll('.pregunta-opcion-fila')].forEach((item, i) => {
        item.querySelector('input[type=radio]').value = String(i);
        item.querySelector('input[type=text]').name = `opcion[${i}]`;
      });
      if (wasCorrect) list.querySelector('input[type=radio]')?.click();
      renumerar();
    });

    form.addEventListener('submit', event => {
      const rows = [...list.querySelectorAll('.pregunta-opcion-fila')];
      const nonEmpty = rows.filter(row => row.querySelector('input[type=text]').value.trim() !== '');
      const correct = form.querySelector('input[name="correcta"]:checked');
      if (nonEmpty.length < 2) {
        event.preventDefault(); alert('Escribe al menos dos alternativas.'); return;
      }
      if (!correct || !correct.closest('.pregunta-opcion-fila').querySelector('input[type=text]').value.trim()) {
        event.preventDefault(); alert('Marca como correcta una alternativa que tenga texto.');
      }
    });
  });
})();
