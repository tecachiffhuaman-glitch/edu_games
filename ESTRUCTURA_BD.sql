-- EDU GAMES | Instalacion limpia MariaDB / MySQL
-- ATENCION: este archivo ELIMINA la base edu_games existente y la crea desde cero.
-- Exporta primero la base anterior si necesitas conservar informacion.
DROP DATABASE IF EXISTS `edu_games`;
CREATE DATABASE `edu_games` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `edu_games`;
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS=0;
CREATE TABLE `areas` (
  `id_area` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `estado` enum('Activo','Inactivo') DEFAULT 'Activo',
  PRIMARY KEY (`id_area`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `grados` (
  `id_grado` int(11) NOT NULL AUTO_INCREMENT,
  `nivel` varchar(20) NOT NULL DEFAULT 'Secundaria',
  `numero` tinyint(4) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id_grado`),
  UNIQUE KEY `nivel` (`nivel`,`numero`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `logros` (
  `id_logro` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `puntos` int(11) DEFAULT 0,
  PRIMARY KEY (`id_logro`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `secciones` (
  `id_seccion` int(11) NOT NULL AUTO_INCREMENT,
  `id_grado` int(11) NOT NULL,
  `nombre` varchar(10) NOT NULL,
  PRIMARY KEY (`id_seccion`),
  UNIQUE KEY `id_grado` (`id_grado`,`nombre`),
  CONSTRAINT `secciones_ibfk_1` FOREIGN KEY (`id_grado`) REFERENCES `grados` (`id_grado`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `nombres` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `dni` char(8) DEFAULT NULL,
  `usuario` varchar(50) NOT NULL,
  `correo` varchar(120) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('administrador','docente','estudiante') NOT NULL,
  `id_grado` int(11) DEFAULT NULL,
  `id_seccion` int(11) DEFAULT NULL,
  `estado` enum('Activo','Inactivo') DEFAULT 'Activo',
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp(),
  `sexo` varchar(20) DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `avatar` varchar(20) NOT NULL DEFAULT '🦸‍♂️',
  `nombre_padre` varchar(150) DEFAULT NULL,
  `telefono_padre` varchar(20) DEFAULT NULL,
  `nombre_madre` varchar(150) DEFAULT NULL,
  `telefono_madre` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `usuario` (`usuario`),
  UNIQUE KEY `correo` (`correo`),
  UNIQUE KEY `uq_usuarios_dni` (`dni`),
  KEY `id_grado` (`id_grado`),
  KEY `id_seccion` (`id_seccion`),
  CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`id_grado`) REFERENCES `grados` (`id_grado`),
  CONSTRAINT `usuarios_ibfk_2` FOREIGN KEY (`id_seccion`) REFERENCES `secciones` (`id_seccion`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `juegos` (
  `id_juego` int(11) NOT NULL AUTO_INCREMENT,
  `id_area` int(11) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `instrucciones` text DEFAULT NULL,
  `estado` enum('Activo','Inactivo') DEFAULT 'Activo',
  PRIMARY KEY (`id_juego`),
  KEY `id_area` (`id_area`),
  CONSTRAINT `juegos_ibfk_1` FOREIGN KEY (`id_area`) REFERENCES `areas` (`id_area`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `preguntas` (
  `id_pregunta` int(11) NOT NULL AUTO_INCREMENT,
  `id_area` int(11) NOT NULL,
  `id_grado` int(11) DEFAULT NULL,
  `id_juego` int(11) DEFAULT NULL,
  `id_docente` int(11) DEFAULT NULL,
  `origen` enum('SISTEMA','DOCENTE') NOT NULL,
  `enunciado` text NOT NULL,
  `explicacion` text DEFAULT NULL,
  `dificultad` enum('Facil','Intermedio','Dificil') NOT NULL,
  `estado` enum('Activo','Inactivo') DEFAULT 'Activo',
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_pregunta`),
  KEY `id_area` (`id_area`),
  KEY `id_grado` (`id_grado`),
  KEY `id_juego` (`id_juego`),
  KEY `id_docente` (`id_docente`),
  CONSTRAINT `preguntas_ibfk_1` FOREIGN KEY (`id_area`) REFERENCES `areas` (`id_area`),
  CONSTRAINT `preguntas_ibfk_2` FOREIGN KEY (`id_grado`) REFERENCES `grados` (`id_grado`),
  CONSTRAINT `preguntas_ibfk_3` FOREIGN KEY (`id_juego`) REFERENCES `juegos` (`id_juego`),
  CONSTRAINT `preguntas_ibfk_4` FOREIGN KEY (`id_docente`) REFERENCES `usuarios` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `cuestionarios` (
  `id_cuestionario` int(11) NOT NULL AUTO_INCREMENT,
  `id_docente` int(11) NOT NULL,
  `id_area` int(11) NOT NULL,
  `id_grado` int(11) NOT NULL,
  `id_seccion` int(11) DEFAULT NULL,
  `titulo` varchar(150) NOT NULL,
  `modalidad` enum('DOCENTE','SISTEMA','MIXTO') DEFAULT 'MIXTO',
  `cantidad_preguntas` int(11) DEFAULT 15,
  `dificultad` enum('Todas','Facil','Intermedio','Dificil') DEFAULT 'Todas',
  `tiempo_minutos` int(11) DEFAULT 15,
  `estado` enum('Activo','Inactivo') DEFAULT 'Activo',
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_cuestionario`),
  KEY `id_docente` (`id_docente`),
  KEY `id_area` (`id_area`),
  KEY `id_grado` (`id_grado`),
  KEY `id_seccion` (`id_seccion`),
  CONSTRAINT `cuestionarios_ibfk_1` FOREIGN KEY (`id_docente`) REFERENCES `usuarios` (`id_usuario`),
  CONSTRAINT `cuestionarios_ibfk_2` FOREIGN KEY (`id_area`) REFERENCES `areas` (`id_area`),
  CONSTRAINT `cuestionarios_ibfk_3` FOREIGN KEY (`id_grado`) REFERENCES `grados` (`id_grado`),
  CONSTRAINT `cuestionarios_ibfk_4` FOREIGN KEY (`id_seccion`) REFERENCES `secciones` (`id_seccion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `opciones` (
  `id_opcion` int(11) NOT NULL AUTO_INCREMENT,
  `id_pregunta` int(11) NOT NULL,
  `texto_opcion` text NOT NULL,
  `es_correcta` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id_opcion`),
  KEY `id_pregunta` (`id_pregunta`),
  CONSTRAINT `opciones_ibfk_1` FOREIGN KEY (`id_pregunta`) REFERENCES `preguntas` (`id_pregunta`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `estudiantes_logros` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_estudiante` int(11) NOT NULL,
  `id_logro` int(11) NOT NULL,
  `fecha_obtencion` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_estudiante` (`id_estudiante`,`id_logro`),
  KEY `id_logro` (`id_logro`),
  CONSTRAINT `estudiantes_logros_ibfk_1` FOREIGN KEY (`id_estudiante`) REFERENCES `usuarios` (`id_usuario`),
  CONSTRAINT `estudiantes_logros_ibfk_2` FOREIGN KEY (`id_logro`) REFERENCES `logros` (`id_logro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `partidas` (
  `id_partida` int(11) NOT NULL AUTO_INCREMENT,
  `id_cuestionario` int(11) NOT NULL,
  `id_estudiante` int(11) NOT NULL,
  `puntaje` decimal(7,2) DEFAULT 0.00,
  `total_preguntas` int(11) NOT NULL DEFAULT 15,
  `aciertos` int(11) DEFAULT 0,
  `errores` int(11) DEFAULT 0,
  `estado` enum('En curso','Finalizada','Abandonada') DEFAULT 'En curso',
  `fecha_inicio` datetime DEFAULT current_timestamp(),
  `fecha_fin` datetime DEFAULT NULL,
  PRIMARY KEY (`id_partida`),
  KEY `id_cuestionario` (`id_cuestionario`),
  KEY `id_estudiante` (`id_estudiante`),
  CONSTRAINT `partidas_ibfk_1` FOREIGN KEY (`id_cuestionario`) REFERENCES `cuestionarios` (`id_cuestionario`),
  CONSTRAINT `partidas_ibfk_2` FOREIGN KEY (`id_estudiante`) REFERENCES `usuarios` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE IF NOT EXISTS `cuestionario_preguntas` (
  `id_cuestionario` int(11) NOT NULL,
  `id_pregunta` int(11) NOT NULL,
  PRIMARY KEY (`id_cuestionario`,`id_pregunta`),
  KEY `id_pregunta` (`id_pregunta`),
  CONSTRAINT `cuestionario_preguntas_ibfk_1` FOREIGN KEY (`id_cuestionario`) REFERENCES `cuestionarios` (`id_cuestionario`) ON DELETE CASCADE,
  CONSTRAINT `cuestionario_preguntas_ibfk_2` FOREIGN KEY (`id_pregunta`) REFERENCES `preguntas` (`id_pregunta`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `partida_preguntas` (
  `id_partida_pregunta` int(11) NOT NULL AUTO_INCREMENT,
  `id_partida` int(11) NOT NULL,
  `id_pregunta` int(11) NOT NULL,
  `orden` int(11) NOT NULL,
  PRIMARY KEY (`id_partida_pregunta`),
  UNIQUE KEY `id_partida` (`id_partida`,`id_pregunta`),
  UNIQUE KEY `id_partida_2` (`id_partida`,`orden`),
  KEY `id_pregunta` (`id_pregunta`),
  CONSTRAINT `partida_preguntas_ibfk_1` FOREIGN KEY (`id_partida`) REFERENCES `partidas` (`id_partida`) ON DELETE CASCADE,
  CONSTRAINT `partida_preguntas_ibfk_2` FOREIGN KEY (`id_pregunta`) REFERENCES `preguntas` (`id_pregunta`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `respuestas_estudiantes` (
  `id_respuesta` int(11) NOT NULL AUTO_INCREMENT,
  `id_partida_pregunta` int(11) NOT NULL,
  `id_opcion` int(11) DEFAULT NULL,
  `es_correcta` tinyint(1) DEFAULT 0,
  `fecha_respuesta` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id_respuesta`),
  UNIQUE KEY `id_partida_pregunta` (`id_partida_pregunta`),
  KEY `id_opcion` (`id_opcion`),
  CONSTRAINT `respuestas_estudiantes_ibfk_1` FOREIGN KEY (`id_partida_pregunta`) REFERENCES `partida_preguntas` (`id_partida_pregunta`) ON DELETE CASCADE,
  CONSTRAINT `respuestas_estudiantes_ibfk_2` FOREIGN KEY (`id_opcion`) REFERENCES `opciones` (`id_opcion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `aventura_partidas` (
 `id_partida_aventura` int NOT NULL AUTO_INCREMENT,
 `id_estudiante` int NOT NULL,
 `id_grado` int DEFAULT NULL,
 `vidas` tinyint NOT NULL DEFAULT 3,
 `escudo` tinyint NOT NULL DEFAULT 0,
 `racha_correctas` int NOT NULL DEFAULT 0,
 `puntos` int NOT NULL DEFAULT 0,
 `total_correctas` int NOT NULL DEFAULT 0,
 `total_errores` int NOT NULL DEFAULT 0,
 `pregunta_actual` int DEFAULT NULL,
 `pregunta_limite` datetime DEFAULT NULL,
 `estado` enum('En curso','Finalizada') NOT NULL DEFAULT 'En curso',
 `fecha_inicio` datetime NOT NULL DEFAULT current_timestamp(),
 `fecha_fin` datetime DEFAULT NULL,
 PRIMARY KEY (`id_partida_aventura`), KEY `idx_aventura_estudiante` (`id_estudiante`,`fecha_inicio`), KEY `idx_aventura_estado` (`estado`),
 CONSTRAINT `fk_aventura_estudiante` FOREIGN KEY (`id_estudiante`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE,
 CONSTRAINT `fk_aventura_grado` FOREIGN KEY (`id_grado`) REFERENCES `grados` (`id_grado`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `aventura_preguntas_usadas` (
 `id` int NOT NULL AUTO_INCREMENT, `id_partida_aventura` int NOT NULL, `id_pregunta` int NOT NULL, PRIMARY KEY (`id`),
 UNIQUE KEY `uq_aventura_pregunta` (`id_partida_aventura`,`id_pregunta`), KEY `idx_aventura_pregunta` (`id_pregunta`),
 CONSTRAINT `fk_aventura_usadas_partida` FOREIGN KEY (`id_partida_aventura`) REFERENCES `aventura_partidas` (`id_partida_aventura`) ON DELETE CASCADE,
 CONSTRAINT `fk_aventura_usadas_pregunta` FOREIGN KEY (`id_pregunta`) REFERENCES `preguntas` (`id_pregunta`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `aventura_respuestas` (
 `id_respuesta_aventura` int NOT NULL AUTO_INCREMENT, `id_partida_aventura` int NOT NULL, `id_pregunta` int NOT NULL, `id_opcion` int DEFAULT NULL,
 `es_correcta` tinyint NOT NULL DEFAULT 0, `tipo` enum('respuesta','tiempo') NOT NULL DEFAULT 'respuesta', `fecha` datetime NOT NULL DEFAULT current_timestamp(),
 PRIMARY KEY (`id_respuesta_aventura`), KEY `idx_aventura_respuestas_partida` (`id_partida_aventura`), KEY `idx_aventura_respuestas_pregunta` (`id_pregunta`),
 CONSTRAINT `fk_aventura_respuestas_partida` FOREIGN KEY (`id_partida_aventura`) REFERENCES `aventura_partidas` (`id_partida_aventura`) ON DELETE CASCADE,
 CONSTRAINT `fk_aventura_respuestas_pregunta` FOREIGN KEY (`id_pregunta`) REFERENCES `preguntas` (`id_pregunta`) ON DELETE CASCADE,
 CONSTRAINT `fk_aventura_respuestas_opcion` FOREIGN KEY (`id_opcion`) REFERENCES `opciones` (`id_opcion`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;



INSERT INTO areas(nombre,descripcion,estado) VALUES
('Matemática','Números, álgebra, geometría y estadística','Activo'),
('Comunicación','Lectura, escritura y gramática','Activo'),
('Ciencia y Tecnología','Ciencias naturales y tecnología','Activo'),
('Ciencias Sociales','Historia, geografía y ciudadanía','Activo'),
('Inglés','Vocabulario y gramática inglesa','Activo'),
('Educación para el Trabajo','Emprendimiento y tecnología','Activo'),
('Educación Física','Deporte y salud','Activo'),
('Arte y Cultura','Expresión artística y cultura','Activo');
INSERT INTO grados(nivel,numero,nombre) VALUES
('Secundaria',1,'1.º de secundaria'),('Secundaria',2,'2.º de secundaria'),('Secundaria',3,'3.º de secundaria'),('Secundaria',4,'4.º de secundaria'),('Secundaria',5,'5.º de secundaria');
INSERT INTO secciones(id_grado,nombre)
SELECT g.id_grado, s.nombre FROM grados g
CROSS JOIN (SELECT 'A' nombre UNION ALL SELECT 'B' UNION ALL SELECT 'C' UNION ALL SELECT 'D' UNION ALL SELECT 'E' UNION ALL SELECT 'F' UNION ALL SELECT 'G' UNION ALL SELECT 'H' UNION ALL SELECT 'I' UNION ALL SELECT 'J' UNION ALL SELECT 'K' UNION ALL SELECT 'L' UNION ALL SELECT 'M' UNION ALL SELECT 'N' UNION ALL SELECT 'O' UNION ALL SELECT 'P' UNION ALL SELECT 'Q' UNION ALL SELECT 'R') s
WHERE g.nivel='Secundaria';
INSERT INTO juegos(id_area,nombre,descripcion,instrucciones,estado)
SELECT id_area, CONCAT('Desafío de ',nombre), CONCAT('Juego didáctico del área ',nombre), 'Responde las preguntas para avanzar y acumular puntos.','Activo' FROM areas;
INSERT INTO logros(nombre,descripcion,puntos) VALUES
('Primeros pasos','Completa tu primera partida.',10),('Mente brillante','Consigue 10 respuestas correctas.',50),('Imparable','Consigue 25 respuestas correctas.',100),('Héroe del conocimiento','Completa una aventura.',25);

DELIMITER //
CREATE TRIGGER `trg_usuarios_grado_seccion_insert` BEFORE INSERT ON `usuarios` FOR EACH ROW
BEGIN
  DECLARE v_grado INT DEFAULT NULL;
  IF NEW.rol = 'estudiante' THEN
    IF NEW.id_seccion IS NULL OR NEW.id_grado IS NULL THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El estudiante debe tener grado y sección.';
    END IF;
    SELECT id_grado INTO v_grado FROM secciones WHERE id_seccion = NEW.id_seccion LIMIT 1;
    IF v_grado IS NULL OR v_grado <> NEW.id_grado THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La sección no pertenece al grado seleccionado.';
    END IF;
  ELSE
    SET NEW.id_grado = NULL;
    SET NEW.id_seccion = NULL;
  END IF;
END//
CREATE TRIGGER `trg_usuarios_grado_seccion_update` BEFORE UPDATE ON `usuarios` FOR EACH ROW
BEGIN
  DECLARE v_grado INT DEFAULT NULL;
  IF NEW.rol = 'estudiante' THEN
    IF NEW.id_seccion IS NULL OR NEW.id_grado IS NULL THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El estudiante debe tener grado y sección.';
    END IF;
    SELECT id_grado INTO v_grado FROM secciones WHERE id_seccion = NEW.id_seccion LIMIT 1;
    IF v_grado IS NULL OR v_grado <> NEW.id_grado THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La sección no pertenece al grado seleccionado.';
    END IF;
  ELSE
    SET NEW.id_grado = NULL;
    SET NEW.id_seccion = NULL;
  END IF;
END//
DELIMITER ;
SET FOREIGN_KEY_CHECKS=1;
