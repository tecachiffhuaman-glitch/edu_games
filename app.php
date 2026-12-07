<?php
require_once __DIR__ . '/includes/funciones.php';
csrf_validar();

function eg_h($v){ return limpiar($v ?? ''); }
function eg_go($url){ ir($url); }
function eg_count($sql,$p=[]){ global $conexion; $s=$conexion->prepare($sql);$s->execute($p);return (int)$s->fetchColumn(); }
function eg_options($sql,$params=[]){global $conexion;$s=$conexion->prepare($sql);$s->execute($params);return $s->fetchAll();}
function eg_post($k,$d=''){return trim((string)($_POST[$k]??$d));}
function eg_require_admin(){if(($_SESSION['rol']??'')!=='administrador')throw new Exception('No tienes permiso para realizar esta acción.');}
function eg_require_teacher(){if(($_SESSION['rol']??'')!=='docente')throw new Exception('Esta opción es solo para docentes.');}
function eg_menu($rol,$pagina){
 $menus=[
 'administrador'=>[['dashboard','⌂','Panel principal'],['usuarios','♙','Usuarios'],['grados','▦','Grados'],['secciones','▤','Secciones'],['areas','◈','Áreas'],['juegos','♧','Juegos'],['preguntas','✎','Preguntas'],['banco_preguntas','▣','Banco de preguntas'],['resultados','▤','Resultados'],['reportes','▥','Reportes']],
 'docente'=>[['dashboard','⌂','Panel principal'],['estudiantes','♙','Mis estudiantes'],['ranking','R','Ranking'],['perfil','P','Mi perfil'],['mis_preguntas','✎','Mis preguntas'],['crear_pregunta','＋','Crear pregunta'],['mis_cuestionarios','▣','Mis cuestionarios'],['crear_cuestionario','＋','Crear cuestionario'],['resultados','▤','Resultados']],
 'estudiante'=>[['dashboard','⌂','Panel principal'],['ranking','R','Ranking'],['perfil','P','Mi perfil'],['cuestionarios','▣','Cuestionarios'],['aventura','⚔','Aventura de conocimientos'],['mis_resultados','▤','Mis resultados'],['logros','★','Mis logros']]];
 echo '<aside class="sidebar"><a class="marca" href="/edu_games/index.php"><span class="marca-icono">✦</span><span><b>EDU GAMES</b><small>APRENDE JUGANDO</small></span></a><div class="menu-titulo">MENÚ PRINCIPAL</div><nav class="menu">';
 foreach($menus[$rol] as $m){$carpeta = ($rol === 'administrador') ? 'admin' : $rol;
$u='/edu_games/'.$carpeta.'/'.$m[0].'.php';echo '<a class="'.($pagina===$m[0]?'activo':'').'" href="'.$u.'"><span class="ico">'.$m[1].'</span><span>'.$m[2].'</span></a>';}
 echo '</nav><div class="sidebar-pie"><div class="avatar-mini">'.eg_h(substr(nombreCompleto(),0,1)).'</div><div><b>'.eg_h(nombreCompleto()).'</b><small>'.ucfirst($rol).'</small></div></div><a class="salir" href="/edu_games/cerrar_sesion.php">↪ Cerrar sesión</a></aside>';
}
function eg_begin($titulo,$rol,$pagina){echo '<!doctype html><html lang="es"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>'.eg_h($titulo).' | EDU GAMES</title><link rel="stylesheet" href="/edu_games/css/estilos.css?v=20261204"><script defer src="/edu_games/js/principal.js?v=20261204"></script><script defer src="/edu_games/js/interfaz.js?v=20261204"></script><script defer src="/edu_games/js/cuestionario.js?v=20261204"></script><link rel="stylesheet" href="/edu_games/css/tema-futurista.css?v=20261207-estrellas"></head><body><div class="layout">';eg_menu($rol,$pagina);echo '<main class="main"><div class="contenido"><header class="topbar"><div><div class="eyebrow">PLATAFORMA EDUCATIVA</div><h1>'.eg_h($titulo).'</h1><p>Un espacio para aprender, crear y divertirse</p></div><div class="usuario-chip"><span>●</span> '.eg_h(nombreCompleto()).'</div></header>';mostrarMensaje();}
function eg_end(){echo '</div></main></div></body></html>';}
function eg_field($name,$label,$type='text',$value='',$required=true,$attrs=''){echo '<div class="campo"><label>'.eg_h($label).'</label><input type="'.eg_h($type).'" name="'.eg_h($name).'" value="'.eg_h($value).'" '.($required?'required':'').' '.$attrs.'></div>';}
function eg_select($name,$label,$rows,$valueKey,$labelFn,$selected=null,$required=true){echo '<div class="campo"><label>'.eg_h($label).'</label><select name="'.eg_h($name).'" '.($required?'required':'').'><option value="">Seleccionar</option>';foreach($rows as $r){$v=$r[$valueKey];echo '<option value="'.(int)$v.'" '.((string)$selected===(string)$v?'selected':'').'>'.eg_h($labelFn($r)).'</option>';}echo '</select></div>';}
function eg_table($headers,$rows){echo '<div class="tabla-contenedor"><table><thead><tr>';foreach($headers as $h)echo '<th>'.eg_h($h).'</th>';echo '</tr></thead><tbody>';if(!$rows)echo '<tr><td colspan="'.count($headers).'" class="vacio">Todavía no hay registros.</td></tr>';else foreach($rows as $r){echo '<tr>';foreach($r as $c)echo '<td>'.$c.'</td>';echo '</tr>';}echo '</tbody></table></div>';}

$rol=$_SESSION['rol']??'';$pagina=$pagina??'dashboard';
$permitidas=['administrador'=>['dashboard','usuarios','grados','secciones','areas','juegos','preguntas','banco_preguntas','resultados','reportes'],'docente'=>['dashboard','estudiantes','ranking','perfil','mis_preguntas','crear_pregunta','mis_cuestionarios','crear_cuestionario','resultados'],'estudiante'=>['dashboard','ranking','perfil','cuestionarios','jugar','aventura','mis_resultados','logros']];
verificarSesion();if(!isset($permitidas[$rol])||!in_array($pagina,$permitidas[$rol],true))eg_go('/edu_games/index.php');

if($_SERVER['REQUEST_METHOD']==='POST'){
 try{
  // Usuarios: alta, edición y estado.
  if(isset($_POST['guardar_usuario'])){eg_require_admin();$id=(int)($_POST['id_usuario']??0);$dni=eg_post('dni');if($dni!==''&&!preg_match('/^\d{8}$/',$dni))throw new Exception('El DNI debe tener 8 dígitos.');$correo=eg_post('correo')?:null;$grado=eg_post('id_grado')!==''?(int)eg_post('id_grado'):null;$sec=eg_post('id_seccion')!==''?(int)eg_post('id_seccion'):null;$data=[eg_post('nombres'),eg_post('apellidos'),$dni?:null,eg_post('usuario'),$correo,eg_post('rol'),$grado,$sec,eg_post('estado','Activo')];if(!$data[0]||!$data[1]||!$data[3])throw new Exception('Completa nombres, apellidos y usuario.');if($id){$sql='UPDATE usuarios SET nombres=?,apellidos=?,dni=?,usuario=?,correo=?,rol=?,id_grado=?,id_seccion=?,estado=? WHERE id_usuario=? AND rol<>\'administrador\'';$data[]=$id;$s=$conexion->prepare($sql);$s->execute($data);}else{$pass=eg_post('password');if(strlen($pass)<6)throw new Exception('La contraseña debe tener al menos 6 caracteres.');$s=$conexion->prepare('INSERT INTO usuarios(nombres,apellidos,dni,usuario,correo,password,rol,id_grado,id_seccion,estado) VALUES(?,?,?,?,?,?,?,?,?,?)');$s->execute([$data[0],$data[1],$data[2],$data[3],$data[4],password_hash($pass,PASSWORD_DEFAULT),$data[5],$data[6],$data[7],$data[8]]);}mensaje('ok','Usuario guardado correctamente.');eg_go('/edu_games/admin/usuarios.php');}
  if(isset($_POST['cambiar_estado'])){eg_require_admin();$s=$conexion->prepare("UPDATE usuarios SET estado=? WHERE id_usuario=? AND rol IN ('docente','estudiante')");$s->execute([eg_post('estado'),(int)$_POST['id_usuario']]);mensaje('ok','Estado actualizado.');eg_go('/edu_games/admin/usuarios.php');}
  if(isset($_POST['eliminar_usuario'])){eg_require_admin();$s=$conexion->prepare("DELETE FROM usuarios WHERE id_usuario=? AND rol IN ('docente','estudiante')");$s->execute([(int)$_POST['id_usuario']]);mensaje('ok','Usuario eliminado si no tenía registros relacionados.');eg_go('/edu_games/admin/usuarios.php');}
  // Registro individual e importacion de estudiantes por docente.
  if(isset($_POST['guardar_estudiante_docente']) || isset($_POST['importar_estudiantes_docente'])){
      eg_require_teacher();

      $seccion=(int)eg_post('id_seccion');

      $q=$conexion->prepare("
          SELECT id_seccion,id_grado
          FROM secciones
          WHERE id_seccion=?
      ");
      $q->execute([$seccion]);
      $asignacion=$q->fetch();

      if(!$asignacion) throw new Exception('Selecciona un grado y sección válidos.');

      $grado=(int)$asignacion['id_grado'];

      if(isset($_POST['guardar_estudiante_docente'])){
          $nombres=eg_post('nombres');
          $apellidos=eg_post('apellidos');
          $dni=eg_post('dni');
          $sexo=eg_post('sexo');
          $fecha=eg_post('fecha_nacimiento');

          if($nombres==='') throw new Exception('Ingresa los nombres.');
          if(!preg_match('/^\d{8}$/',$dni)) throw new Exception('El DNI debe tener exactamente 8 dígitos.');
          if(!in_array($sexo,['Masculino','Femenino'],true)) throw new Exception('Selecciona un sexo válido.');

          $fechaObj=DateTime::createFromFormat('!Y-m-d',$fecha);
          if(!$fechaObj || $fechaObj->format('Y-m-d')!==$fecha || $fecha>date('Y-m-d')){
              throw new Exception('La fecha de nacimiento no es válida.');
          }

          $q=$conexion->prepare("SELECT COUNT(*) FROM usuarios WHERE dni=? OR usuario=?");
          $q->execute([$dni,$dni]);
          if((int)$q->fetchColumn()>0) throw new Exception('El DNI ya está registrado.');

          $q=$conexion->prepare("
              INSERT INTO usuarios
              (nombres,apellidos,dni,usuario,password,rol,id_grado,id_seccion,estado,
               sexo,fecha_nacimiento,nombre_padre,telefono_padre,nombre_madre,telefono_madre)
              VALUES(?,?,?,?,?,'estudiante',?,?,'Activo',?,?,?,?,?)
          ");

          $q->execute([
              $nombres,$apellidos,$dni,$dni,
              password_hash($dni,PASSWORD_DEFAULT),
              $grado,$seccion,$sexo,$fecha,
              eg_post('nombre_padre')?:null,
              eg_post('telefono_padre')?:null,
              eg_post('nombre_madre')?:null,
              eg_post('telefono_madre')?:null
          ]);

          mensaje('ok','Estudiante registrado. Su usuario y contraseña inicial son su DNI.');
          eg_go('/edu_games/docente/estudiantes.php');
      }

      if(isset($_POST['importar_estudiantes_docente'])){
          if(!isset($_FILES['archivo_csv']) || $_FILES['archivo_csv']['error']!==UPLOAD_ERR_OK){
              throw new Exception('Selecciona un archivo CSV válido.');
          }

          if(strtolower(pathinfo($_FILES['archivo_csv']['name'],PATHINFO_EXTENSION))!=='csv'){
              throw new Exception('El archivo debe ser CSV.');
          }

          $archivo=fopen($_FILES['archivo_csv']['tmp_name'],'r');
          if(!$archivo) throw new Exception('No se pudo abrir el archivo.');

          $primera=fgets($archivo);
          if($primera===false) throw new Exception('El archivo está vacío.');

          $separador=(substr_count($primera,';')>substr_count($primera,','))?';':',';
          rewind($archivo);

          $cabecera=fgetcsv($archivo,0,$separador);
          $cabecera=array_map(function($v){
              return strtolower(trim(preg_replace('/^\xEF\xBB\xBF/','',(string)$v)));
          },$cabecera?:[]);

          foreach(['nombres','dni','sexo','fecha_nacimiento'] as $campo){
              if(!in_array($campo,$cabecera,true)){
                  fclose($archivo);
                  throw new Exception("Falta la columna obligatoria: $campo");
              }
          }

          $idx=array_flip($cabecera);
          $fila=1;
          $insertados=0;
          $rechazados=[];
          $vistos=[];

          $duplicado=$conexion->prepare("SELECT COUNT(*) FROM usuarios WHERE dni=? OR usuario=?");

          $insertar=$conexion->prepare("
              INSERT INTO usuarios
              (nombres,apellidos,dni,usuario,password,rol,id_grado,id_seccion,estado,
               sexo,fecha_nacimiento,nombre_padre,telefono_padre,nombre_madre,telefono_madre)
              VALUES(?,?,?,?,?,'estudiante',?,?,'Activo',?,?,?,?,?)
          ");

          $conexion->beginTransaction();

          while(($datos=fgetcsv($archivo,0,$separador))!==false){
              $fila++;

              if(count($datos)===1 && trim($datos[0])==='') continue;

              $valor=function($campo) use($idx,$datos){
                  return isset($idx[$campo])?trim((string)($datos[$idx[$campo]]??'')):'';
              };

              $nombres=$valor('nombres');
              $apellidos=$valor('apellidos');
              $dni=$valor('dni');
              $sexo=ucfirst(strtolower($valor('sexo')));
              $fecha=$valor('fecha_nacimiento');
              $motivo='';

              if($nombres==='') $motivo='Faltan los nombres.';
              elseif(!preg_match('/^\d{8}$/',$dni)) $motivo='DNI inválido.';
              elseif(!in_array($sexo,['Masculino','Femenino'],true)) $motivo='Sexo inválido.';
              else {
                  $fechaObj=DateTime::createFromFormat('!Y-m-d',$fecha);
                  if(!$fechaObj || $fechaObj->format('Y-m-d')!==$fecha || $fecha>date('Y-m-d')){
                      $motivo='Fecha de nacimiento inválida. Usa AAAA-MM-DD.';
                  }
              }

              if($motivo==='' && isset($vistos[$dni])) $motivo='DNI repetido en el archivo.';

              if($motivo===''){
                  $duplicado->execute([$dni,$dni]);
                  if((int)$duplicado->fetchColumn()>0) $motivo='DNI ya registrado en el sistema.';
              }

              if($motivo!==''){
                  $rechazados[]=['fila'=>$fila,'nombre'=>$nombres,'dni'=>$dni,'motivo'=>$motivo];
                  continue;
              }

              $vistos[$dni]=true;

              $insertar->execute([
                  $nombres,$apellidos,$dni,$dni,password_hash($dni,PASSWORD_DEFAULT),
                  $grado,$seccion,$sexo,$fecha,
                  $valor('nombre_padre')?:null,
                  $valor('telefono_padre')?:null,
                  $valor('nombre_madre')?:null,
                  $valor('telefono_madre')?:null
              ]);

              $insertados++;
          }

          fclose($archivo);
          $conexion->commit();

          $_SESSION['resultado_importacion']=['insertados'=>$insertados,'rechazados'=>$rechazados];
          eg_go('/edu_games/docente/estudiantes.php');
      }
  }
  // Catálogos.
  if(isset($_POST['guardar_area'])){eg_require_admin();$s=$conexion->prepare('INSERT INTO areas(nombre,descripcion) VALUES(?,?)');$s->execute([eg_post('nombre'),eg_post('descripcion')]);mensaje('ok','Área registrada.');eg_go('/edu_games/admin/areas.php');}
  if(isset($_POST['guardar_grado'])){eg_require_admin();$s=$conexion->prepare('INSERT INTO grados(nivel,numero,nombre) VALUES(?,?,?)');$s->execute([eg_post('nivel'),(int)eg_post('numero'),eg_post('nombre')]);mensaje('ok','Grado registrado.');eg_go('/edu_games/admin/grados.php');}
  if(isset($_POST['guardar_seccion'])){eg_require_admin();$s=$conexion->prepare('INSERT INTO secciones(id_grado,nombre) VALUES(?,?)');$s->execute([(int)eg_post('id_grado'),strtoupper(eg_post('nombre'))]);mensaje('ok','Seccion registrada.');eg_go('/edu_games/admin/secciones.php');}
  if(isset($_POST['guardar_juego'])){eg_require_admin();$s=$conexion->prepare('INSERT INTO juegos(id_area,nombre,descripcion,instrucciones) VALUES(?,?,?,?)');$s->execute([(int)eg_post('id_area'),eg_post('nombre'),eg_post('descripcion'),eg_post('instrucciones')]);mensaje('ok','Juego registrado.');eg_go('/edu_games/admin/juegos.php');}
  if(isset($_POST['estado_catalogo'])){eg_require_admin();$map=['areas'=>['id_area','areas'],'juegos'=>['id_juego','juegos'],'preguntas'=>['id_pregunta','preguntas']];$t=eg_post('tabla');if(!isset($map[$t]))throw new Exception('Catálogo no permitido.');$s=$conexion->prepare("UPDATE `$t` SET estado=? WHERE `{$map[$t][0]}`=?");$s->execute([eg_post('estado'),(int)$_POST['id']]);mensaje('ok','Estado actualizado.');eg_go('/edu_games/admin/'.$map[$t][1].'.php');}
  // Preguntas de docente y del sistema (administrador).
  if(isset($_POST['guardar_pregunta'])){$esAdmin=$rol==='administrador';if(!$esAdmin)eg_require_teacher();$id=(int)($_POST['id_pregunta']??0);$origen=$esAdmin?'SISTEMA':'DOCENTE';$doc=$esAdmin?null:(int)$_SESSION['id_usuario'];$grado=eg_post('id_grado')!==''?(int)eg_post('id_grado'):null;$area=(int)eg_post('id_area');$enun=eg_post('enunciado');$ops=$_POST['opcion']??[];$correcta=(int)($_POST['correcta']??-1);$limpios=array_values(array_filter(array_map('trim',$ops),fn($x)=>$x!==''));if(!$enun||count($limpios)<2||!isset($limpios[$correcta]))throw new Exception('Escribe la pregunta, al menos dos opciones y marca la respuesta correcta.');$conexion->beginTransaction();if($id){$s=$conexion->prepare('UPDATE preguntas SET id_area=?,id_grado=?,enunciado=?,explicacion=?,dificultad=? WHERE id_pregunta=? AND '.($esAdmin?'origen=\'SISTEMA\'':'id_docente=?'));$args=[$area,$grado,$enun,eg_post('explicacion'),eg_post('dificultad'),$id];if(!$esAdmin)$args[]=$doc;$s->execute($args);$conexion->prepare('DELETE FROM opciones WHERE id_pregunta=?')->execute([$id]);}else{$s=$conexion->prepare('INSERT INTO preguntas(id_area,id_grado,id_docente,origen,enunciado,explicacion,dificultad,estado) VALUES(?,?,?,?,?,?,?,\'Activo\')');$s->execute([$area,$grado,$doc,$origen,$enun,eg_post('explicacion'),eg_post('dificultad')]);$id=(int)$conexion->lastInsertId();}$s=$conexion->prepare('INSERT INTO opciones(id_pregunta,texto_opcion,es_correcta) VALUES(?,?,?)');foreach($limpios as $i=>$op)$s->execute([$id,$op,$i===$correcta?1:0]);$conexion->commit();mensaje('ok','Pregunta guardada correctamente.');eg_go($esAdmin?'/edu_games/admin/preguntas.php':'/edu_games/docente/mis_preguntas.php');}
  if(isset($_POST['eliminar_pregunta'])){if($rol==='administrador')eg_require_admin();else eg_require_teacher();$id=(int)$_POST['id_pregunta'];$sql='UPDATE preguntas SET estado=\'Inactivo\' WHERE id_pregunta=?'.($rol==='docente'?' AND id_docente=?':'');$s=$conexion->prepare($sql);$s->execute($rol==='docente'?[$id,(int)$_SESSION['id_usuario']]:[$id]);mensaje('ok','Pregunta desactivada.');eg_go($rol==='administrador'?'/edu_games/admin/preguntas.php':'/edu_games/docente/mis_preguntas.php');}
  // Cuestionarios.
  if(isset($_POST['guardar_cuestionario'])){
   eg_require_teacher();
   $docente=(int)$_SESSION['id_usuario'];
   $area=(int)eg_post('id_area');
   $grado=(int)eg_post('id_grado');
   $seccion=eg_post('id_seccion')!==''?(int)eg_post('id_seccion'):null;
   $titulo=eg_post('titulo');
   $modalidad=eg_post('modalidad','MIXTO');
   $dificultad=eg_post('dificultad','Todas');
   $tiempo=max(1,min(180,(int)eg_post('tiempo_minutos','15')));
   $ids=array_values(array_unique(array_filter(array_map('intval',$_POST['preguntas_seleccionadas']??[]),fn($v)=>$v>0)));
   if(!$titulo||$area<1||$grado<1)throw new Exception('Completa el título, el área y el grado.');
   if(!in_array($modalidad,['DOCENTE','SISTEMA','MIXTO'],true))throw new Exception('La modalidad seleccionada no es válida.');
   if(!in_array($dificultad,['Todas','Facil','Intermedio','Dificil'],true))throw new Exception('La dificultad seleccionada no es válida.');
   if(count($ids)<1)throw new Exception('Selecciona al menos una pregunta para el cuestionario.');
   if(count($ids)>100)throw new Exception('Puedes seleccionar como máximo 100 preguntas.');
   if($seccion){$q=$conexion->prepare('SELECT COUNT(*) FROM secciones WHERE id_seccion=? AND id_grado=?');$q->execute([$seccion,$grado]);if(!(int)$q->fetchColumn())throw new Exception('La sección no corresponde al grado elegido.');}
   $marks=implode(',',array_fill(0,count($ids),'?'));
   $sql="SELECT id_pregunta FROM preguntas WHERE id_pregunta IN ($marks) AND estado='Activo' AND id_area=? AND (id_grado=? OR id_grado IS NULL) AND (SELECT COUNT(*) FROM opciones o WHERE o.id_pregunta=preguntas.id_pregunta)>=2";
   $args=$ids;array_push($args,$area,$grado);
   if($dificultad!=='Todas'){$sql.=' AND dificultad=?';$args[]=$dificultad;}
   if($modalidad==='DOCENTE'){$sql.=" AND origen='DOCENTE' AND id_docente=?";$args[]=$docente;}
   elseif($modalidad==='SISTEMA'){$sql.=" AND origen='SISTEMA'";}
   else{$sql.=" AND (origen='SISTEMA' OR (origen='DOCENTE' AND id_docente=?))";$args[]=$docente;}
   $q=$conexion->prepare($sql);$q->execute($args);$validos=array_map('intval',$q->fetchAll(PDO::FETCH_COLUMN));
   if(count($validos)!==count($ids))throw new Exception('Una o más preguntas ya no están disponibles o no coinciden con los filtros elegidos. Actualiza la lista y vuelve a seleccionar.');
   $conexion->beginTransaction();
   $q=$conexion->prepare('INSERT INTO cuestionarios(id_docente,id_area,id_grado,id_seccion,titulo,modalidad,cantidad_preguntas,dificultad,tiempo_minutos,estado) VALUES(?,?,?,?,?,?,?,?,?,\'Activo\')');
   $q->execute([$docente,$area,$grado,$seccion,$titulo,$modalidad,count($ids),$dificultad,$tiempo]);
   $idCuestionario=(int)$conexion->lastInsertId();
   $ins=$conexion->prepare('INSERT INTO cuestionario_preguntas(id_cuestionario,id_pregunta) VALUES(?,?)');
   foreach($validos as $idPregunta)$ins->execute([$idCuestionario,$idPregunta]);
   $conexion->commit();
   mensaje('ok','Cuestionario creado con '.count($validos).' preguntas seleccionadas.');
   eg_go('/edu_games/docente/mis_cuestionarios.php');
  }
  if(isset($_POST['estado_cuestionario'])){eg_require_teacher();$s=$conexion->prepare('UPDATE cuestionarios SET estado=? WHERE id_cuestionario=? AND id_docente=?');$s->execute([eg_post('estado'),(int)$_POST['id_cuestionario'],(int)$_SESSION['id_usuario']]);mensaje('ok','Estado del cuestionario actualizado.');eg_go('/edu_games/docente/mis_cuestionarios.php');}
  // Partida y respuestas.
  if(isset($_POST['iniciar_partida'])){if($rol!=='estudiante')throw new Exception('Solo los estudiantes pueden iniciar partidas.');$id=(int)$_POST['id_cuestionario'];$s=$conexion->prepare("SELECT c.* FROM cuestionarios c JOIN usuarios u ON u.id_usuario=? WHERE c.id_cuestionario=? AND c.estado='Activo' AND u.estado='Activo' AND (u.id_grado IS NULL OR u.id_grado=c.id_grado) AND (c.id_seccion IS NULL OR u.id_seccion=c.id_seccion)");$s->execute([(int)$_SESSION['id_usuario'],$id]);$c=$s->fetch();if(!$c)throw new Exception('Este cuestionario no está disponible para tu grado o sección.');$q=$conexion->prepare('SELECT COUNT(*) FROM cuestionario_preguntas WHERE id_cuestionario=?');$q->execute([$id]);$tieneSeleccion=(int)$q->fetchColumn()>0;if($tieneSeleccion){$s=$conexion->prepare("SELECT p.id_pregunta FROM cuestionario_preguntas cp INNER JOIN preguntas p ON p.id_pregunta=cp.id_pregunta WHERE cp.id_cuestionario=? AND p.estado='Activo' ORDER BY RAND()");$s->execute([$id]);$ids=$s->fetchAll(PDO::FETCH_COLUMN);}else{$sql="SELECT p.id_pregunta FROM preguntas p WHERE p.estado='Activo' AND p.id_area=? AND (p.id_grado=? OR p.id_grado IS NULL)";$params=[(int)$c['id_area'],(int)$c['id_grado']];if($c['dificultad']!=='Todas'){$sql.=' AND p.dificultad=?';$params[]=$c['dificultad'];}if($c['modalidad']==='DOCENTE'){$sql.=" AND p.origen='DOCENTE' AND p.id_docente=?";$params[]=(int)$c['id_docente'];}elseif($c['modalidad']==='SISTEMA'){$sql.=" AND p.origen='SISTEMA'";}else{$sql.=" AND (p.origen='SISTEMA' OR (p.origen='DOCENTE' AND p.id_docente=?))";$params[]=(int)$c['id_docente'];}$sql.=' ORDER BY RAND() LIMIT '.(int)$c['cantidad_preguntas'];$s=$conexion->prepare($sql);$s->execute($params);$ids=$s->fetchAll(PDO::FETCH_COLUMN);}if(!$ids)throw new Exception('Aún no hay preguntas disponibles para este cuestionario.');$conexion->beginTransaction();$s=$conexion->prepare("INSERT INTO partidas(id_cuestionario,id_estudiante,total_preguntas) VALUES(?,?,?)");$s->execute([$id,(int)$_SESSION['id_usuario'],count($ids)]);$partida=(int)$conexion->lastInsertId();$ins=$conexion->prepare('INSERT INTO partida_preguntas(id_partida,id_pregunta,orden) VALUES(?,?,?)');foreach($ids as $i=>$pid)$ins->execute([$partida,(int)$pid,$i+1]);$conexion->commit();eg_go('/edu_games/estudiante/jugar.php?id='.$partida);}
  if(isset($_POST['responder'])){$idp=(int)$_POST['id_partida'];$pp=(int)$_POST['id_partida_pregunta'];$op=(int)eg_post('id_opcion');$s=$conexion->prepare("SELECT o.es_correcta FROM partida_preguntas pp JOIN partidas pa ON pa.id_partida=pp.id_partida JOIN opciones o ON o.id_opcion=? AND o.id_pregunta=pp.id_pregunta WHERE pp.id_partida_pregunta=? AND pp.id_partida=? AND pa.id_estudiante=? AND pa.estado='En curso' AND NOT EXISTS(SELECT 1 FROM respuestas_estudiantes re WHERE re.id_partida_pregunta=pp.id_partida_pregunta)");$s->execute([$op,$pp,$idp,(int)$_SESSION['id_usuario']]);$ok=$s->fetchColumn();if($ok===false)throw new Exception('La respuesta no es válida o ya fue enviada.');$s=$conexion->prepare('INSERT INTO respuestas_estudiantes(id_partida_pregunta,id_opcion,es_correcta) VALUES(?,?,?)');$s->execute([$pp,$op,(int)$ok]);eg_go('/edu_games/estudiante/jugar.php?id='.$idp);}
 }catch(Throwable $e){if($conexion->inTransaction())$conexion->rollBack();mensaje('error',$e->getMessage());$fallback='/edu_games/'.($rol==='administrador'?'admin':$rol).'/'.($pagina==='dashboard'?'dashboard':$pagina).'.php';eg_go($_SERVER['HTTP_REFERER']??$fallback);}
}

$titulos=['dashboard'=>'Panel principal','estudiantes'=>'Mis estudiantes','ranking'=>'Ranking de estudiantes','perfil'=>'Mi perfil','usuarios'=>'Administración de usuarios','grados'=>'Grados','secciones'=>'Secciones','areas'=>'Áreas','juegos'=>'Juegos','preguntas'=>'Preguntas del sistema','banco_preguntas'=>'Banco de preguntas','reportes'=>'Reportes','resultados'=>'Resultados','mis_preguntas'=>'Mis preguntas','crear_pregunta'=>'Crear pregunta','mis_cuestionarios'=>'Mis cuestionarios','crear_cuestionario'=>'Crear cuestionario','cuestionarios'=>'Cuestionarios disponibles','jugar'=>'Partida en curso','aventura'=>'Aventura de conocimientos','mis_resultados'=>'Mis resultados','logros'=>'Mis logros'];eg_begin($titulos[$pagina]??'EDU GAMES',$rol,$pagina);

if($pagina==='dashboard'){
 if($rol==='administrador')$stats=[['Usuarios',eg_count('SELECT COUNT(*) FROM usuarios')],['Docentes',eg_count("SELECT COUNT(*) FROM usuarios WHERE rol='docente'")],['Estudiantes',eg_count("SELECT COUNT(*) FROM usuarios WHERE rol='estudiante'")],['Pendientes',eg_count("SELECT COUNT(*) FROM usuarios WHERE rol='docente' AND estado='Inactivo'")],['Preguntas',eg_count('SELECT COUNT(*) FROM preguntas')],['Juegos',eg_count('SELECT COUNT(*) FROM juegos')]];
 elseif($rol==='docente')$stats=[['Mis preguntas',eg_count('SELECT COUNT(*) FROM preguntas WHERE id_docente=?',[$_SESSION['id_usuario']])],['Cuestionarios',eg_count('SELECT COUNT(*) FROM cuestionarios WHERE id_docente=?',[$_SESSION['id_usuario']])],['Partidas de mis cuestionarios',eg_count('SELECT COUNT(*) FROM partidas p JOIN cuestionarios c ON c.id_cuestionario=p.id_cuestionario WHERE c.id_docente=?',[$_SESSION['id_usuario']])]];
 else $stats=[['Cuestionarios',eg_count('SELECT COUNT(*) FROM cuestionarios WHERE estado=\'Activo\'')],['Mis partidas',eg_count('SELECT COUNT(*) FROM partidas WHERE id_estudiante=?',[$_SESSION['id_usuario']])],['Finalizadas',eg_count("SELECT COUNT(*) FROM partidas WHERE id_estudiante=? AND estado='Finalizada'",[$_SESSION['id_usuario']])]];
 echo '<section class="tarjetas">';foreach($stats as $i=>$x)echo '<article class="tarjeta"><div class="tarjeta-icono">'.['✦','♙','▣','★','✎','♧'][$i%6].'</div><div class="nombre">'.eg_h($x[0]).'</div><div class="numero">'.(int)$x[1].'</div></article>';echo '</section><section class="panel bienvenida"><span class="etiqueta">BIENVENIDO</span><h2>¡Hola, '.eg_h(explode(' ',nombreCompleto())[0]).'!</h2><p>Explora las herramientas de EDU GAMES y continúa aprendiendo de una manera divertida.</p></section>';
 if($rol==='estudiante'){echo '<section class="panel panel-aventura-acceso"><div><span class="etiqueta">JUEGO DISPONIBLE</span><h2>⚔ Aventura de conocimientos</h2><p>Juega con tu personaje, responde preguntas de tu grado, conserva tus 3 vidas y consigue escudos con tus aciertos.</p><a class="btn" href="/edu_games/estudiante/aventura.php">Entrar a la aventura</a></div></section>'; }
}

if($pagina==='usuarios'){
 $edit=null;if(isset($_GET['editar'])){$s=$conexion->prepare("SELECT * FROM usuarios WHERE id_usuario=? AND rol<>'administrador'");$s->execute([(int)$_GET['editar']]);$edit=$s->fetch();}
 $grados=eg_options('SELECT * FROM grados ORDER BY nivel,numero');$secciones=eg_options('SELECT * FROM secciones ORDER BY id_grado,nombre');
 echo '<section class="panel"><div class="panel-cabecera"><div><span class="etiqueta">GESTIÓN</span><h2>'.($edit?'Editar usuario':'Registrar usuario').'</h2></div></div><form method="post">'.csrf_campo().'<input type="hidden" name="id_usuario" value="'.(int)($edit['id_usuario']??0).'"><div class="form-grid">';
 eg_field('nombres','Nombres','text',$edit['nombres']??'');eg_field('apellidos','Apellidos','text',$edit['apellidos']??'');eg_field('dni','DNI','text',$edit['dni']??'',false,'maxlength="8" pattern="[0-9]{8}"');eg_field('usuario','Usuario','text',$edit['usuario']??'');eg_field('correo','Correo','email',$edit['correo']??'',false);if(!$edit)eg_field('password','Contraseña','password','',true,'minlength="6"');
 echo '<div class="campo"><label>Rol</label><select name="rol"><option value="docente" '.(($edit['rol']??'')==='docente'?'selected':'').'>Docente</option><option value="estudiante" '.(($edit['rol']??'')==='estudiante'?'selected':'').'>Estudiante</option></select></div>';
 eg_select('id_grado','Grado',$grados,'id_grado',fn($r)=>$r['nivel'].' '.$r['numero'].'',$edit['id_grado']??null,false);eg_select('id_seccion','Seccion',$secciones,'id_seccion',fn($r)=>$r['nombre'],$edit['id_seccion']??null,false);
 echo '<div class="campo"><label>Estado</label><select name="estado"><option>Activo</option><option '.(($edit['estado']??'')==='Inactivo'?'selected':'').'>Inactivo</option></select></div></div><button class="btn">'.($edit?'Actualizar':'Registrar usuario').'</button>'.($edit?' <a class="btn btn-secundario" href="usuarios.php">Cancelar</a>':'').'<input type="hidden" name="guardar_usuario" value="1"></form></section>';
 $rows=[];foreach(eg_options('SELECT u.*,g.nivel,g.numero,s.nombre AS seccion FROM usuarios u LEFT JOIN grados g ON g.id_grado=u.id_grado LEFT JOIN secciones s ON s.id_seccion=u.id_seccion ORDER BY u.fecha_registro DESC') as $u){$actions='';if($u['rol']!=='administrador'){$actions='<a class="accion" href="usuarios.php?editar='.(int)$u['id_usuario'].'">Editar</a><form class="inline" method="post">'.csrf_campo().'<input type="hidden" name="id_usuario" value="'.(int)$u['id_usuario'].'"><input type="hidden" name="estado" value="'.($u['estado']==='Activo'?'Inactivo':'Activo').'"><button class="accion" name="cambiar_estado">'.($u['estado']==='Activo'?'Desactivar':'Activar').'</button></form><form class="inline" method="post" onsubmit="return confirm(\'¿Eliminar este usuario?\')">'.csrf_campo().'<input type="hidden" name="id_usuario" value="'.(int)$u['id_usuario'].'"><button class="accion peligro" name="eliminar_usuario">Eliminar</button></form>';}$rows[]=[eg_h($u['nombres'].' '.$u['apellidos']),eg_h($u['dni']),eg_h($u['usuario']),eg_h($u['rol']),eg_h(trim(($u['nivel']??'').' '.($u['numero']??'').' '.($u['seccion']??''))),'<span class="estado '.($u['estado']==='Activo'?'verde':'gris').'">'.eg_h($u['estado']).'</span>',$actions];}echo '<section class="panel"><h2>Usuarios registrados</h2>';eg_table(['Nombre','DNI','Usuario','Rol','Grado / sección','Estado','Acciones'],$rows);echo '</section>';
}

if(in_array($pagina,['grados','secciones','areas','juegos'],true)){
 echo '<section class="panel"><h2>Registrar '.eg_h($pagina).'</h2><form method="post">'.csrf_campo().'<div class="form-grid">';
 if($pagina==='grados'){echo '<div class="campo"><label>Nivel</label><select name="nivel"><option>Primaria</option><option>Secundaria</option></select></div><div class="campo"><label>Número</label><select name="numero">';for($i=1;$i<=6;$i++)echo '<option value="'.$i.'">'.$i.'</option>';echo '</select></div>';eg_field('nombre','Nombre visible');echo '<input type="hidden" name="guardar_grado" value="1">';}
 if($pagina==='secciones'){eg_select('id_grado','Grado',eg_options('SELECT * FROM grados ORDER BY nivel,numero'),'id_grado',fn($r)=>$r['nivel'].' '.$r['numero'].'');eg_field('nombre','Seccion (A, B, C...)','text','A');echo '<input type="hidden" name="guardar_seccion" value="1">';}
 if($pagina==='areas'){eg_field('nombre','Nombre del área');eg_field('descripcion','Descripción','text','',false);echo '<input type="hidden" name="guardar_area" value="1">';}
 if($pagina==='juegos'){eg_select('id_area','Área',eg_options("SELECT * FROM areas WHERE estado='Activo'"),'id_area',fn($r)=>$r['nombre']);eg_field('nombre','Nombre del juego');eg_field('descripcion','Descripción','text','',false);eg_field('instrucciones','Instrucciones','text','',false);echo '<input type="hidden" name="guardar_juego" value="1">';}
 echo '</div><button class="btn">Guardar</button></form></section>';
 $map=['grados'=>['SELECT * FROM grados ORDER BY nivel,numero',['ID','Nivel','Número','Nombre'],fn($r)=>[(int)$r['id_grado'],eg_h($r['nivel']),eg_h($r['numero'].''),eg_h($r['nombre'])]],'secciones'=>['SELECT s.*,g.nivel,g.numero FROM secciones s JOIN grados g ON g.id_grado=s.id_grado ORDER BY g.nivel,g.numero,s.nombre',['ID','Grado','Seccion'],fn($r)=>[(int)$r['id_seccion'],eg_h($r['nivel'].' '.$r['numero'].''),eg_h($r['nombre'])]],'areas'=>['SELECT * FROM areas ORDER BY nombre',['ID','Área','Descripción','Estado'],fn($r)=>[(int)$r['id_area'],eg_h($r['nombre']),eg_h($r['descripcion']),eg_h($r['estado'])]],'juegos'=>['SELECT j.*,a.nombre AS area FROM juegos j LEFT JOIN areas a ON a.id_area=j.id_area ORDER BY j.nombre',['ID','Juego','Área','Estado'],fn($r)=>[(int)$r['id_juego'],eg_h($r['nombre']),eg_h($r['area']),eg_h($r['estado'])]]];[$sql,$heads,$fn]=$map[$pagina];$rows=array_map($fn,eg_options($sql));echo '<section class="panel"><h2>Registros existentes</h2>';eg_table($heads,$rows);echo '</section>';
}

if(in_array($pagina,['preguntas','banco_preguntas','mis_preguntas','crear_pregunta'],true)){
 $where='';$params=[];if($pagina==='mis_preguntas'||$pagina==='crear_pregunta'){$where=' WHERE p.id_docente=?';$params[]=(int)$_SESSION['id_usuario'];}elseif($pagina==='preguntas')$where=" WHERE p.origen='SISTEMA'";
 $rows=[];foreach(eg_options('SELECT p.*,a.nombre AS area,u.nombres,u.apellidos FROM preguntas p LEFT JOIN areas a ON a.id_area=p.id_area LEFT JOIN usuarios u ON u.id_usuario=p.id_docente'.$where.' ORDER BY p.fecha_creacion DESC',$params) as $p){$actions='';if($rol==='administrador'||($rol==='docente'&&(int)$p['id_docente']===(int)$_SESSION['id_usuario']))$actions='<form method="post" class="inline">'.csrf_campo().'<input type="hidden" name="id_pregunta" value="'.(int)$p['id_pregunta'].'"><button class="accion peligro" name="eliminar_pregunta">Desactivar</button></form>';$rows[]=[eg_h($p['enunciado']),eg_h($p['area']),eg_h($p['origen']),eg_h(trim(($p['nombres']??'').' '.($p['apellidos']??''))),eg_h($p['dificultad']),eg_h($p['estado']),$actions];}
 echo '<section class="panel"><div class="panel-cabecera"><h2>'.($pagina==='mis_preguntas'?'Mis preguntas':'Banco de preguntas').'</h2><a class="btn" href="'.($rol==='administrador'?'/edu_games/admin/preguntas.php?crear=1':'/edu_games/docente/crear_pregunta.php').'">＋ Crear pregunta</a></div>';eg_table(['Enunciado','Área','Origen','Docente','Dificultad','Estado','Acciones'],$rows);echo '</section>';
 if($pagina==='preguntas'&&isset($_GET['crear'])||$pagina==='crear_pregunta'){
  $areas=eg_options("SELECT * FROM areas WHERE estado='Activo'");$grados=eg_options('SELECT * FROM grados ORDER BY nivel,numero');echo '<section class="panel"><h2>Nueva pregunta '.($rol==='administrador'?'del sistema':'').'</h2><form method="post">'.csrf_campo().'<div class="form-grid">';eg_select('id_area','Área',$areas,'id_area',fn($r)=>$r['nombre']);eg_select('id_grado','Grado (opcional)',$grados,'id_grado',fn($r)=>$r['nivel'].' '.$r['numero'].'',null,false);echo '<div class="campo"><label>Dificultad</label><select name="dificultad"><option>Facil</option><option>Intermedio</option><option>Dificil</option></select></div></div><div class="campo"><label>Enunciado</label><textarea name="enunciado" required></textarea></div><div class="campo"><label>Explicación (opcional)</label><textarea name="explicacion"></textarea></div><div class="form-grid">';for($i=0;$i<4;$i++)eg_field('opcion[]','Opción '.($i+1));echo '</div><div class="campo"><label>Respuesta correcta</label><select name="correcta"><option value="0">Opción 1</option><option value="1">Opción 2</option><option value="2">Opción 3</option><option value="3">Opción 4</option></select></div><input type="hidden" name="guardar_pregunta" value="1"><button class="btn">Guardar pregunta</button></form></section>';
 }
}

if(in_array($pagina,['crear_cuestionario','mis_cuestionarios'],true)){
 if($pagina==='crear_cuestionario'){
  $areas=eg_options("SELECT * FROM areas WHERE estado='Activo' ORDER BY nombre");
  $grados=eg_options('SELECT * FROM grados ORDER BY nivel,numero');
  $secs=eg_options('SELECT s.*,g.nivel,g.numero FROM secciones s JOIN grados g ON g.id_grado=s.id_grado ORDER BY g.nivel,g.numero,s.nombre');
  $preguntasDisponibles=eg_options("SELECT p.id_pregunta,p.id_area,p.id_grado,p.origen,p.id_docente,p.enunciado,p.dificultad,a.nombre AS area,g.nivel,g.numero,(SELECT COUNT(*) FROM opciones o WHERE o.id_pregunta=p.id_pregunta) AS total_opciones FROM preguntas p INNER JOIN areas a ON a.id_area=p.id_area LEFT JOIN grados g ON g.id_grado=p.id_grado WHERE p.estado='Activo' AND (SELECT COUNT(*) FROM opciones o WHERE o.id_pregunta=p.id_pregunta)>=2 AND (p.origen='SISTEMA' OR (p.origen='DOCENTE' AND p.id_docente=?)) ORDER BY a.nombre,p.dificultad,p.id_pregunta DESC",[(int)$_SESSION['id_usuario']]);
  echo '<section class="panel"><h2>Configurar cuestionario</h2><p class="ayuda-cuestionario">Primero configura el grupo y la modalidad. Después marca exactamente las preguntas que recibirán los alumnos.</p><form method="post" id="form-cuestionario">'.csrf_campo().'<div class="form-grid">';
  eg_field('titulo','Título del cuestionario');
  echo '<div class="campo"><label for="id_area">Área</label><select name="id_area" id="id_area" required><option value="">Seleccionar área</option>';
  foreach($areas as $a)echo '<option value="'.(int)$a['id_area'].'">'.eg_h($a['nombre']).'</option>';
  echo '</select></div><div class="campo"><label for="id_grado">Grado</label><select name="id_grado" id="id_grado" required><option value="">Seleccionar grado</option>';
  foreach($grados as $g)echo '<option value="'.(int)$g['id_grado'].'">'.eg_h($g['nivel'].' '.$g['numero'].'').'</option>';
  echo '</select></div><div class="campo"><label for="id_seccion">Seccion (opcional)</label><select name="id_seccion" id="id_seccion"><option value="">Todas las secciones</option>';
  foreach($secs as $sec)echo '<option value="'.(int)$sec['id_seccion'].'" data-grado="'.(int)$sec['id_grado'].'">'.eg_h($sec['nivel'].' '.$sec['numero'].' - '.$sec['nombre']).'</option>';
  echo '</select></div><div class="campo"><label for="modalidad">Modalidad</label><select name="modalidad" id="modalidad"><option value="MIXTO">Mixto (sistema + mis preguntas)</option><option value="DOCENTE">Solo mis preguntas</option><option value="SISTEMA">Solo preguntas del sistema</option></select></div><div class="campo"><label for="dificultad">Dificultad</label><select name="dificultad" id="dificultad"><option value="Todas">Todas</option><option value="Facil">Fácil</option><option value="Intermedio">Intermedio</option><option value="Dificil">Difícil</option></select></div><div class="campo"><label for="tiempo_minutos">Tiempo (minutos)</label><input type="number" id="tiempo_minutos" name="tiempo_minutos" min="1" max="180" value="15" required></div></div>';
  echo '<div class="selector-preguntas"><div class="selector-preguntas-cabecera"><div><h3>Selecciona las preguntas</h3><p>Marca las preguntas que formarán parte de esta evaluación.</p></div><div class="contador-seleccion"><strong id="contador-preguntas">0</strong><span>seleccionadas</span></div></div><div class="filtro-preguntas"><input type="search" id="buscar-pregunta" placeholder="Buscar por el enunciado..."><button type="button" class="accion" id="marcar-visibles">Marcar visibles</button><button type="button" class="accion" id="desmarcar-todas">Desmarcar todas</button></div><div id="lista-preguntas" class="lista-preguntas">';
  foreach($preguntasDisponibles as $pr){$gradoTexto=$pr['nivel']?$pr['nivel'].' '.$pr['numero'].'':'Todos los grados';$docentePropia=$pr['origen']==='DOCENTE'?'1':'0';echo '<label class="pregunta-seleccionable" data-area="'.(int)$pr['id_area'].'" data-grado="'.(int)($pr['id_grado']??0).'" data-origen="'.eg_h($pr['origen']).'" data-propia="'.$docentePropia.'" data-dificultad="'.eg_h($pr['dificultad']).'" data-texto="'.eg_h(mb_strtolower($pr['enunciado'],'UTF-8')).'"><input type="checkbox" name="preguntas_seleccionadas[]" value="'.(int)$pr['id_pregunta'].'"><span class="pregunta-check"></span><span class="pregunta-seleccion-detalle"><strong>'.eg_h($pr['enunciado']).'</strong><small>'.eg_h($pr['area']).' · '.eg_h($gradoTexto).' · '.eg_h($pr['origen']).' · '.eg_h($pr['dificultad']).' · '.(int)$pr['total_opciones'].' alternativas</small></span></label>';}
  if(!$preguntasDisponibles)echo '<p class="vacio">Todavía no tienes preguntas disponibles. Registra preguntas o espera a que el administrador agregue preguntas del sistema.</p>';
  echo '</div><p id="sin-preguntas-filtro" class="sin-preguntas-filtro" hidden>No hay preguntas que coincidan con los filtros seleccionados.</p></div><div class="resumen-cuestionario"><span>Total de preguntas seleccionadas</span><strong id="total-preguntas-final">0</strong></div><input type="hidden" name="guardar_cuestionario" value="1"><button class="btn" type="submit">Guardar cuestionario</button></form></section>';
 }else{$rows=[];foreach(eg_options('SELECT c.*,a.nombre AS area,g.nivel,g.numero FROM cuestionarios c LEFT JOIN areas a ON a.id_area=c.id_area LEFT JOIN grados g ON g.id_grado=c.id_grado WHERE c.id_docente=? ORDER BY c.fecha_creacion DESC',[$_SESSION['id_usuario']]) as $c){$rows[]=[eg_h($c['titulo']),eg_h($c['area']),eg_h($c['nivel'].' '.$c['numero'].''),eg_h($c['modalidad']), (int)$c['cantidad_preguntas'],eg_h($c['dificultad']),eg_h($c['estado']),'<form class="inline" method="post">'.csrf_campo().'<input type="hidden" name="id_cuestionario" value="'.(int)$c['id_cuestionario'].'"><input type="hidden" name="estado" value="'.($c['estado']==='Activo'?'Inactivo':'Activo').'"><button class="accion" name="estado_cuestionario">'.($c['estado']==='Activo'?'Desactivar':'Activar').'</button></form>'];}echo '<section class="panel"><div class="panel-cabecera"><h2>Mis cuestionarios</h2><a class="btn" href="crear_cuestionario.php">＋ Nuevo cuestionario</a></div>';eg_table(['Título','Área','Grado','Modalidad','Preguntas','Dificultad','Estado','Acción'],$rows);echo '</section>';}}

if($pagina==='cuestionarios'){$rows=[];foreach(eg_options("SELECT c.*,a.nombre AS area,g.nivel,g.numero FROM cuestionarios c JOIN grados g ON g.id_grado=c.id_grado JOIN areas a ON a.id_area=c.id_area JOIN usuarios u ON u.id_usuario=? WHERE c.estado='Activo' AND u.estado='Activo' AND (u.id_grado IS NULL OR u.id_grado=c.id_grado) AND (c.id_seccion IS NULL OR u.id_seccion=c.id_seccion) ORDER BY c.fecha_creacion DESC",[$_SESSION['id_usuario']]) as $c){$rows[]=[eg_h($c['titulo']),eg_h($c['area']),eg_h($c['nivel'].' '.$c['numero'].''),eg_h($c['modalidad']), (int)$c['cantidad_preguntas'].' preguntas','<form method="post">'.csrf_campo().'<input type="hidden" name="id_cuestionario" value="'.(int)$c['id_cuestionario'].'"><button class="btn" name="iniciar_partida">Jugar ahora</button></form>'];}echo '<section class="panel"><h2>Elige un cuestionario</h2>';eg_table(['Cuestionario','Área','Grado','Modalidad','Cantidad','Jugar'],$rows);echo '</section>';}

if($pagina==='jugar'){
 $id=(int)($_GET['id']??0);
 $s=$conexion->prepare('SELECT pa.*,c.titulo,c.tiempo_minutos FROM partidas pa JOIN cuestionarios c ON c.id_cuestionario=pa.id_cuestionario WHERE pa.id_partida=? AND pa.id_estudiante=?');
 $s->execute([$id,(int)$_SESSION['id_usuario']]);
 $part=$s->fetch();
 if(!$part){
  echo '<section class="panel"><h2>No se encontró esta partida</h2><a class="btn" href="cuestionarios.php">Volver a cuestionarios</a></section>';
 }elseif($part['estado']!=='En curso'){
  echo '<section class="panel resultado-final"><h2>Esta partida ya terminó</h2><a class="btn" href="mis_resultados.php">Ver mis resultados</a></section>';
 }else{
  echo '<section class="panel eg-juego-ajax" id="eg-juego"
      data-id-partida="'.(int)$id.'"
      data-csrf="'.eg_h(csrf_token()).'"
      data-cargar="/edu_games/ajax/cargar_preguntas.php"
      data-responder="/edu_games/ajax/guardar_respuesta.php"
      data-finalizar="/edu_games/ajax/guardar_resultado.php">
      <div class="eg-juego-cabecera">
        <div><span class="etiqueta">CUESTIONARIO EN CURSO</span><h2>'.eg_h($part['titulo']).'</h2><p>Lee con atención y selecciona una sola alternativa</p></div>
        
      </div>
      <div class="eg-progreso-info"><span id="eg-contador">Preparando preguntas...</span><span id="eg-porcentaje">0%</span></div>
      <div class="eg-barra"><span id="eg-barra"></span></div>
      <div id="eg-estado" class="eg-estado" role="status" aria-live="polite">Cargando tu primera pregunta...</div>
      <div id="eg-pregunta" class="eg-pregunta" hidden>
        <div class="eg-meta"><span id="eg-numero" class="eg-numero">Pregunta 1</span><span id="eg-dificultad" class="eg-dificultad"></span></div>
        <h3 id="eg-enunciado"></h3>
        <form id="eg-form-respuesta">
          <div id="eg-opciones" class="eg-opciones"></div>
          <div id="eg-explicacion" class="eg-explicacion" hidden></div>
          <div class="eg-acciones"><button type="submit" class="btn" id="eg-enviar">Comprobar respuesta</button><button type="button" class="btn" id="eg-siguiente" hidden>Siguiente pregunta →</button></div>
        </form>
      </div>
      <div id="eg-resultado" class="eg-resultado" hidden></div>
    </section>
    <script defer src="/edu_games/js/estudiante.js"></script>';
 }
}

if(in_array($pagina,['mis_resultados','resultados','reportes'],true)){$sql='SELECT pa.*,c.titulo,u.nombres,u.apellidos FROM partidas pa JOIN cuestionarios c ON c.id_cuestionario=pa.id_cuestionario JOIN usuarios u ON u.id_usuario=pa.id_estudiante';$params=[];if($pagina==='mis_resultados'){$sql.=' WHERE pa.id_estudiante=?';$params[]=(int)$_SESSION['id_usuario'];}elseif($rol==='docente'){$sql.=' WHERE c.id_docente=?';$params[]=(int)$_SESSION['id_usuario'];}$sql.=' ORDER BY pa.fecha_inicio DESC';$rows=[];foreach(eg_options($sql,$params) as $r)$rows[]=[eg_h($r['titulo']),eg_h(trim($r['nombres'].' '.$r['apellidos'])),eg_h($r['fecha_inicio']),(int)$r['aciertos'],(int)$r['errores'],eg_h($r['puntaje']).'/20',eg_h($r['estado'])];echo '<section class="panel"><h2>'.($pagina==='reportes'?'Reporte general':'Resultados de cuestionarios').'</h2>';eg_table(['Cuestionario','Estudiante','Fecha','Aciertos','Errores','Puntaje','Estado'],$rows);echo '</section>';}

if($pagina==='logros'){$rows=[];foreach(eg_options('SELECT l.nombre,l.descripcion,l.puntos,el.fecha_obtencion FROM estudiantes_logros el JOIN logros l ON l.id_logro=el.id_logro WHERE el.id_estudiante=? ORDER BY el.fecha_obtencion DESC',[$_SESSION['id_usuario']]) as $l)$rows[]=[eg_h($l['nombre']),eg_h($l['descripcion']), (int)$l['puntos'],eg_h($l['fecha_obtencion'])];echo '<section class="panel"><h2>Mis logros</h2>';eg_table(['Logro','Descripción','Puntos','Fecha'],$rows);echo '</section>';}


if ($pagina === 'ranking') {

    echo '<section class="panel">';
    echo '<h2>🏆 Ranking de estudiantes</h2>';
    echo '<p>Los puntos se acumulan sumando todas las partidas finalizadas.</p>';

    $idUsuario = (int)$_SESSION['id_usuario'];

    $mostrarRanking = function($titulo, $grado, $seccion = null, $docente = false) use ($conexion) {

        echo '<h3>'.eg_h($titulo).'</h3>';

        $sql = "
            SELECT
                u.id_usuario,
                CONCAT(u.nombres, ' ', u.apellidos) AS estudiante,
                SUM(COALESCE(p.puntaje, 0)) AS puntos,
                SUM(COALESCE(p.aciertos, 0)) AS aciertos,
                COUNT(p.id_partida) AS partidas
            FROM usuarios u
            INNER JOIN partidas p
                ON p.id_estudiante = u.id_usuario
            INNER JOIN cuestionarios c
                ON c.id_cuestionario = p.id_cuestionario
            WHERE u.rol = 'estudiante'
              AND u.estado = 'Activo'
              AND p.estado = 'Finalizada'
              AND u.id_grado = ?
        ";

        $params = [(int)$grado];

        if ($seccion !== null) {
            $sql .= " AND u.id_seccion = ?";
            $params[] = (int)$seccion;
        }

        if ($docente) {
            $sql .= " AND c.id_docente = ?";
            $params[] = (int)$_SESSION['id_usuario'];
        }

        $sql .= "
            GROUP BY u.id_usuario, u.nombres, u.apellidos
            ORDER BY puntos DESC, aciertos DESC, estudiante ASC
            LIMIT 50
        ";

        $stmt = $conexion->prepare($sql);
        $stmt->execute($params);
        $filas = $stmt->fetchAll();

        $rows = [];
        $posicion = 1;

        foreach ($filas as $fila) {
            $puesto = $posicion++;

            $medalla = $puesto === 1
                ? '<span class="medalla oro">&#129351;</span>'
                : ($puesto === 2
                    ? '<span class="medalla plata">&#129352;</span>'
                    : ($puesto === 3
                        ? '<span class="medalla bronce">&#129353;</span>'
                        : '<span class="puesto-numero">'.$puesto.'</span>'));

            $rows[] = [
                $medalla,
                eg_h($fila['estudiante']),
                number_format((float)$fila['puntos'], 2),
                (int)$fila['aciertos'],
                (int)$fila['partidas']
            ];
        }

        eg_table(
            ['Puesto', 'Estudiante', 'Puntos acumulados', 'Aciertos', 'Partidas'],
            $rows
        );
    };

    if ($rol === 'estudiante') {

        $stmt = $conexion->prepare("
            SELECT id_grado, id_seccion
            FROM usuarios
            WHERE id_usuario = ?
              AND rol = 'estudiante'
        ");
        $stmt->execute([$idUsuario]);
        $alumno = $stmt->fetch();

        if (!$alumno || !$alumno['id_grado'] || !$alumno['id_seccion']) {
            echo '<p class="vacio">Tu usuario todavía no tiene un grado y sección asignados.</p>';
        } else {

            $mostrarRanking(
                'Ranking de mi sección',
                $alumno['id_grado'],
                $alumno['id_seccion']
            );

            $mostrarRanking(
                'Ranking general de mi grado',
                $alumno['id_grado']
            );
        }

    } elseif ($rol === 'docente') {

        $grados = eg_options("
            SELECT DISTINCT g.id_grado, g.nivel, g.numero
            FROM cuestionarios c
            INNER JOIN grados g ON g.id_grado = c.id_grado
            WHERE c.id_docente = ?
            ORDER BY g.nivel, g.numero
        ", [$idUsuario]);

        $idGrado = (int)($_GET['id_grado'] ?? ($grados[0]['id_grado'] ?? 0));
        $idSeccion = (int)($_GET['id_seccion'] ?? 0);

        $gradoValido = false;

        foreach ($grados as $g) {
            if ((int)$g['id_grado'] === $idGrado) {
                $gradoValido = true;
                break;
            }
        }

        if (!$gradoValido) {
            $idGrado = (int)($grados[0]['id_grado'] ?? 0);
            $idSeccion = 0;
        }

        if (!$grados) {
            echo '<p class="vacio">Todavía no tienes cuestionarios registrados.</p>';
        } else {

            $secciones = eg_options("
                SELECT id_seccion, nombre
                FROM secciones
                WHERE id_grado = ?
                ORDER BY nombre
            ", [$idGrado]);

            echo '<form method="get" class="form-grid">';
            echo '<div class="campo"><label>Grado</label><select name="id_grado">';

            foreach ($grados as $g) {
                $valor = (int)$g['id_grado'];
                $texto = $g['nivel'].' '.$g['numero'].'';

                echo '<option value="'.$valor.'" '.($valor === $idGrado ? 'selected' : '').'>'
                    .eg_h($texto).'</option>';
            }

            echo '</select></div>';

            echo '<div class="campo"><label>Seccion</label><select name="id_seccion">';
            echo '<option value="0">Todas las secciones</option>';

            foreach ($secciones as $s) {
                $valor = (int)$s['id_seccion'];

                echo '<option value="'.$valor.'" '.($valor === $idSeccion ? 'selected' : '').'>'
                    .eg_h($s['nombre']).'</option>';
            }

            echo '</select></div>';
            echo '<div class="campo"><label>&nbsp;</label><button class="btn">Consultar ranking</button></div>';
            echo '</form>';

            if ($idSeccion > 0) {
                $seccionValida = false;

                foreach ($secciones as $s) {
                    if ((int)$s['id_seccion'] === $idSeccion) {
                        $seccionValida = true;
                        break;
                    }
                }

                if (!$seccionValida) {
                    $idSeccion = 0;
                }
            }

            if ($idSeccion > 0) {
                $nombreSeccion = '';

                foreach ($secciones as $s) {
                    if ((int)$s['id_seccion'] === $idSeccion) {
                        $nombreSeccion = $s['nombre'];
                        break;
                    }
                }

                $mostrarRanking(
                    'Ranking de la sección '.$nombreSeccion,
                    $idGrado,
                    $idSeccion,
                    true
                );
            }

            $mostrarRanking(
                'Ranking general del grado',
                $idGrado,
                null,
                true
            );
        }
    }

    echo '</section>';
}


if ($pagina === 'perfil') {

    echo '<section class="panel">';
    echo '<h2>Mi perfil</h2>';
    echo '<p>Consulta tu información personal y tus datos en EDU GAMES.</p>';

    $stmt = $conexion->prepare("
        SELECT
            u.id_usuario,
            u.nombres,
            u.apellidos,
            u.dni,
            u.usuario,
            u.correo,
            u.rol,
            u.estado,
            u.fecha_registro,
            u.id_grado,
            u.id_seccion,
            CONCAT(g.nivel, ' ', g.numero, '') AS grado,
            s.nombre AS seccion
        FROM usuarios u
        LEFT JOIN grados g ON g.id_grado = u.id_grado
        LEFT JOIN secciones s ON s.id_seccion = u.id_seccion
        WHERE u.id_usuario = ?
        LIMIT 1
    ");

    $stmt->execute([(int)$_SESSION['id_usuario']]);
    $perfil = $stmt->fetch();

    if (!$perfil) {

        echo '<p class="vacio">No se encontraron tus datos personales.</p>';

    } else {

        $nombreCompleto = trim($perfil['nombres'].' '.$perfil['apellidos']);

        echo '<div class="perfil-cabecera">';
        echo '<div class="perfil-avatar">'.eg_h(strtoupper(substr($perfil['nombres'], 0, 1))).'</div>';
        echo '<div><h3>'.eg_h($nombreCompleto).'</h3>';
        echo '<p>'.eg_h(ucfirst($perfil['rol'])).'</p></div>';
        echo '</div>';

        $datos = [
            ['Nombres', $perfil['nombres']],
            ['Apellidos', $perfil['apellidos']],
            ['DNI', $perfil['dni']],
            ['Nombre de usuario', $perfil['usuario']],
            ['Correo electrónico', $perfil['correo']],
            ['Rol', ucfirst($perfil['rol'])],
            ['Estado', $perfil['estado']],
            ['Fecha de registro', $perfil['fecha_registro']]
        ];

        if ($perfil['rol'] === 'estudiante') {
            $datos[] = ['Grado', $perfil['grado'] ?? 'No asignado'];
            $datos[] = ['Seccion', $perfil['seccion'] ?? 'No asignada'];
        }

        echo '<h3>Datos personales</h3>';
        echo '<div class="perfil-grid">';

        foreach ($datos as $dato) {
            $valor = trim((string)($dato[1] ?? ''));

            echo '<div class="perfil-dato">';
            echo '<span>'.eg_h($dato[0]).'</span>';
            echo '<strong>'.eg_h($valor !== '' ? $valor : 'No registrado').'</strong>';
            echo '</div>';
        }

        echo '</div>';

        if ($perfil['rol'] === 'estudiante') {

            $stmt = $conexion->prepare("
                SELECT
                    COALESCE(SUM(p.puntaje), 0) AS puntos,
                    COALESCE(SUM(p.aciertos), 0) AS aciertos,
                    COUNT(p.id_partida) AS partidas
                FROM partidas p
                WHERE p.id_estudiante = ?
                  AND p.estado = 'Finalizada'
            ");

            $stmt->execute([(int)$perfil['id_usuario']]);
            $estadisticas = $stmt->fetch();

            $obtenerPuesto = function($grado, $seccion = null) use ($conexion, $perfil) {

                if (!$grado) {
                    return 'Sin asignar';
                }

                $sql = "
                    SELECT
                        u.id_usuario,
                        SUM(COALESCE(p.puntaje, 0)) AS puntos,
                        SUM(COALESCE(p.aciertos, 0)) AS aciertos,
                        CONCAT(u.nombres, ' ', u.apellidos) AS estudiante
                    FROM usuarios u
                    INNER JOIN partidas p ON p.id_estudiante = u.id_usuario
                    INNER JOIN cuestionarios c ON c.id_cuestionario = p.id_cuestionario
                    WHERE u.rol = 'estudiante'
                      AND u.estado = 'Activo'
                      AND p.estado = 'Finalizada'
                      AND u.id_grado = ?
                ";

                $params = [(int)$grado];

                if ($seccion !== null) {
                    $sql .= " AND u.id_seccion = ?";
                    $params[] = (int)$seccion;
                }

                $sql .= "
                    GROUP BY u.id_usuario, u.nombres, u.apellidos
                    ORDER BY puntos DESC, aciertos DESC, estudiante ASC
                ";

                $stmt = $conexion->prepare($sql);
                $stmt->execute($params);
                $lista = $stmt->fetchAll();

                foreach ($lista as $indice => $alumno) {
                    if ((int)$alumno['id_usuario'] === (int)$perfil['id_usuario']) {
                        return $indice + 1;
                    }
                }

                return 'Sin posición';
            };

            $puestoSeccion = $obtenerPuesto(
                $perfil['id_grado'],
                $perfil['id_seccion']
            );

            $puestoGrado = $obtenerPuesto(
                $perfil['id_grado']
            );

            echo '<h3>Mi rendimiento académico</h3>';
            echo '<div class="perfil-estadisticas">';

            echo '<div class="perfil-estadistica">';
            echo '<span>Puntos acumulados</span>';
            echo '<strong>'.number_format((float)$estadisticas['puntos'], 2).'</strong>';
            echo '</div>';

            echo '<div class="perfil-estadistica">';
            echo '<span>Partidas finalizadas</span>';
            echo '<strong>'.(int)$estadisticas['partidas'].'</strong>';
            echo '</div>';

            echo '<div class="perfil-estadistica">';
            echo '<span>Respuestas correctas</span>';
            echo '<strong>'.(int)$estadisticas['aciertos'].'</strong>';
            echo '</div>';

            echo '</div>';

            echo '<h3>Mis posiciones en el ranking</h3>';
            echo '<div class="perfil-estadisticas">';

            echo '<div class="perfil-estadistica">';
            echo '<span>Ranking de mi sección</span>';
            echo '<strong>'.(
                is_int($puestoSeccion) && $puestoSeccion <= 3
                    ? ['🥇','🥈','🥉'][$puestoSeccion - 1]
                    : eg_h($puestoSeccion === 'Sin posición' ? $puestoSeccion : $puestoSeccion.'')
            ).'</strong>';
            echo '</div>';

            echo '<div class="perfil-estadistica">';
            echo '<span>Ranking de mi grado</span>';
            echo '<strong>'.(
                is_int($puestoGrado) && $puestoGrado <= 3
                    ? ['🥇','🥈','🥉'][$puestoGrado - 1]
                    : eg_h($puestoGrado === 'Sin posición' ? $puestoGrado : $puestoGrado.'')
            ).'</strong>';
            echo '</div>';

            echo '</div>';
        }
    }

    echo '</section>';
}

if($pagina==='estudiantes'){
    eg_require_teacher();

    $idDocente=(int)$_SESSION['id_usuario'];

    $secciones=eg_options("
        SELECT s.id_seccion,s.nombre AS seccion,g.nivel,g.numero
        FROM secciones s
        INNER JOIN grados g ON g.id_grado=s.id_grado
        ORDER BY g.nivel,g.numero,s.nombre
    ");

    $resultado=$_SESSION['resultado_importacion']??null;
    unset($_SESSION['resultado_importacion']);

    echo '<section class="panel"><h2>Registrar estudiante</h2>';
    echo '<form method="post" class="form-grid">'.csrf_campo();
    eg_field('nombres','Nombres','text','',true);
    eg_field('apellidos','Apellidos','text','',false);
    eg_field('dni','DNI','text','',true,'maxlength="8" pattern="[0-9]{8}"');
    echo '<div class="campo"><label>Sexo</label><select name="sexo" required><option value="">Seleccionar</option><option value="Masculino">Masculino</option><option value="Femenino">Femenino</option></select></div>';
    eg_field('fecha_nacimiento','Fecha de nacimiento','date','',true,'max="'.date('Y-m-d').'"');

    echo '<div class="campo"><label>Seccion</label><select name="id_seccion" required><option value="">Seleccionar</option>';
    foreach($secciones as $s){
        echo '<option value="'.(int)$s['id_seccion'].'">'.eg_h($s['nivel'].' '.$s['numero'].' - '.$s['seccion']).'</option>';
    }
    echo '</select></div>';

    eg_field('nombre_padre','Nombre del padre','text','',false);
    eg_field('telefono_padre','Telefono del padre','text','',false);
    eg_field('nombre_madre','Nombre de la madre','text','',false);
    eg_field('telefono_madre','Telefono de la madre','text','',false);

    echo '<button class="btn" name="guardar_estudiante_docente">Registrar estudiante</button></form></section>';

    echo '<section class="panel"><h2>Importar estudiantes desde Excel</h2>';
    echo '<p>Guarda tu hoja de Excel como CSV. Columnas obligatorias: nombres, dni, sexo, fecha_nacimiento.</p>';
    echo '<p>Columnas opcionales: apellidos, nombre_padre, telefono_padre, nombre_madre, telefono_madre.</p>';
    echo '<form method="post" enctype="multipart/form-data" class="form-grid">'.csrf_campo();
    echo '<div class="campo"><label>Seccion</label><select name="id_seccion" required><option value="">Seleccionar</option>';
    foreach($secciones as $s){
        echo '<option value="'.(int)$s['id_seccion'].'">'.eg_h($s['nivel'].' '.$s['numero'].' - '.$s['seccion']).'</option>';
    }
    echo '</select></div>';
    echo '<div class="campo"><label>Archivo CSV</label><input type="file" name="archivo_csv" accept=".csv" required></div>';
    echo '<button class="btn" name="importar_estudiantes_docente">Importar estudiantes</button></form></section>';

    if($resultado){
        echo '<section class="panel"><h2>Resultado de importacion</h2>';
        echo '<p>Registrados: '.(int)$resultado['insertados'].'</p>';
        echo '<p>Rechazados: '.count($resultado['rechazados']).'</p>';
        $filas=[];
        foreach($resultado['rechazados'] as $r){
            $filas[]=[(int)$r['fila'],eg_h($r['nombre']),eg_h($r['dni']),eg_h($r['motivo'])];
        }
        eg_table(['Fila','Estudiante','DNI','Motivo'],$filas);
        echo '</section>';
    }

    $estudiantes=eg_options("
        SELECT u.id_usuario,u.nombres,u.apellidos,u.dni,u.sexo,u.fecha_nacimiento,TIMESTAMPDIFF(YEAR,u.fecha_nacimiento,CURDATE()) AS edad,
               s.nombre AS seccion,g.nivel,g.numero
        FROM usuarios u
        INNER JOIN secciones s ON s.id_seccion=u.id_seccion
        INNER JOIN grados g ON g.id_grado=u.id_grado
        WHERE u.rol='estudiante'
        ORDER BY g.nivel,g.numero,s.nombre,u.nombres,u.apellidos
    ");

    $filas=[];
    foreach($estudiantes as $e){
        $filas[]=[
            eg_h(trim($e['nombres'].' '.$e['apellidos'])),
            eg_h($e['dni']),
            eg_h($e['sexo']),
            eg_h($e['fecha_nacimiento']),
            (int)$e['edad'],
            eg_h($e['nivel'].' '.$e['numero'].''),
            eg_h($e['seccion'])
        ];
    }

    echo '<section class="panel"><h2>Mis estudiantes</h2>';
    eg_table(['Estudiante','DNI','Sexo','Nacimiento','Edad','Grado','Seccion'],$filas);
    echo '</section>';
}

 eg_end();
