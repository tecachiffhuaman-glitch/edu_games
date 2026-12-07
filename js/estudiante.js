(() => {
    'use strict';

    document.addEventListener('DOMContentLoaded', () => {
        document.querySelectorAll('form').forEach(form => {
            form.addEventListener('submit', event => {
                if (form.dataset.confirm &&
                    !window.confirm(form.dataset.confirm)) {
                    event.preventDefault();
                }
            });
        });

        const juego = document.getElementById('eg-juego');
        if (!juego) return;

        const idPartida = Number(juego.dataset.idPartida || 0);
        const csrf = juego.dataset.csrf || '';
        const urlCargar = juego.dataset.cargar || '';
        const urlResponder = juego.dataset.responder || '';
        const urlFinalizar = juego.dataset.finalizar || '';

        const contador = document.getElementById('eg-contador');
        const estado = document.getElementById('eg-estado');
        const zonaPregunta = document.getElementById('eg-pregunta');
        const enunciado = document.getElementById('eg-enunciado');
        const formulario = document.getElementById('eg-form-respuesta');
        const opciones = document.getElementById('eg-opciones');
        const resultado = document.getElementById('eg-resultado');

        if (!idPartida || !csrf || !urlCargar || !urlResponder ||
            !urlFinalizar || !contador || !estado || !zonaPregunta ||
            !enunciado || !formulario || !opciones || !resultado) {
            if (estado) estado.textContent = 'No se pudo iniciar el examen.';
            return;
        }

        // Un solo boton para todo el examen.
        formulario.querySelectorAll(
            'button, input[type="submit"], input[type="button"]'
        ).forEach(b => b.remove());

        document.getElementById('eg-continuar')?.remove();

        const boton = document.createElement('button');
        boton.type = 'submit';
        boton.id = 'eg-boton-siguiente';
        boton.textContent = 'Siguiente';
        formulario.appendChild(boton);

        let preguntaActual = null;
        let ocupado = false;
        let cerrado = false;
        let segundos = 0;
        let intervalo = null;

        async function pedirJSON(url, opcionesFetch = {}) {
            const respuesta = await fetch(url, {
                credentials: 'same-origin',
                cache: 'no-store',
                ...opcionesFetch
            });

            const texto = await respuesta.text();
            let datos;

            try {
                datos = JSON.parse(texto);
            } catch {
                throw new Error('El servidor no devolvió una respuesta válida.');
            }

            if (!respuesta.ok || !datos.ok) {
                throw new Error(datos.mensaje || 'No se pudo completar la operación.');
            }

            return datos;
        }

        function detenerReloj() {
            if (intervalo !== null) {
                clearInterval(intervalo);
                intervalo = null;
            }
        }

        function pintarTiempo() {
            const minutos = Math.floor(segundos / 60);
            const resto = segundos % 60;

            contador.textContent =
                '' +
                String(minutos).padStart(2, '0') + ':' +
                String(resto).padStart(2, '0');
        }

        function bloquearFormulario() {
            formulario.querySelectorAll('input, button').forEach(control => {
                control.disabled = true;
            });
        }

        function cerrarPorTiempo() {
            if (cerrado) return;

            cerrado = true;
            ocupado = true;
            detenerReloj();
            segundos = 0;
            pintarTiempo();

            bloquearFormulario();
            formulario.hidden = true;
            zonaPregunta.hidden = true;

            const anterior = document.getElementById('eg-continuar');
            if (anterior) anterior.remove();

            estado.textContent =
                'Tiempo terminado. La prueba se ha cerrado.';
        }

        async function comprobarTiempoServidor() {
            if (cerrado) return;

            try {
                const separador = urlCargar.includes('?') ? '&' : '?';

                const datos = await pedirJSON(
                    urlCargar + separador +
                    'id_partida=' + encodeURIComponent(idPartida)
                );

                if (datos.tiempo_agotado) {
                    cerrarPorTiempo();
                    return;
                }

                if (typeof datos.segundos_restantes === 'number') {
                    segundos = datos.segundos_restantes;
                    pintarTiempo();
                    iniciarReloj();
                }
            } catch (error) {
                estado.textContent = error.message;
            }
        }

        function iniciarReloj() {
            detenerReloj();
            pintarTiempo();

            intervalo = setInterval(async () => {
                if (cerrado) {
                    detenerReloj();
                    return;
                }

                segundos = Math.max(0, segundos - 1);
                pintarTiempo();

                if (segundos <= 0) {
                    detenerReloj();
                    await comprobarTiempoServidor();
                }
            }, 1000);
        }

        function mostrarPregunta(datos) {
            preguntaActual = datos.pregunta;
            enunciado.textContent =
                datos.pregunta.orden + '. ' + datos.pregunta.enunciado;

            opciones.replaceChildren();

            datos.opciones.forEach((opcion, indice) => {
                const etiqueta = document.createElement('label');
                etiqueta.className = 'opcion';

                const radio = document.createElement('input');
                radio.type = 'radio';
                radio.name = 'id_opcion';
                radio.value = String(opcion.id_opcion);
                radio.required = true;

                const texto = document.createElement('span');
                texto.textContent =
                    String.fromCharCode(65 + indice) + '. ' +
                    opcion.texto_opcion;

                radio.addEventListener('change', () => {
                    opciones.querySelectorAll('.opcion').forEach(item => {
                        item.classList.remove('seleccionada');
                    });
                    etiqueta.classList.add('seleccionada');
                });

                etiqueta.append(radio, texto);
                opciones.appendChild(etiqueta);
            });

            boton.textContent = 'Siguiente';
            boton.disabled = false;
            formulario.hidden = false;
            zonaPregunta.hidden = false;
            resultado.hidden = true;
            estado.textContent = '';
        }

        async function finalizar() {
            if (cerrado) return;

            ocupado = true;
            detenerReloj();
            formulario.hidden = true;
            zonaPregunta.hidden = true;
            estado.textContent = 'Examen completado.';

            try {
                const datos = await pedirJSON(urlFinalizar, {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8'
                    },
                    body: new URLSearchParams({
                        id_partida: String(idPartida),
                        csrf: csrf
                    }).toString()
                });

                resultado.replaceChildren();

                const titulo = document.createElement('h3');
                titulo.textContent = '¡Examen finalizado!';

                const nota = document.createElement('p');
                nota.textContent = 'Nota: ' + datos.puntaje + ' / 20';

                const aciertos = document.createElement('p');
                aciertos.textContent = 'Aciertos: ' + datos.aciertos;

                const errores = document.createElement('p');
                errores.textContent = 'Errores: ' + datos.errores;

                const total = document.createElement('p');
                total.textContent = 'Total de preguntas: ' + datos.total;

                resultado.append(titulo, nota, aciertos, errores, total);
                resultado.hidden = false;

                contador.textContent = 'Examen finalizado';
                estado.textContent = datos.mensaje || 'Resultado guardado.';
                cerrado = true;

            } catch (error) {
                estado.textContent = error.message;
                ocupado = false;
            }
        }

        async function cargarPregunta() {
            if (ocupado || cerrado) return;

            ocupado = true;
            boton.disabled = true;

            try {
                const separador = urlCargar.includes('?') ? '&' : '?';

                const datos = await pedirJSON(
                    urlCargar + separador +
                    'id_partida=' + encodeURIComponent(idPartida)
                );

                if (datos.tiempo_agotado) {
                    cerrarPorTiempo();
                    return;
                }

                if (datos.finalizada) {
                    await finalizar();
                    return;
                }

                if (!datos.pregunta || !Array.isArray(datos.opciones)) {
                    throw new Error('No se recibió una pregunta válida.');
                }

                segundos = Number(datos.segundos_restantes || 0);

                if (segundos <= 0) {
                    cerrarPorTiempo();
                    return;
                }

                mostrarPregunta(datos);
                iniciarReloj();

            } catch (error) {
                estado.textContent = error.message;
                boton.disabled = false;
            } finally {
                if (!cerrado) ocupado = false;
            }
        }

        formulario.addEventListener('submit', async event => {
            event.preventDefault();

            if (ocupado || cerrado || !preguntaActual) return;

            const seleccionada = opciones.querySelector(
                'input[name="id_opcion"]:checked'
            );

            if (!seleccionada) {
                estado.textContent = 'Selecciona una alternativa.';
                return;
            }

            ocupado = true;
            boton.disabled = true;

            try {
                const datos = await pedirJSON(urlResponder, {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8'
                    },
                    body: new URLSearchParams({
                        id_partida_pregunta:
                            String(preguntaActual.id_partida_pregunta),
                        id_opcion: seleccionada.value,
                        csrf: csrf
                    }).toString()
                });

                preguntaActual = null;

                // Una sola pulsación guarda y avanza.
                estado.textContent = datos.correcta
                    ? '¡Respuesta correcta!'
                    : 'Respuesta incorrecta.';

                ocupado = false;
                await cargarPregunta();

            } catch (error) {
                estado.textContent = error.message;
                boton.disabled = false;
                ocupado = false;
            }
        });

        cargarPregunta();
    });
})();