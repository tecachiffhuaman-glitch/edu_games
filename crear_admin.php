<?php
require_once __DIR__."/includes/funciones.php";
$mensaje="";
if($_SERVER["REQUEST_METHOD"]==="POST"){
 csrf_validar();
 try{
  $q=$conexion->prepare("SELECT COUNT(*) FROM usuarios WHERE rol='administrador'");
  $q->execute();
  if((int)$q->fetchColumn()>0)throw new Exception("Ya existe un administrador. Esta página no permite crear otro.");
  $q=$conexion->prepare("INSERT INTO usuarios(nombres,apellidos,dni,usuario,correo,password,rol,estado) VALUES(?,?,?,?,?,?, 'administrador','Activo')");
  $q->execute([trim($_POST["nombres"]),trim($_POST["apellidos"]),trim($_POST["dni"]),trim($_POST["usuario"]),trim($_POST["correo"]),password_hash($_POST["password"],PASSWORD_DEFAULT)]);
  $mensaje="Administrador creado. Ya puedes iniciar sesión.";
 }catch(Throwable $e){$mensaje=$e->getMessage();}
}
?><!doctype html><html lang="es"><head><meta charset="utf-8"><link rel="stylesheet" href="css/estilos.css"><title>Crear administrador</title></head><body><div class="login-fondo"><div class="login-caja"><h1>EDU GAMES</h1><p class="sub">Configuración inicial del administrador</p><?php if($mensaje)echo '<div class="alerta">'.limpiar($mensaje).'</div>';?><form method="post"><?=csrf_campo()?><div class="campo"><label>Nombres</label><input name="nombres" required></div><div class="campo"><label>Apellidos</label><input name="apellidos" required></div><div class="campo"><label>DNI (8 dígitos)</label><input name="dni" maxlength="8" required></div><div class="campo"><label>Usuario</label><input name="usuario" required></div><div class="campo"><label>Correo</label><input name="correo" type="email"></div><div class="campo"><label>Contraseña</label><input name="password" type="password" minlength="6" required></div><button class="btn">Crear administrador</button></form><p class="sub"><a class="enlace" href="login.php">Ir al inicio de sesión</a></p></div></div></body></html>