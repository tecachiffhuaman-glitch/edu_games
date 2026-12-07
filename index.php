<?php
require_once __DIR__.'/includes/funciones.php';
if(empty($_SESSION['id_usuario'])){ir('/edu_games/login.php');}
$rol=$_SESSION['rol']??'';
$destinos=['administrador'=>'/edu_games/admin/dashboard.php','docente'=>'/edu_games/docente/dashboard.php','estudiante'=>'/edu_games/estudiante/dashboard.php'];
if(isset($destinos[$rol]))ir($destinos[$rol]);
ir('/edu_games/login.php');
