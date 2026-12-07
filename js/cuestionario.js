document.addEventListener('DOMContentLoaded',()=>{
 const form=document.getElementById('form-cuestionario');
 if(!form)return;
 const area=document.getElementById('id_area'),grado=document.getElementById('id_grado'),modalidad=document.getElementById('modalidad'),dificultad=document.getElementById('dificultad'),buscar=document.getElementById('buscar-pregunta');
 const cards=[...document.querySelectorAll('.pregunta-seleccionable')],counter=document.getElementById('contador-preguntas'),total=document.getElementById('total-preguntas-final'),empty=document.getElementById('sin-preguntas-filtro');
 const updateCount=()=>{const n=form.querySelectorAll('input[name="preguntas_seleccionadas[]"]:checked').length;counter.textContent=n;total.textContent=n;};
 const filter=()=>{let visible=0;const a=area.value,g=grado.value,m=modalidad.value,d=dificultad.value,q=(buscar.value||'').toLocaleLowerCase('es');cards.forEach(card=>{const own=card.dataset.propio==='1',areaOk=!a||card.dataset.area===a,gradeOk=!g||card.dataset.grado==='0'||card.dataset.grado===g,modeOk=m==='MIXTO'||(m==='DOCENTE'&&own)||(m==='SISTEMA'&&!own),difficultyOk=d==='Todas'||card.dataset.dificultad===d,textOk=!q||(card.dataset.texto||'').includes(q);const show=areaOk&&gradeOk&&modeOk&&difficultyOk&&textOk;card.hidden=!show;if(show)visible++;const cb=card.querySelector('input');card.classList.toggle('seleccionada',cb.checked);});empty.hidden=visible>0;updateCount();};
 form.querySelectorAll('input[name="preguntas_seleccionadas[]"]').forEach(cb=>cb.addEventListener('change',()=>{cb.closest('.pregunta-seleccionable').classList.toggle('seleccionada',cb.checked);updateCount();}));
 [area,grado,modalidad,dificultad,buscar].forEach(el=>el.addEventListener(el===buscar?'input':'change',filter));
 document.getElementById('marcar-visibles')?.addEventListener('click',()=>{cards.filter(c=>!c.hidden).forEach(c=>{const cb=c.querySelector('input');cb.checked=true;c.classList.add('seleccionada');});updateCount();});
 document.getElementById('desmarcar-todas')?.addEventListener('click',()=>{cards.forEach(c=>{const cb=c.querySelector('input');cb.checked=false;c.classList.remove('seleccionada');});updateCount();});
 grado.addEventListener('change',()=>{const section=document.getElementById('id_seccion');[...section.options].forEach((o,i)=>{if(i===0)return;o.hidden=!!grado.value&&o.dataset.grado!==grado.value;if(o.selected&&o.hidden)section.value='';});});
 form.addEventListener('submit',e=>{if(form.querySelectorAll('input[name="preguntas_seleccionadas[]"]:checked').length<1){e.preventDefault();alert('Selecciona al menos una pregunta para crear el cuestionario.');}});
 filter();
});
