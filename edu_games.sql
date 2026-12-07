-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 07-12-2026 a las 16:14:34
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `edu_games`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `areas`
--

CREATE TABLE `areas` (
  `id_area` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `estado` enum('Activo','Inactivo') DEFAULT 'Activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `areas`
--

INSERT INTO `areas` (`id_area`, `nombre`, `descripcion`, `estado`) VALUES
(9, 'Matemática', 'Números, álgebra, geometría y estadística', 'Activo'),
(10, 'Comunicación', 'Lectura, escritura y gramática', 'Activo'),
(11, 'Ciencia y Tecnología', 'Ciencias naturales y tecnología', 'Activo'),
(12, 'Ciencias Sociales', 'Historia, geografía y ciudadanía', 'Activo'),
(13, 'Inglés', 'Vocabulario y gramática inglesa', 'Activo'),
(14, 'Educación para el Trabajo', 'Emprendimiento y tecnología', 'Activo'),
(15, 'Educación Física', 'Deporte y salud', 'Activo'),
(16, 'Arte y Cultura', 'Expresión artística y cultura', 'Activo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `aventura_partidas`
--

CREATE TABLE `aventura_partidas` (
  `id_partida_aventura` int(11) NOT NULL,
  `id_estudiante` int(11) NOT NULL,
  `id_grado` int(11) DEFAULT NULL,
  `vidas` tinyint(4) NOT NULL DEFAULT 3,
  `escudo` tinyint(4) NOT NULL DEFAULT 0,
  `racha_correctas` int(11) NOT NULL DEFAULT 0,
  `puntos` int(11) NOT NULL DEFAULT 0,
  `total_correctas` int(11) NOT NULL DEFAULT 0,
  `total_errores` int(11) NOT NULL DEFAULT 0,
  `pregunta_actual` int(11) DEFAULT NULL,
  `pregunta_limite` datetime DEFAULT NULL,
  `estado` enum('En curso','Finalizada') NOT NULL DEFAULT 'En curso',
  `fecha_inicio` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_fin` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `aventura_partidas`
--

INSERT INTO `aventura_partidas` (`id_partida_aventura`, `id_estudiante`, `id_grado`, `vidas`, `escudo`, `racha_correctas`, `puntos`, `total_correctas`, `total_errores`, `pregunta_actual`, `pregunta_limite`, `estado`, `fecha_inicio`, `fecha_fin`) VALUES
(8, 10, 6, 0, 0, 0, 0, 0, 3, NULL, NULL, 'Finalizada', '2026-12-03 23:21:25', '2026-12-03 23:21:28'),
(9, 10, 6, 0, 0, 0, 0, 0, 3, NULL, NULL, 'Finalizada', '2026-12-03 23:21:30', '2026-12-03 23:21:33'),
(10, 10, 6, 0, 0, 0, 0, 0, 3, NULL, NULL, 'Finalizada', '2026-12-03 23:21:39', '2026-12-03 23:21:43'),
(11, 10, 6, 0, 0, 0, 0, 0, 3, NULL, NULL, 'Finalizada', '2026-12-03 23:21:45', '2026-12-03 23:21:48'),
(12, 10, 6, 0, 0, 0, 0, 0, 3, NULL, NULL, 'Finalizada', '2026-12-03 23:24:59', '2026-12-03 23:25:53'),
(13, 10, 6, 0, 0, 0, 0, 0, 3, NULL, NULL, 'Finalizada', '2026-12-03 23:27:20', '2026-12-03 23:28:06'),
(14, 10, 6, 0, 0, 0, 100, 10, 4, NULL, NULL, 'Finalizada', '2026-12-03 23:36:57', '2026-12-03 23:39:15'),
(15, 10, 6, 0, 0, 0, 10, 1, 3, NULL, NULL, 'Finalizada', '2026-12-04 09:11:50', '2026-12-04 09:12:47'),
(16, 10, 6, 0, 0, 0, 0, 0, 3, NULL, NULL, 'Finalizada', '2026-12-07 08:10:15', '2026-12-07 08:11:01'),
(17, 10, 6, 0, 0, 0, 10, 1, 3, NULL, NULL, 'Finalizada', '2026-12-07 08:17:25', '2026-12-07 08:18:25'),
(18, 10, 6, 0, 0, 0, 70, 7, 4, NULL, NULL, 'Finalizada', '2026-12-07 08:20:25', '2026-12-07 08:22:37');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `aventura_preguntas_usadas`
--

CREATE TABLE `aventura_preguntas_usadas` (
  `id` int(11) NOT NULL,
  `id_partida_aventura` int(11) NOT NULL,
  `id_pregunta` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `aventura_preguntas_usadas`
--

INSERT INTO `aventura_preguntas_usadas` (`id`, `id_partida_aventura`, `id_pregunta`) VALUES
(3, 8, 54),
(1, 8, 148),
(2, 8, 178),
(6, 9, 96),
(5, 9, 165),
(4, 9, 259),
(7, 10, 127),
(8, 10, 128),
(9, 10, 232),
(12, 11, 80),
(10, 11, 132),
(11, 11, 298),
(13, 12, 38),
(14, 12, 212),
(15, 12, 292),
(18, 13, 22),
(17, 13, 137),
(16, 13, 153),
(28, 14, 15),
(19, 14, 51),
(24, 14, 82),
(25, 14, 133),
(32, 14, 157),
(23, 14, 197),
(22, 14, 200),
(29, 14, 226),
(27, 14, 228),
(26, 14, 275),
(21, 14, 295),
(20, 14, 311),
(31, 14, 327),
(30, 14, 394),
(34, 15, 25),
(33, 15, 99),
(35, 15, 212),
(36, 15, 338),
(37, 16, 213),
(38, 16, 247),
(39, 16, 260),
(41, 17, 115),
(43, 17, 213),
(42, 17, 326),
(40, 17, 389),
(48, 18, 1),
(51, 18, 64),
(44, 18, 73),
(54, 18, 124),
(45, 18, 139),
(52, 18, 143),
(49, 18, 187),
(47, 18, 306),
(50, 18, 312),
(46, 18, 313),
(53, 18, 350);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `aventura_respuestas`
--

CREATE TABLE `aventura_respuestas` (
  `id_respuesta_aventura` int(11) NOT NULL,
  `id_partida_aventura` int(11) NOT NULL,
  `id_pregunta` int(11) NOT NULL,
  `id_opcion` int(11) DEFAULT NULL,
  `es_correcta` tinyint(4) NOT NULL DEFAULT 0,
  `tipo` enum('respuesta','tiempo') NOT NULL DEFAULT 'respuesta',
  `fecha` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `aventura_respuestas`
--

INSERT INTO `aventura_respuestas` (`id_respuesta_aventura`, `id_partida_aventura`, `id_pregunta`, `id_opcion`, `es_correcta`, `tipo`, `fecha`) VALUES
(1, 8, 148, NULL, 0, 'tiempo', '2026-12-03 23:21:26'),
(2, 8, 178, NULL, 0, 'tiempo', '2026-12-03 23:21:27'),
(3, 8, 54, NULL, 0, 'tiempo', '2026-12-03 23:21:28'),
(4, 9, 259, NULL, 0, 'tiempo', '2026-12-03 23:21:31'),
(5, 9, 165, NULL, 0, 'tiempo', '2026-12-03 23:21:32'),
(6, 9, 96, NULL, 0, 'tiempo', '2026-12-03 23:21:33'),
(7, 10, 127, NULL, 0, 'tiempo', '2026-12-03 23:21:41'),
(8, 10, 128, NULL, 0, 'tiempo', '2026-12-03 23:21:42'),
(9, 10, 232, NULL, 0, 'tiempo', '2026-12-03 23:21:43'),
(10, 11, 132, NULL, 0, 'tiempo', '2026-12-03 23:21:46'),
(11, 11, 298, NULL, 0, 'tiempo', '2026-12-03 23:21:47'),
(12, 11, 80, NULL, 0, 'tiempo', '2026-12-03 23:21:48'),
(13, 12, 38, 152, 0, 'respuesta', '2026-12-03 23:25:11'),
(14, 12, 212, NULL, 0, 'tiempo', '2026-12-03 23:25:32'),
(15, 12, 292, NULL, 0, 'tiempo', '2026-12-03 23:25:53'),
(16, 13, 153, NULL, 0, 'tiempo', '2026-12-03 23:27:40'),
(17, 13, 137, NULL, 0, 'tiempo', '2026-12-03 23:28:00'),
(18, 13, 22, 87, 0, 'respuesta', '2026-12-03 23:28:06'),
(19, 14, 51, 204, 1, 'respuesta', '2026-12-03 23:37:09'),
(20, 14, 311, 1228, 1, 'respuesta', '2026-12-03 23:37:21'),
(21, 14, 295, 1165, 1, 'respuesta', '2026-12-03 23:37:32'),
(22, 14, 200, 784, 1, 'respuesta', '2026-12-03 23:37:44'),
(23, 14, 197, 771, 1, 'respuesta', '2026-12-03 23:37:57'),
(24, 14, 82, 316, 0, 'respuesta', '2026-12-03 23:38:05'),
(25, 14, 133, 516, 1, 'respuesta', '2026-12-03 23:38:13'),
(26, 14, 275, 1083, 1, 'respuesta', '2026-12-03 23:38:22'),
(27, 14, 228, 897, 0, 'respuesta', '2026-12-03 23:38:30'),
(28, 14, 15, 59, 1, 'respuesta', '2026-12-03 23:38:43'),
(29, 14, 226, 887, 0, 'respuesta', '2026-12-03 23:38:50'),
(30, 14, 394, 1558, 1, 'respuesta', '2026-12-03 23:38:57'),
(31, 14, 327, 1293, 1, 'respuesta', '2026-12-03 23:39:02'),
(32, 14, 157, 612, 0, 'respuesta', '2026-12-03 23:39:15'),
(33, 15, 99, 381, 1, 'respuesta', '2026-12-04 09:12:02'),
(34, 15, 25, 97, 0, 'respuesta', '2026-12-04 09:12:18'),
(35, 15, 212, 830, 0, 'respuesta', '2026-12-04 09:12:27'),
(36, 15, 338, NULL, 0, 'tiempo', '2026-12-04 09:12:47'),
(37, 16, 213, 836, 0, 'respuesta', '2026-12-07 08:10:19'),
(38, 16, 247, NULL, 0, 'tiempo', '2026-12-07 08:10:40'),
(39, 16, 260, NULL, 0, 'tiempo', '2026-12-07 08:11:01'),
(40, 17, 389, 1540, 0, 'respuesta', '2026-12-07 08:17:35'),
(41, 17, 115, 444, 1, 'respuesta', '2026-12-07 08:17:44'),
(42, 17, 326, NULL, 0, 'tiempo', '2026-12-07 08:18:04'),
(43, 17, 213, NULL, 0, 'tiempo', '2026-12-07 08:18:25'),
(44, 18, 73, 286, 1, 'respuesta', '2026-12-07 08:20:38'),
(45, 18, 139, NULL, 0, 'tiempo', '2026-12-07 08:20:58'),
(46, 18, 313, 1234, 1, 'respuesta', '2026-12-07 08:21:08'),
(47, 18, 306, 1208, 1, 'respuesta', '2026-12-07 08:21:21'),
(48, 18, 1, 4, 1, 'respuesta', '2026-12-07 08:21:29'),
(49, 18, 187, 733, 0, 'respuesta', '2026-12-07 08:21:42'),
(50, 18, 312, 1231, 1, 'respuesta', '2026-12-07 08:21:53'),
(51, 18, 64, 252, 0, 'respuesta', '2026-12-07 08:22:06'),
(52, 18, 143, 555, 1, 'respuesta', '2026-12-07 08:22:15'),
(53, 18, 350, 1384, 1, 'respuesta', '2026-12-07 08:22:28'),
(54, 18, 124, 478, 0, 'respuesta', '2026-12-07 08:22:37');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cuestionarios`
--

CREATE TABLE `cuestionarios` (
  `id_cuestionario` int(11) NOT NULL,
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
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cuestionarios`
--

INSERT INTO `cuestionarios` (`id_cuestionario`, `id_docente`, `id_area`, `id_grado`, `id_seccion`, `titulo`, `modalidad`, `cantidad_preguntas`, `dificultad`, `tiempo_minutos`, `estado`, `fecha_creacion`) VALUES
(1, 9, 9, 6, 16, 'examen 2', 'MIXTO', 5, 'Todas', 1, 'Activo', '2026-12-07 13:23:56');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cuestionario_preguntas`
--

CREATE TABLE `cuestionario_preguntas` (
  `id_cuestionario` int(11) NOT NULL,
  `id_pregunta` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cuestionario_preguntas`
--

INSERT INTO `cuestionario_preguntas` (`id_cuestionario`, `id_pregunta`) VALUES
(1, 1),
(1, 4),
(1, 5),
(1, 7),
(1, 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estudiantes_logros`
--

CREATE TABLE `estudiantes_logros` (
  `id` int(11) NOT NULL,
  `id_estudiante` int(11) NOT NULL,
  `id_logro` int(11) NOT NULL,
  `fecha_obtencion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `grados`
--

CREATE TABLE `grados` (
  `id_grado` int(11) NOT NULL,
  `nivel` varchar(20) NOT NULL DEFAULT 'Secundaria',
  `numero` tinyint(4) NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `grados`
--

INSERT INTO `grados` (`id_grado`, `nivel`, `numero`, `nombre`) VALUES
(6, 'Secundaria', 1, '1.º de secundaria'),
(7, 'Secundaria', 2, '2.º de secundaria'),
(8, 'Secundaria', 3, '3.º de secundaria'),
(9, 'Secundaria', 4, '4.º de secundaria'),
(10, 'Secundaria', 5, '5.º de secundaria');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `juegos`
--

CREATE TABLE `juegos` (
  `id_juego` int(11) NOT NULL,
  `id_area` int(11) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `instrucciones` text DEFAULT NULL,
  `estado` enum('Activo','Inactivo') DEFAULT 'Activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `juegos`
--

INSERT INTO `juegos` (`id_juego`, `id_area`, `nombre`, `descripcion`, `instrucciones`, `estado`) VALUES
(16, 16, 'Desafío de Arte y Cultura', 'Juego didáctico del área Arte y Cultura', 'Responde las preguntas para avanzar y acumular puntos.', 'Activo'),
(17, 11, 'Desafío de Ciencia y Tecnología', 'Juego didáctico del área Ciencia y Tecnología', 'Responde las preguntas para avanzar y acumular puntos.', 'Activo'),
(18, 12, 'Desafío de Ciencias Sociales', 'Juego didáctico del área Ciencias Sociales', 'Responde las preguntas para avanzar y acumular puntos.', 'Activo'),
(19, 10, 'Desafío de Comunicación', 'Juego didáctico del área Comunicación', 'Responde las preguntas para avanzar y acumular puntos.', 'Activo'),
(20, 15, 'Desafío de Educación Física', 'Juego didáctico del área Educación Física', 'Responde las preguntas para avanzar y acumular puntos.', 'Activo'),
(21, 14, 'Desafío de Educación para el Trabajo', 'Juego didáctico del área Educación para el Trabajo', 'Responde las preguntas para avanzar y acumular puntos.', 'Activo'),
(22, 13, 'Desafío de Inglés', 'Juego didáctico del área Inglés', 'Responde las preguntas para avanzar y acumular puntos.', 'Activo'),
(23, 9, 'Desafío de Matemática', 'Juego didáctico del área Matemática', 'Responde las preguntas para avanzar y acumular puntos.', 'Activo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `logros`
--

CREATE TABLE `logros` (
  `id_logro` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `puntos` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `logros`
--

INSERT INTO `logros` (`id_logro`, `nombre`, `descripcion`, `puntos`) VALUES
(5, 'Primeros pasos', 'Completa tu primera partida.', 10),
(6, 'Mente brillante', 'Consigue 10 respuestas correctas.', 50),
(7, 'Imparable', 'Consigue 25 respuestas correctas.', 100),
(8, 'Héroe del conocimiento', 'Completa una aventura.', 25);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `opciones`
--

CREATE TABLE `opciones` (
  `id_opcion` int(11) NOT NULL,
  `id_pregunta` int(11) NOT NULL,
  `texto_opcion` text NOT NULL,
  `es_correcta` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `opciones`
--

INSERT INTO `opciones` (`id_opcion`, `id_pregunta`, `texto_opcion`, `es_correcta`) VALUES
(1, 1, '35', 0),
(2, 1, '46', 0),
(3, 1, '55', 0),
(4, 1, '45', 1),
(5, 2, '72', 0),
(6, 2, '69', 0),
(7, 2, '63', 1),
(8, 2, '56', 0),
(9, 3, '20', 0),
(10, 3, '18', 1),
(11, 3, '12', 0),
(12, 3, '42', 0),
(13, 4, '2/4', 1),
(14, 4, '1/3', 0),
(15, 4, '3/5', 0),
(16, 4, '2/3', 0),
(17, 5, '13 cm²', 0),
(18, 5, '26 cm²', 0),
(19, 5, '80 cm²', 0),
(20, 5, '40 cm²', 1),
(21, 6, '40', 0),
(22, 6, '75', 0),
(23, 6, '50', 1),
(24, 6, '25', 0),
(25, 7, '16', 0),
(26, 7, '12', 1),
(27, 7, '10', 0),
(28, 7, '14', 0),
(29, 8, '180°', 1),
(30, 8, '90°', 0),
(31, 8, '270°', 0),
(32, 8, '360°', 0),
(33, 9, 'S/ 6', 0),
(34, 9, 'S/ 10', 0),
(35, 9, 'S/ 18', 0),
(36, 9, 'S/ 8', 1),
(37, 10, '7', 0),
(38, 10, '18', 0),
(39, 10, '6', 1),
(40, 10, '5', 0),
(41, 11, '46', 0),
(42, 11, '55', 0),
(43, 11, '45', 1),
(44, 11, '35', 0),
(45, 12, '69', 0),
(46, 12, '63', 1),
(47, 12, '56', 0),
(48, 12, '72', 0),
(49, 13, '18', 1),
(50, 13, '12', 0),
(51, 13, '42', 0),
(52, 13, '20', 0),
(53, 14, '1/3', 0),
(54, 14, '3/5', 0),
(55, 14, '2/3', 0),
(56, 14, '2/4', 1),
(57, 15, '26 cm²', 0),
(58, 15, '80 cm²', 0),
(59, 15, '40 cm²', 1),
(60, 15, '13 cm²', 0),
(61, 16, '75', 0),
(62, 16, '50', 1),
(63, 16, '25', 0),
(64, 16, '40', 0),
(65, 17, '12', 1),
(66, 17, '10', 0),
(67, 17, '14', 0),
(68, 17, '16', 0),
(69, 18, '90°', 0),
(70, 18, '270°', 0),
(71, 18, '360°', 0),
(72, 18, '180°', 1),
(73, 19, 'S/ 10', 0),
(74, 19, 'S/ 18', 0),
(75, 19, 'S/ 8', 1),
(76, 19, 'S/ 6', 0),
(77, 20, '18', 0),
(78, 20, '6', 1),
(79, 20, '5', 0),
(80, 20, '7', 0),
(81, 21, '55', 0),
(82, 21, '45', 1),
(83, 21, '35', 0),
(84, 21, '46', 0),
(85, 22, '63', 1),
(86, 22, '56', 0),
(87, 22, '72', 0),
(88, 22, '69', 0),
(89, 23, '12', 0),
(90, 23, '42', 0),
(91, 23, '20', 0),
(92, 23, '18', 1),
(93, 24, '3/5', 0),
(94, 24, '2/3', 0),
(95, 24, '2/4', 1),
(96, 24, '1/3', 0),
(97, 25, '80 cm²', 0),
(98, 25, '40 cm²', 1),
(99, 25, '13 cm²', 0),
(100, 25, '26 cm²', 0),
(101, 26, '50', 1),
(102, 26, '25', 0),
(103, 26, '40', 0),
(104, 26, '75', 0),
(105, 27, '10', 0),
(106, 27, '14', 0),
(107, 27, '16', 0),
(108, 27, '12', 1),
(109, 28, '270°', 0),
(110, 28, '360°', 0),
(111, 28, '180°', 1),
(112, 28, '90°', 0),
(113, 29, 'S/ 18', 0),
(114, 29, 'S/ 8', 1),
(115, 29, 'S/ 6', 0),
(116, 29, 'S/ 10', 0),
(117, 30, '6', 1),
(118, 30, '5', 0),
(119, 30, '7', 0),
(120, 30, '18', 0),
(121, 31, '45', 1),
(122, 31, '35', 0),
(123, 31, '46', 0),
(124, 31, '55', 0),
(125, 32, '56', 0),
(126, 32, '72', 0),
(127, 32, '69', 0),
(128, 32, '63', 1),
(129, 33, '42', 0),
(130, 33, '20', 0),
(131, 33, '18', 1),
(132, 33, '12', 0),
(133, 34, '2/3', 0),
(134, 34, '2/4', 1),
(135, 34, '1/3', 0),
(136, 34, '3/5', 0),
(137, 35, '40 cm²', 1),
(138, 35, '13 cm²', 0),
(139, 35, '26 cm²', 0),
(140, 35, '80 cm²', 0),
(141, 36, '25', 0),
(142, 36, '40', 0),
(143, 36, '75', 0),
(144, 36, '50', 1),
(145, 37, '14', 0),
(146, 37, '16', 0),
(147, 37, '12', 1),
(148, 37, '10', 0),
(149, 38, '360°', 0),
(150, 38, '180°', 1),
(151, 38, '90°', 0),
(152, 38, '270°', 0),
(153, 39, 'S/ 8', 1),
(154, 39, 'S/ 6', 0),
(155, 39, 'S/ 10', 0),
(156, 39, 'S/ 18', 0),
(157, 40, '5', 0),
(158, 40, '7', 0),
(159, 40, '18', 0),
(160, 40, '6', 1),
(161, 41, '35', 0),
(162, 41, '46', 0),
(163, 41, '55', 0),
(164, 41, '45', 1),
(165, 42, '72', 0),
(166, 42, '69', 0),
(167, 42, '63', 1),
(168, 42, '56', 0),
(169, 43, '20', 0),
(170, 43, '18', 1),
(171, 43, '12', 0),
(172, 43, '42', 0),
(173, 44, '2/4', 1),
(174, 44, '1/3', 0),
(175, 44, '3/5', 0),
(176, 44, '2/3', 0),
(177, 45, '13 cm²', 0),
(178, 45, '26 cm²', 0),
(179, 45, '80 cm²', 0),
(180, 45, '40 cm²', 1),
(181, 46, '40', 0),
(182, 46, '75', 0),
(183, 46, '50', 1),
(184, 46, '25', 0),
(185, 47, '16', 0),
(186, 47, '12', 1),
(187, 47, '10', 0),
(188, 47, '14', 0),
(189, 48, '180°', 1),
(190, 48, '90°', 0),
(191, 48, '270°', 0),
(192, 48, '360°', 0),
(193, 49, 'S/ 6', 0),
(194, 49, 'S/ 10', 0),
(195, 49, 'S/ 18', 0),
(196, 49, 'S/ 8', 1),
(197, 50, '7', 0),
(198, 50, '18', 0),
(199, 50, '6', 1),
(200, 50, '5', 0),
(201, 51, 'leen', 0),
(202, 51, 'un libro', 0),
(203, 51, 'un', 0),
(204, 51, 'Los estudiantes', 1),
(205, 52, 'Enojado', 0),
(206, 52, 'Cansado', 0),
(207, 52, 'Feliz', 1),
(208, 52, 'Triste', 0),
(209, 53, 'Dos puntos (:)', 0),
(210, 53, 'Signo de interrogación (?)', 1),
(211, 53, 'Punto (.)', 0),
(212, 53, 'Coma (,)', 0),
(213, 54, 'Montaña', 1),
(214, 54, 'Correr', 0),
(215, 54, 'Rápidamente', 0),
(216, 54, 'Hermoso', 0),
(217, 55, 'Narrativo', 0),
(218, 55, 'Descriptivo', 0),
(219, 55, 'Instructivo', 0),
(220, 55, 'Argumentativo', 1),
(221, 56, 'Solidario', 0),
(222, 56, 'Altruista', 0),
(223, 56, 'Egoísta', 1),
(224, 56, 'Amable', 0),
(225, 57, 'Arból', 0),
(226, 58, 'La oración temática', 1),
(227, 58, 'La firma', 0),
(228, 58, 'El título únicamente', 0),
(229, 58, 'La bibliografía', 0),
(230, 59, 'Dar instrucciones', 0),
(231, 59, 'Expresar una receta', 0),
(232, 59, 'Contar una ficción', 0),
(233, 59, 'Informar sobre un hecho', 1),
(234, 60, 'Finalmente', 0),
(235, 60, 'Aunque', 0),
(236, 60, 'Porque', 1),
(237, 60, 'Sin embargo', 0),
(238, 61, 'un libro', 0),
(239, 61, 'un', 0),
(240, 61, 'Los estudiantes', 1),
(241, 61, 'leen', 0),
(242, 62, 'Cansado', 0),
(243, 62, 'Feliz', 1),
(244, 62, 'Triste', 0),
(245, 62, 'Enojado', 0),
(246, 63, 'Signo de interrogación (?)', 1),
(247, 63, 'Punto (.)', 0),
(248, 63, 'Coma (,)', 0),
(249, 63, 'Dos puntos (:)', 0),
(250, 64, 'Correr', 0),
(251, 64, 'Rápidamente', 0),
(252, 64, 'Hermoso', 0),
(253, 64, 'Montaña', 1),
(254, 65, 'Descriptivo', 0),
(255, 65, 'Instructivo', 0),
(256, 65, 'Argumentativo', 1),
(257, 65, 'Narrativo', 0),
(258, 66, 'Altruista', 0),
(259, 66, 'Egoísta', 1),
(260, 66, 'Amable', 0),
(261, 66, 'Solidario', 0),
(262, 67, 'Árbol', 1),
(263, 68, 'La firma', 0),
(264, 68, 'El título únicamente', 0),
(265, 68, 'La bibliografía', 0),
(266, 68, 'La oración temática', 1),
(267, 69, 'Expresar una receta', 0),
(268, 69, 'Contar una ficción', 0),
(269, 69, 'Informar sobre un hecho', 1),
(270, 69, 'Dar instrucciones', 0),
(271, 70, 'Aunque', 0),
(272, 70, 'Porque', 1),
(273, 70, 'Sin embargo', 0),
(274, 70, 'Finalmente', 0),
(275, 71, 'un', 0),
(276, 71, 'Los estudiantes', 1),
(277, 71, 'leen', 0),
(278, 71, 'un libro', 0),
(279, 72, 'Feliz', 1),
(280, 72, 'Triste', 0),
(281, 72, 'Enojado', 0),
(282, 72, 'Cansado', 0),
(283, 73, 'Punto (.)', 0),
(284, 73, 'Coma (,)', 0),
(285, 73, 'Dos puntos (:)', 0),
(286, 73, 'Signo de interrogación (?)', 1),
(287, 74, 'Rápidamente', 0),
(288, 74, 'Hermoso', 0),
(289, 74, 'Montaña', 1),
(290, 74, 'Correr', 0),
(291, 75, 'Instructivo', 0),
(292, 75, 'Argumentativo', 1),
(293, 75, 'Narrativo', 0),
(294, 75, 'Descriptivo', 0),
(295, 76, 'Egoísta', 1),
(296, 76, 'Amable', 0),
(297, 76, 'Solidario', 0),
(298, 76, 'Altruista', 0),
(299, 77, 'Arbol', 0),
(300, 78, 'El título únicamente', 0),
(301, 78, 'La bibliografía', 0),
(302, 78, 'La oración temática', 1),
(303, 78, 'La firma', 0),
(304, 79, 'Contar una ficción', 0),
(305, 79, 'Informar sobre un hecho', 1),
(306, 79, 'Dar instrucciones', 0),
(307, 79, 'Expresar una receta', 0),
(308, 80, 'Porque', 1),
(309, 80, 'Sin embargo', 0),
(310, 80, 'Finalmente', 0),
(311, 80, 'Aunque', 0),
(312, 81, 'Los estudiantes', 1),
(313, 81, 'leen', 0),
(314, 81, 'un libro', 0),
(315, 81, 'un', 0),
(316, 82, 'Triste', 0),
(317, 82, 'Enojado', 0),
(318, 82, 'Cansado', 0),
(319, 82, 'Feliz', 1),
(320, 83, 'Coma (,)', 0),
(321, 83, 'Dos puntos (:)', 0),
(322, 83, 'Signo de interrogación (?)', 1),
(323, 83, 'Punto (.)', 0),
(324, 84, 'Hermoso', 0),
(325, 84, 'Montaña', 1),
(326, 84, 'Correr', 0),
(327, 84, 'Rápidamente', 0),
(328, 85, 'Argumentativo', 1),
(329, 85, 'Narrativo', 0),
(330, 85, 'Descriptivo', 0),
(331, 85, 'Instructivo', 0),
(332, 86, 'Amable', 0),
(333, 86, 'Solidario', 0),
(334, 86, 'Altruista', 0),
(335, 86, 'Egoísta', 1),
(336, 87, 'Arból', 0),
(337, 88, 'La bibliografía', 0),
(338, 88, 'La oración temática', 1),
(339, 88, 'La firma', 0),
(340, 88, 'El título únicamente', 0),
(341, 89, 'Informar sobre un hecho', 1),
(342, 89, 'Dar instrucciones', 0),
(343, 89, 'Expresar una receta', 0),
(344, 89, 'Contar una ficción', 0),
(345, 90, 'Sin embargo', 0),
(346, 90, 'Finalmente', 0),
(347, 90, 'Aunque', 0),
(348, 90, 'Porque', 1),
(349, 91, 'leen', 0),
(350, 91, 'un libro', 0),
(351, 91, 'un', 0),
(352, 91, 'Los estudiantes', 1),
(353, 92, 'Enojado', 0),
(354, 92, 'Cansado', 0),
(355, 92, 'Feliz', 1),
(356, 92, 'Triste', 0),
(357, 93, 'Dos puntos (:)', 0),
(358, 93, 'Signo de interrogación (?)', 1),
(359, 93, 'Punto (.)', 0),
(360, 93, 'Coma (,)', 0),
(361, 94, 'Montaña', 1),
(362, 94, 'Correr', 0),
(363, 94, 'Rápidamente', 0),
(364, 94, 'Hermoso', 0),
(365, 95, 'Narrativo', 0),
(366, 95, 'Descriptivo', 0),
(367, 95, 'Instructivo', 0),
(368, 95, 'Argumentativo', 1),
(369, 96, 'Solidario', 0),
(370, 96, 'Altruista', 0),
(371, 96, 'Egoísta', 1),
(372, 96, 'Amable', 0),
(373, 97, 'Arból', 0),
(374, 98, 'La oración temática', 1),
(375, 98, 'La firma', 0),
(376, 98, 'El título únicamente', 0),
(377, 98, 'La bibliografía', 0),
(378, 99, 'Dar instrucciones', 0),
(379, 99, 'Expresar una receta', 0),
(380, 99, 'Contar una ficción', 0),
(381, 99, 'Informar sobre un hecho', 1),
(382, 100, 'Finalmente', 0),
(383, 100, 'Aunque', 0),
(384, 100, 'Porque', 1),
(385, 100, 'Sin embargo', 0),
(386, 101, 'El pulmón', 0),
(387, 101, 'El estómago', 0),
(388, 101, 'El riñón', 0),
(389, 101, 'El corazón', 1),
(390, 102, 'Nitrógeno', 0),
(391, 102, 'Hidrógeno', 0),
(392, 102, 'Dióxido de carbono', 1),
(393, 102, 'Oxígeno', 0),
(394, 103, 'El sistema', 0),
(395, 103, 'La célula', 1),
(396, 103, 'El tejido', 0),
(397, 103, 'El órgano', 0),
(398, 104, '100 °C', 1),
(399, 104, '0 °C', 0),
(400, 104, '50 °C', 0),
(401, 104, '150 °C', 0),
(402, 105, 'Venus', 0),
(403, 105, 'Júpiter', 0),
(404, 105, 'Mercurio', 0),
(405, 105, 'Marte', 1),
(406, 106, 'El magnetismo', 0),
(407, 106, 'La electricidad', 0),
(408, 106, 'La gravedad', 1),
(409, 106, 'La fricción', 0),
(410, 107, 'Sistema óseo', 0),
(411, 107, 'Sistema nervioso', 1),
(412, 107, 'Sistema digestivo', 0),
(413, 107, 'Sistema respiratorio', 0),
(414, 108, 'La energía solar', 1),
(415, 108, 'El carbón mineral', 0),
(416, 108, 'El petróleo', 0),
(417, 108, 'El gas natural', 0),
(418, 109, 'Evaporación', 0),
(419, 109, 'Condensación', 0),
(420, 109, 'Sublimación inversa', 0),
(421, 109, 'Fusión', 1),
(422, 110, 'Agua', 0),
(423, 110, 'Almidón', 0),
(424, 110, 'ADN', 1),
(425, 110, 'Glucosa', 0),
(426, 111, 'El estómago', 0),
(427, 111, 'El riñón', 0),
(428, 111, 'El corazón', 1),
(429, 111, 'El pulmón', 0),
(430, 112, 'Hidrógeno', 0),
(431, 112, 'Dióxido de carbono', 1),
(432, 112, 'Oxígeno', 0),
(433, 112, 'Nitrógeno', 0),
(434, 113, 'La célula', 1),
(435, 113, 'El tejido', 0),
(436, 113, 'El órgano', 0),
(437, 113, 'El sistema', 0),
(438, 114, '0 °C', 0),
(439, 114, '50 °C', 0),
(440, 114, '150 °C', 0),
(441, 114, '100 °C', 1),
(442, 115, 'Júpiter', 0),
(443, 115, 'Mercurio', 0),
(444, 115, 'Marte', 1),
(445, 115, 'Venus', 0),
(446, 116, 'La electricidad', 0),
(447, 116, 'La gravedad', 1),
(448, 116, 'La fricción', 0),
(449, 116, 'El magnetismo', 0),
(450, 117, 'Sistema nervioso', 1),
(451, 117, 'Sistema digestivo', 0),
(452, 117, 'Sistema respiratorio', 0),
(453, 117, 'Sistema óseo', 0),
(454, 118, 'El carbón mineral', 0),
(455, 118, 'El petróleo', 0),
(456, 118, 'El gas natural', 0),
(457, 118, 'La energía solar', 1),
(458, 119, 'Condensación', 0),
(459, 119, 'Sublimación inversa', 0),
(460, 119, 'Fusión', 1),
(461, 119, 'Evaporación', 0),
(462, 120, 'Almidón', 0),
(463, 120, 'ADN', 1),
(464, 120, 'Glucosa', 0),
(465, 120, 'Agua', 0),
(466, 121, 'El riñón', 0),
(467, 121, 'El corazón', 1),
(468, 121, 'El pulmón', 0),
(469, 121, 'El estómago', 0),
(470, 122, 'Dióxido de carbono', 1),
(471, 122, 'Oxígeno', 0),
(472, 122, 'Nitrógeno', 0),
(473, 122, 'Hidrógeno', 0),
(474, 123, 'El tejido', 0),
(475, 123, 'El órgano', 0),
(476, 123, 'El sistema', 0),
(477, 123, 'La célula', 1),
(478, 124, '50 °C', 0),
(479, 124, '150 °C', 0),
(480, 124, '100 °C', 1),
(481, 124, '0 °C', 0),
(482, 125, 'Mercurio', 0),
(483, 125, 'Marte', 1),
(484, 125, 'Venus', 0),
(485, 125, 'Júpiter', 0),
(486, 126, 'La gravedad', 1),
(487, 126, 'La fricción', 0),
(488, 126, 'El magnetismo', 0),
(489, 126, 'La electricidad', 0),
(490, 127, 'Sistema digestivo', 0),
(491, 127, 'Sistema respiratorio', 0),
(492, 127, 'Sistema óseo', 0),
(493, 127, 'Sistema nervioso', 1),
(494, 128, 'El petróleo', 0),
(495, 128, 'El gas natural', 0),
(496, 128, 'La energía solar', 1),
(497, 128, 'El carbón mineral', 0),
(498, 129, 'Sublimación inversa', 0),
(499, 129, 'Fusión', 1),
(500, 129, 'Evaporación', 0),
(501, 129, 'Condensación', 0),
(502, 130, 'ADN', 1),
(503, 130, 'Glucosa', 0),
(504, 130, 'Agua', 0),
(505, 130, 'Almidón', 0),
(506, 131, 'El corazón', 1),
(507, 131, 'El pulmón', 0),
(508, 131, 'El estómago', 0),
(509, 131, 'El riñón', 0),
(510, 132, 'Oxígeno', 0),
(511, 132, 'Nitrógeno', 0),
(512, 132, 'Hidrógeno', 0),
(513, 132, 'Dióxido de carbono', 1),
(514, 133, 'El órgano', 0),
(515, 133, 'El sistema', 0),
(516, 133, 'La célula', 1),
(517, 133, 'El tejido', 0),
(518, 134, '150 °C', 0),
(519, 134, '100 °C', 1),
(520, 134, '0 °C', 0),
(521, 134, '50 °C', 0),
(522, 135, 'Marte', 1),
(523, 135, 'Venus', 0),
(524, 135, 'Júpiter', 0),
(525, 135, 'Mercurio', 0),
(526, 136, 'La fricción', 0),
(527, 136, 'El magnetismo', 0),
(528, 136, 'La electricidad', 0),
(529, 136, 'La gravedad', 1),
(530, 137, 'Sistema respiratorio', 0),
(531, 137, 'Sistema óseo', 0),
(532, 137, 'Sistema nervioso', 1),
(533, 137, 'Sistema digestivo', 0),
(534, 138, 'El gas natural', 0),
(535, 138, 'La energía solar', 1),
(536, 138, 'El carbón mineral', 0),
(537, 138, 'El petróleo', 0),
(538, 139, 'Fusión', 1),
(539, 139, 'Evaporación', 0),
(540, 139, 'Condensación', 0),
(541, 139, 'Sublimación inversa', 0),
(542, 140, 'Glucosa', 0),
(543, 140, 'Agua', 0),
(544, 140, 'Almidón', 0),
(545, 140, 'ADN', 1),
(546, 141, 'El pulmón', 0),
(547, 141, 'El estómago', 0),
(548, 141, 'El riñón', 0),
(549, 141, 'El corazón', 1),
(550, 142, 'Nitrógeno', 0),
(551, 142, 'Hidrógeno', 0),
(552, 142, 'Dióxido de carbono', 1),
(553, 142, 'Oxígeno', 0),
(554, 143, 'El sistema', 0),
(555, 143, 'La célula', 1),
(556, 143, 'El tejido', 0),
(557, 143, 'El órgano', 0),
(558, 144, '100 °C', 1),
(559, 144, '0 °C', 0),
(560, 144, '50 °C', 0),
(561, 144, '150 °C', 0),
(562, 145, 'Venus', 0),
(563, 145, 'Júpiter', 0),
(564, 145, 'Mercurio', 0),
(565, 145, 'Marte', 1),
(566, 146, 'El magnetismo', 0),
(567, 146, 'La electricidad', 0),
(568, 146, 'La gravedad', 1),
(569, 146, 'La fricción', 0),
(570, 147, 'Sistema óseo', 0),
(571, 147, 'Sistema nervioso', 1),
(572, 147, 'Sistema digestivo', 0),
(573, 147, 'Sistema respiratorio', 0),
(574, 148, 'La energía solar', 1),
(575, 148, 'El carbón mineral', 0),
(576, 148, 'El petróleo', 0),
(577, 148, 'El gas natural', 0),
(578, 149, 'Evaporación', 0),
(579, 149, 'Condensación', 0),
(580, 149, 'Sublimación inversa', 0),
(581, 149, 'Fusión', 1),
(582, 150, 'Agua', 0),
(583, 150, 'Almidón', 0),
(584, 150, 'ADN', 1),
(585, 150, 'Glucosa', 0),
(586, 151, 'Cusco', 0),
(587, 151, 'Arequipa', 0),
(588, 151, 'Trujillo', 0),
(589, 151, 'Lima', 1),
(590, 152, 'Asia', 0),
(591, 152, 'África', 0),
(592, 152, 'América del Sur', 1),
(593, 152, 'Europa', 0),
(594, 153, 'La romana', 0),
(595, 153, 'La civilización inca', 1),
(596, 153, 'La maya', 0),
(597, 153, 'La azteca', 0),
(598, 154, 'Océano Pacífico', 1),
(599, 154, 'Océano Atlántico', 0),
(600, 154, 'Océano Índico', 0),
(601, 154, 'Océano Ártico', 0),
(602, 155, 'El código de tránsito', 0),
(603, 155, 'El padrón electoral', 0),
(604, 155, 'El calendario cívico', 0),
(605, 155, 'La Constitución Política', 1),
(606, 156, 'Pesca', 0),
(607, 156, 'Comercio', 0),
(608, 156, 'Agricultura', 1),
(609, 156, 'Minería', 0),
(610, 157, 'El círculo polar ártico', 0),
(611, 157, 'La línea ecuatorial', 1),
(612, 157, 'El meridiano de Greenwich', 0),
(613, 157, 'El trópico de Cáncer', 0),
(614, 158, '1821', 1),
(615, 158, '1810', 0),
(616, 158, '1824', 0),
(617, 158, '1830', 0),
(618, 159, 'Aprobar tratados internacionales', 0),
(619, 159, 'Dirigir las Fuerzas Armadas', 0),
(620, 159, 'Emitir moneda nacional', 0),
(621, 159, 'Gestionar servicios locales', 1),
(622, 160, 'Una novela', 0),
(623, 160, 'Una partitura', 0),
(624, 160, 'Un mapa', 1),
(625, 160, 'Un poema', 0),
(626, 161, 'Arequipa', 0),
(627, 161, 'Trujillo', 0),
(628, 161, 'Lima', 1),
(629, 161, 'Cusco', 0),
(630, 162, 'África', 0),
(631, 162, 'América del Sur', 1),
(632, 162, 'Europa', 0),
(633, 162, 'Asia', 0),
(634, 163, 'La civilización inca', 1),
(635, 163, 'La maya', 0),
(636, 163, 'La azteca', 0),
(637, 163, 'La romana', 0),
(638, 164, 'Océano Atlántico', 0),
(639, 164, 'Océano Índico', 0),
(640, 164, 'Océano Ártico', 0),
(641, 164, 'Océano Pacífico', 1),
(642, 165, 'El padrón electoral', 0),
(643, 165, 'El calendario cívico', 0),
(644, 165, 'La Constitución Política', 1),
(645, 165, 'El código de tránsito', 0),
(646, 166, 'Comercio', 0),
(647, 166, 'Agricultura', 1),
(648, 166, 'Minería', 0),
(649, 166, 'Pesca', 0),
(650, 167, 'La línea ecuatorial', 1),
(651, 167, 'El meridiano de Greenwich', 0),
(652, 167, 'El trópico de Cáncer', 0),
(653, 167, 'El círculo polar ártico', 0),
(654, 168, '1810', 0),
(655, 168, '1824', 0),
(656, 168, '1830', 0),
(657, 168, '1821', 1),
(658, 169, 'Dirigir las Fuerzas Armadas', 0),
(659, 169, 'Emitir moneda nacional', 0),
(660, 169, 'Gestionar servicios locales', 1),
(661, 169, 'Aprobar tratados internacionales', 0),
(662, 170, 'Una partitura', 0),
(663, 170, 'Un mapa', 1),
(664, 170, 'Un poema', 0),
(665, 170, 'Una novela', 0),
(666, 171, 'Trujillo', 0),
(667, 171, 'Lima', 1),
(668, 171, 'Cusco', 0),
(669, 171, 'Arequipa', 0),
(670, 172, 'América del Sur', 1),
(671, 172, 'Europa', 0),
(672, 172, 'Asia', 0),
(673, 172, 'África', 0),
(674, 173, 'La maya', 0),
(675, 173, 'La azteca', 0),
(676, 173, 'La romana', 0),
(677, 173, 'La civilización inca', 1),
(678, 174, 'Océano Índico', 0),
(679, 174, 'Océano Ártico', 0),
(680, 174, 'Océano Pacífico', 1),
(681, 174, 'Océano Atlántico', 0),
(682, 175, 'El calendario cívico', 0),
(683, 175, 'La Constitución Política', 1),
(684, 175, 'El código de tránsito', 0),
(685, 175, 'El padrón electoral', 0),
(686, 176, 'Agricultura', 1),
(687, 176, 'Minería', 0),
(688, 176, 'Pesca', 0),
(689, 176, 'Comercio', 0),
(690, 177, 'El meridiano de Greenwich', 0),
(691, 177, 'El trópico de Cáncer', 0),
(692, 177, 'El círculo polar ártico', 0),
(693, 177, 'La línea ecuatorial', 1),
(694, 178, '1824', 0),
(695, 178, '1830', 0),
(696, 178, '1821', 1),
(697, 178, '1810', 0),
(698, 179, 'Emitir moneda nacional', 0),
(699, 179, 'Gestionar servicios locales', 1),
(700, 179, 'Aprobar tratados internacionales', 0),
(701, 179, 'Dirigir las Fuerzas Armadas', 0),
(702, 180, 'Un mapa', 1),
(703, 180, 'Un poema', 0),
(704, 180, 'Una novela', 0),
(705, 180, 'Una partitura', 0),
(706, 181, 'Lima', 1),
(707, 181, 'Cusco', 0),
(708, 181, 'Arequipa', 0),
(709, 181, 'Trujillo', 0),
(710, 182, 'Europa', 0),
(711, 182, 'Asia', 0),
(712, 182, 'África', 0),
(713, 182, 'América del Sur', 1),
(714, 183, 'La azteca', 0),
(715, 183, 'La romana', 0),
(716, 183, 'La civilización inca', 1),
(717, 183, 'La maya', 0),
(718, 184, 'Océano Ártico', 0),
(719, 184, 'Océano Pacífico', 1),
(720, 184, 'Océano Atlántico', 0),
(721, 184, 'Océano Índico', 0),
(722, 185, 'La Constitución Política', 1),
(723, 185, 'El código de tránsito', 0),
(724, 185, 'El padrón electoral', 0),
(725, 185, 'El calendario cívico', 0),
(726, 186, 'Minería', 0),
(727, 186, 'Pesca', 0),
(728, 186, 'Comercio', 0),
(729, 186, 'Agricultura', 1),
(730, 187, 'El trópico de Cáncer', 0),
(731, 187, 'El círculo polar ártico', 0),
(732, 187, 'La línea ecuatorial', 1),
(733, 187, 'El meridiano de Greenwich', 0),
(734, 188, '1830', 0),
(735, 188, '1821', 1),
(736, 188, '1810', 0),
(737, 188, '1824', 0),
(738, 189, 'Gestionar servicios locales', 1),
(739, 189, 'Aprobar tratados internacionales', 0),
(740, 189, 'Dirigir las Fuerzas Armadas', 0),
(741, 189, 'Emitir moneda nacional', 0),
(742, 190, 'Un poema', 0),
(743, 190, 'Una novela', 0),
(744, 190, 'Una partitura', 0),
(745, 190, 'Un mapa', 1),
(746, 191, 'Cusco', 0),
(747, 191, 'Arequipa', 0),
(748, 191, 'Trujillo', 0),
(749, 191, 'Lima', 1),
(750, 192, 'Asia', 0),
(751, 192, 'África', 0),
(752, 192, 'América del Sur', 1),
(753, 192, 'Europa', 0),
(754, 193, 'La romana', 0),
(755, 193, 'La civilización inca', 1),
(756, 193, 'La maya', 0),
(757, 193, 'La azteca', 0),
(758, 194, 'Océano Pacífico', 1),
(759, 194, 'Océano Atlántico', 0),
(760, 194, 'Océano Índico', 0),
(761, 194, 'Océano Ártico', 0),
(762, 195, 'El código de tránsito', 0),
(763, 195, 'El padrón electoral', 0),
(764, 195, 'El calendario cívico', 0),
(765, 195, 'La Constitución Política', 1),
(766, 196, 'Pesca', 0),
(767, 196, 'Comercio', 0),
(768, 196, 'Agricultura', 1),
(769, 196, 'Minería', 0),
(770, 197, 'El círculo polar ártico', 0),
(771, 197, 'La línea ecuatorial', 1),
(772, 197, 'El meridiano de Greenwich', 0),
(773, 197, 'El trópico de Cáncer', 0),
(774, 198, '1821', 1),
(775, 198, '1810', 0),
(776, 198, '1824', 0),
(777, 198, '1830', 0),
(778, 199, 'Aprobar tratados internacionales', 0),
(779, 199, 'Dirigir las Fuerzas Armadas', 0),
(780, 199, 'Emitir moneda nacional', 0),
(781, 199, 'Gestionar servicios locales', 1),
(782, 200, 'Una novela', 0),
(783, 200, 'Una partitura', 0),
(784, 200, 'Un mapa', 1),
(785, 200, 'Un poema', 0),
(786, 201, 'Naranja', 0),
(787, 201, 'Plátano', 0),
(788, 201, 'Uva', 0),
(789, 201, 'Manzana', 1),
(790, 202, 'Childes', 0),
(791, 202, 'Childrens', 0),
(792, 202, 'Children', 1),
(793, 202, 'Childs', 0),
(794, 203, 'be', 0),
(795, 203, 'is', 1),
(796, 203, 'are', 0),
(797, 203, 'am', 0),
(798, 204, 'Cold', 1),
(799, 204, 'Warm', 0),
(800, 204, 'Big', 0),
(801, 204, 'Fast', 0),
(802, 205, 'Good night', 0),
(803, 205, 'Goodbye', 0),
(804, 205, 'Good afternoon', 0),
(805, 205, 'Good morning', 1),
(806, 206, 'Gone', 0),
(807, 206, 'Going', 0),
(808, 206, 'Went', 1),
(809, 206, 'Goed', 0),
(810, 207, 'Cocina', 0),
(811, 207, 'Biblioteca', 1),
(812, 207, 'Librería comercial', 0),
(813, 207, 'Laboratorio', 0),
(814, 208, 'are', 1),
(815, 208, 'is', 0),
(816, 208, 'am', 0),
(817, 208, 'be', 0),
(818, 209, 'Quickly', 0),
(819, 209, 'Run', 0),
(820, 209, 'Happiness', 0),
(821, 209, 'Beautiful', 1),
(822, 210, 'Hoy', 0),
(823, 210, 'Siempre', 0),
(824, 210, 'Ayer', 1),
(825, 210, 'Mañana', 0),
(826, 211, 'Plátano', 0),
(827, 211, 'Uva', 0),
(828, 211, 'Manzana', 1),
(829, 211, 'Naranja', 0),
(830, 212, 'Childrens', 0),
(831, 212, 'Children', 1),
(832, 212, 'Childs', 0),
(833, 212, 'Childes', 0),
(834, 213, 'is', 1),
(835, 213, 'are', 0),
(836, 213, 'am', 0),
(837, 213, 'be', 0),
(838, 214, 'Warm', 0),
(839, 214, 'Big', 0),
(840, 214, 'Fast', 0),
(841, 214, 'Cold', 1),
(842, 215, 'Goodbye', 0),
(843, 215, 'Good afternoon', 0),
(844, 215, 'Good morning', 1),
(845, 215, 'Good night', 0),
(846, 216, 'Going', 0),
(847, 216, 'Went', 1),
(848, 216, 'Goed', 0),
(849, 216, 'Gone', 0),
(850, 217, 'Biblioteca', 1),
(851, 217, 'Librería comercial', 0),
(852, 217, 'Laboratorio', 0),
(853, 217, 'Cocina', 0),
(854, 218, 'is', 0),
(855, 218, 'am', 0),
(856, 218, 'be', 0),
(857, 218, 'are', 1),
(858, 219, 'Run', 0),
(859, 219, 'Happiness', 0),
(860, 219, 'Beautiful', 1),
(861, 219, 'Quickly', 0),
(862, 220, 'Siempre', 0),
(863, 220, 'Ayer', 1),
(864, 220, 'Mañana', 0),
(865, 220, 'Hoy', 0),
(866, 221, 'Uva', 0),
(867, 221, 'Manzana', 1),
(868, 221, 'Naranja', 0),
(869, 221, 'Plátano', 0),
(870, 222, 'Children', 1),
(871, 222, 'Childs', 0),
(872, 222, 'Childes', 0),
(873, 222, 'Childrens', 0),
(874, 223, 'are', 0),
(875, 223, 'am', 0),
(876, 223, 'be', 0),
(877, 223, 'is', 1),
(878, 224, 'Big', 0),
(879, 224, 'Fast', 0),
(880, 224, 'Cold', 1),
(881, 224, 'Warm', 0),
(882, 225, 'Good afternoon', 0),
(883, 225, 'Good morning', 1),
(884, 225, 'Good night', 0),
(885, 225, 'Goodbye', 0),
(886, 226, 'Went', 1),
(887, 226, 'Goed', 0),
(888, 226, 'Gone', 0),
(889, 226, 'Going', 0),
(890, 227, 'Librería comercial', 0),
(891, 227, 'Laboratorio', 0),
(892, 227, 'Cocina', 0),
(893, 227, 'Biblioteca', 1),
(894, 228, 'am', 0),
(895, 228, 'be', 0),
(896, 228, 'are', 1),
(897, 228, 'is', 0),
(898, 229, 'Happiness', 0),
(899, 229, 'Beautiful', 1),
(900, 229, 'Quickly', 0),
(901, 229, 'Run', 0),
(902, 230, 'Ayer', 1),
(903, 230, 'Mañana', 0),
(904, 230, 'Hoy', 0),
(905, 230, 'Siempre', 0),
(906, 231, 'Manzana', 1),
(907, 231, 'Naranja', 0),
(908, 231, 'Plátano', 0),
(909, 231, 'Uva', 0),
(910, 232, 'Childs', 0),
(911, 232, 'Childes', 0),
(912, 232, 'Childrens', 0),
(913, 232, 'Children', 1),
(914, 233, 'am', 0),
(915, 233, 'be', 0),
(916, 233, 'is', 1),
(917, 233, 'are', 0),
(918, 234, 'Fast', 0),
(919, 234, 'Cold', 1),
(920, 234, 'Warm', 0),
(921, 234, 'Big', 0),
(922, 235, 'Good morning', 1),
(923, 235, 'Good night', 0),
(924, 235, 'Goodbye', 0),
(925, 235, 'Good afternoon', 0),
(926, 236, 'Goed', 0),
(927, 236, 'Gone', 0),
(928, 236, 'Going', 0),
(929, 236, 'Went', 1),
(930, 237, 'Laboratorio', 0),
(931, 237, 'Cocina', 0),
(932, 237, 'Biblioteca', 1),
(933, 237, 'Librería comercial', 0),
(934, 238, 'be', 0),
(935, 238, 'are', 1),
(936, 238, 'is', 0),
(937, 238, 'am', 0),
(938, 239, 'Beautiful', 1),
(939, 239, 'Quickly', 0),
(940, 239, 'Run', 0),
(941, 239, 'Happiness', 0),
(942, 240, 'Mañana', 0),
(943, 240, 'Hoy', 0),
(944, 240, 'Siempre', 0),
(945, 240, 'Ayer', 1),
(946, 241, 'Naranja', 0),
(947, 241, 'Plátano', 0),
(948, 241, 'Uva', 0),
(949, 241, 'Manzana', 1),
(950, 242, 'Childes', 0),
(951, 242, 'Childrens', 0),
(952, 242, 'Children', 1),
(953, 242, 'Childs', 0),
(954, 243, 'be', 0),
(955, 243, 'is', 1),
(956, 243, 'are', 0),
(957, 243, 'am', 0),
(958, 244, 'Cold', 1),
(959, 244, 'Warm', 0),
(960, 244, 'Big', 0),
(961, 244, 'Fast', 0),
(962, 245, 'Good night', 0),
(963, 245, 'Goodbye', 0),
(964, 245, 'Good afternoon', 0),
(965, 245, 'Good morning', 1),
(966, 246, 'Gone', 0),
(967, 246, 'Going', 0),
(968, 246, 'Went', 1),
(969, 246, 'Goed', 0),
(970, 247, 'Cocina', 0),
(971, 247, 'Biblioteca', 1),
(972, 247, 'Librería comercial', 0),
(973, 247, 'Laboratorio', 0),
(974, 248, 'are', 1),
(975, 248, 'is', 0),
(976, 248, 'am', 0),
(977, 248, 'be', 0),
(978, 249, 'Quickly', 0),
(979, 249, 'Run', 0),
(980, 249, 'Happiness', 0),
(981, 249, 'Beautiful', 1),
(982, 250, 'Hoy', 0),
(983, 250, 'Siempre', 0),
(984, 250, 'Ayer', 1),
(985, 250, 'Mañana', 0),
(986, 251, 'Una actividad sin objetivo', 0),
(987, 251, 'Una obligación escolar', 0),
(988, 251, 'Un gasto sin planificación', 0),
(989, 251, 'Una iniciativa para crear valor o un negocio', 1),
(990, 252, 'Para medir la temperatura', 0),
(991, 252, 'Para elegir colores', 0),
(992, 252, 'Para planificar ingresos y gastos', 1),
(993, 252, 'Para decorar un documento', 0),
(994, 253, 'Una campaña publicitaria', 0),
(995, 253, 'Un modelo inicial para probar una idea', 1),
(996, 253, 'El producto siempre definitivo', 0),
(997, 253, 'Un informe contable', 0),
(998, 254, 'Transformar residuos para volver a utilizarlos', 1),
(999, 254, 'Quemar toda la basura', 0),
(1000, 254, 'Arrojar residuos al río', 0),
(1001, 254, 'Mezclar residuos sin separarlos', 0),
(1002, 255, 'Un microscopio', 0),
(1003, 255, 'Una brújula', 0),
(1004, 255, 'Un termómetro', 0),
(1005, 255, 'Un cronograma', 1),
(1006, 256, 'Un tipo de máquina', 0),
(1007, 256, 'Un documento legal', 0),
(1008, 256, 'Persona que adquiere un producto o servicio', 1),
(1009, 256, 'Persona que fabrica siempre el producto', 0),
(1010, 257, 'Reemplazar un contrato', 0),
(1011, 257, 'Conocer necesidades y preferencias', 1),
(1012, 257, 'Calcular la gravedad', 0),
(1013, 257, 'Medir la velocidad del viento', 0),
(1014, 258, 'Aplicar una idea nueva o mejorada que aporta valor', 1),
(1015, 258, 'Copiar sin cambios', 0),
(1016, 258, 'Evitar resolver problemas', 0),
(1017, 258, 'Guardar materiales sin uso', 0),
(1018, 259, 'El nombre de una fruta', 0),
(1019, 259, 'El color favorito público', 0),
(1020, 259, 'El resultado de una suma', 0),
(1021, 259, 'La contraseña personal', 1),
(1022, 260, 'La ganancia del cliente', 0),
(1023, 260, 'La cantidad de seguidores', 0),
(1024, 260, 'Los recursos usados para elaborar un producto', 1),
(1025, 260, 'El precio de todos los productos del mercado', 0),
(1026, 261, 'Una obligación escolar', 0),
(1027, 261, 'Un gasto sin planificación', 0),
(1028, 261, 'Una iniciativa para crear valor o un negocio', 1),
(1029, 261, 'Una actividad sin objetivo', 0),
(1030, 262, 'Para elegir colores', 0),
(1031, 262, 'Para planificar ingresos y gastos', 1),
(1032, 262, 'Para decorar un documento', 0),
(1033, 262, 'Para medir la temperatura', 0),
(1034, 263, 'Un modelo inicial para probar una idea', 1),
(1035, 263, 'El producto siempre definitivo', 0),
(1036, 263, 'Un informe contable', 0),
(1037, 263, 'Una campaña publicitaria', 0),
(1038, 264, 'Quemar toda la basura', 0),
(1039, 264, 'Arrojar residuos al río', 0),
(1040, 264, 'Mezclar residuos sin separarlos', 0),
(1041, 264, 'Transformar residuos para volver a utilizarlos', 1),
(1042, 265, 'Una brújula', 0),
(1043, 265, 'Un termómetro', 0),
(1044, 265, 'Un cronograma', 1),
(1045, 265, 'Un microscopio', 0),
(1046, 266, 'Un documento legal', 0),
(1047, 266, 'Persona que adquiere un producto o servicio', 1),
(1048, 266, 'Persona que fabrica siempre el producto', 0),
(1049, 266, 'Un tipo de máquina', 0),
(1050, 267, 'Conocer necesidades y preferencias', 1),
(1051, 267, 'Calcular la gravedad', 0),
(1052, 267, 'Medir la velocidad del viento', 0),
(1053, 267, 'Reemplazar un contrato', 0),
(1054, 268, 'Copiar sin cambios', 0),
(1055, 268, 'Evitar resolver problemas', 0),
(1056, 268, 'Guardar materiales sin uso', 0),
(1057, 268, 'Aplicar una idea nueva o mejorada que aporta valor', 1),
(1058, 269, 'El color favorito público', 0),
(1059, 269, 'El resultado de una suma', 0),
(1060, 269, 'La contraseña personal', 1),
(1061, 269, 'El nombre de una fruta', 0),
(1062, 270, 'La cantidad de seguidores', 0),
(1063, 270, 'Los recursos usados para elaborar un producto', 1),
(1064, 270, 'El precio de todos los productos del mercado', 0),
(1065, 270, 'La ganancia del cliente', 0),
(1066, 271, 'Un gasto sin planificación', 0),
(1067, 271, 'Una iniciativa para crear valor o un negocio', 1),
(1068, 271, 'Una actividad sin objetivo', 0),
(1069, 271, 'Una obligación escolar', 0),
(1070, 272, 'Para planificar ingresos y gastos', 1),
(1071, 272, 'Para decorar un documento', 0),
(1072, 272, 'Para medir la temperatura', 0),
(1073, 272, 'Para elegir colores', 0),
(1074, 273, 'El producto siempre definitivo', 0),
(1075, 273, 'Un informe contable', 0),
(1076, 273, 'Una campaña publicitaria', 0),
(1077, 273, 'Un modelo inicial para probar una idea', 1),
(1078, 274, 'Arrojar residuos al río', 0),
(1079, 274, 'Mezclar residuos sin separarlos', 0),
(1080, 274, 'Transformar residuos para volver a utilizarlos', 1),
(1081, 274, 'Quemar toda la basura', 0),
(1082, 275, 'Un termómetro', 0),
(1083, 275, 'Un cronograma', 1),
(1084, 275, 'Un microscopio', 0),
(1085, 275, 'Una brújula', 0),
(1086, 276, 'Persona que adquiere un producto o servicio', 1),
(1087, 276, 'Persona que fabrica siempre el producto', 0),
(1088, 276, 'Un tipo de máquina', 0),
(1089, 276, 'Un documento legal', 0),
(1090, 277, 'Calcular la gravedad', 0),
(1091, 277, 'Medir la velocidad del viento', 0),
(1092, 277, 'Reemplazar un contrato', 0),
(1093, 277, 'Conocer necesidades y preferencias', 1),
(1094, 278, 'Evitar resolver problemas', 0),
(1095, 278, 'Guardar materiales sin uso', 0),
(1096, 278, 'Aplicar una idea nueva o mejorada que aporta valor', 1),
(1097, 278, 'Copiar sin cambios', 0),
(1098, 279, 'El resultado de una suma', 0),
(1099, 279, 'La contraseña personal', 1),
(1100, 279, 'El nombre de una fruta', 0),
(1101, 279, 'El color favorito público', 0),
(1102, 280, 'Los recursos usados para elaborar un producto', 1),
(1103, 280, 'El precio de todos los productos del mercado', 0),
(1104, 280, 'La ganancia del cliente', 0),
(1105, 280, 'La cantidad de seguidores', 0),
(1106, 281, 'Una iniciativa para crear valor o un negocio', 1),
(1107, 281, 'Una actividad sin objetivo', 0),
(1108, 281, 'Una obligación escolar', 0),
(1109, 281, 'Un gasto sin planificación', 0),
(1110, 282, 'Para decorar un documento', 0),
(1111, 282, 'Para medir la temperatura', 0),
(1112, 282, 'Para elegir colores', 0),
(1113, 282, 'Para planificar ingresos y gastos', 1),
(1114, 283, 'Un informe contable', 0),
(1115, 283, 'Una campaña publicitaria', 0),
(1116, 283, 'Un modelo inicial para probar una idea', 1),
(1117, 283, 'El producto siempre definitivo', 0),
(1118, 284, 'Mezclar residuos sin separarlos', 0),
(1119, 284, 'Transformar residuos para volver a utilizarlos', 1),
(1120, 284, 'Quemar toda la basura', 0),
(1121, 284, 'Arrojar residuos al río', 0),
(1122, 285, 'Un cronograma', 1),
(1123, 285, 'Un microscopio', 0),
(1124, 285, 'Una brújula', 0),
(1125, 285, 'Un termómetro', 0),
(1126, 286, 'Persona que fabrica siempre el producto', 0),
(1127, 286, 'Un tipo de máquina', 0),
(1128, 286, 'Un documento legal', 0),
(1129, 286, 'Persona que adquiere un producto o servicio', 1),
(1130, 287, 'Medir la velocidad del viento', 0),
(1131, 287, 'Reemplazar un contrato', 0),
(1132, 287, 'Conocer necesidades y preferencias', 1),
(1133, 287, 'Calcular la gravedad', 0),
(1134, 288, 'Guardar materiales sin uso', 0),
(1135, 288, 'Aplicar una idea nueva o mejorada que aporta valor', 1),
(1136, 288, 'Copiar sin cambios', 0),
(1137, 288, 'Evitar resolver problemas', 0),
(1138, 289, 'La contraseña personal', 1),
(1139, 289, 'El nombre de una fruta', 0),
(1140, 289, 'El color favorito público', 0),
(1141, 289, 'El resultado de una suma', 0),
(1142, 290, 'El precio de todos los productos del mercado', 0),
(1143, 290, 'La ganancia del cliente', 0),
(1144, 290, 'La cantidad de seguidores', 0),
(1145, 290, 'Los recursos usados para elaborar un producto', 1),
(1146, 291, 'Una actividad sin objetivo', 0),
(1147, 291, 'Una obligación escolar', 0),
(1148, 291, 'Un gasto sin planificación', 0),
(1149, 291, 'Una iniciativa para crear valor o un negocio', 1),
(1150, 292, 'Para medir la temperatura', 0),
(1151, 292, 'Para elegir colores', 0),
(1152, 292, 'Para planificar ingresos y gastos', 1),
(1153, 292, 'Para decorar un documento', 0),
(1154, 293, 'Una campaña publicitaria', 0),
(1155, 293, 'Un modelo inicial para probar una idea', 1),
(1156, 293, 'El producto siempre definitivo', 0),
(1157, 293, 'Un informe contable', 0),
(1158, 294, 'Transformar residuos para volver a utilizarlos', 1),
(1159, 294, 'Quemar toda la basura', 0),
(1160, 294, 'Arrojar residuos al río', 0),
(1161, 294, 'Mezclar residuos sin separarlos', 0),
(1162, 295, 'Un microscopio', 0),
(1163, 295, 'Una brújula', 0),
(1164, 295, 'Un termómetro', 0),
(1165, 295, 'Un cronograma', 1),
(1166, 296, 'Un tipo de máquina', 0),
(1167, 296, 'Un documento legal', 0),
(1168, 296, 'Persona que adquiere un producto o servicio', 1),
(1169, 296, 'Persona que fabrica siempre el producto', 0),
(1170, 297, 'Reemplazar un contrato', 0),
(1171, 297, 'Conocer necesidades y preferencias', 1),
(1172, 297, 'Calcular la gravedad', 0),
(1173, 297, 'Medir la velocidad del viento', 0),
(1174, 298, 'Aplicar una idea nueva o mejorada que aporta valor', 1),
(1175, 298, 'Copiar sin cambios', 0),
(1176, 298, 'Evitar resolver problemas', 0),
(1177, 298, 'Guardar materiales sin uso', 0),
(1178, 299, 'El nombre de una fruta', 0),
(1179, 299, 'El color favorito público', 0),
(1180, 299, 'El resultado de una suma', 0),
(1181, 299, 'La contraseña personal', 1),
(1182, 300, 'La ganancia del cliente', 0),
(1183, 300, 'La cantidad de seguidores', 0),
(1184, 300, 'Los recursos usados para elaborar un producto', 1),
(1185, 300, 'El precio de todos los productos del mercado', 0),
(1186, 301, 'Dormir durante el ejercicio', 0),
(1187, 301, 'Evitar mover las articulaciones', 0),
(1188, 301, 'Comer en exceso', 0),
(1189, 301, 'Calentamiento', 1),
(1190, 302, 'Velocidad de reacción únicamente', 0),
(1191, 302, 'Equilibrio estático', 0),
(1192, 302, 'Resistencia', 1),
(1193, 302, 'Flexibilidad únicamente', 0),
(1194, 303, 'Para detener la circulación', 0),
(1195, 303, 'Para reponer el agua que pierde el cuerpo', 1),
(1196, 303, 'Para evitar respirar', 0),
(1197, 303, 'Para aumentar la temperatura corporal', 0),
(1198, 304, 'El corazón', 1),
(1199, 304, 'El estómago', 0),
(1200, 304, 'El páncreas', 0),
(1201, 304, 'La vejiga', 0),
(1202, 305, 'Ignorar el dolor', 0),
(1203, 305, 'Entrenar sin descanso', 0),
(1204, 305, 'No utilizar equipo necesario', 0),
(1205, 305, 'Usar técnica adecuada y calentar', 1),
(1206, 306, 'Resistencia aeróbica', 0),
(1207, 306, 'Velocidad', 0),
(1208, 306, 'Flexibilidad', 1),
(1209, 306, 'Fuerza máxima', 0),
(1210, 307, 'Excluir a compañeros', 0),
(1211, 307, 'Respetar reglas y participantes', 1),
(1212, 307, 'Hacer trampa para ganar', 0),
(1213, 307, 'Desobedecer al árbitro', 0),
(1214, 308, 'Mejora la salud cardiovascular', 1),
(1215, 308, 'Debilita siempre los huesos', 0),
(1216, 308, 'Elimina la necesidad de dormir', 0),
(1217, 308, 'Impide concentrarse', 0),
(1218, 309, 'Aumentar bruscamente la intensidad', 0),
(1219, 309, 'Dejar de respirar profundamente', 0),
(1220, 309, 'Continuar sin descanso', 0),
(1221, 309, 'Vuelta a la calma', 1),
(1222, 310, 'Audición', 0),
(1223, 310, 'Resistencia pasiva', 0),
(1224, 310, 'Agilidad', 1),
(1225, 310, 'Memoria', 0),
(1226, 311, 'Evitar mover las articulaciones', 0),
(1227, 311, 'Comer en exceso', 0),
(1228, 311, 'Calentamiento', 1),
(1229, 311, 'Dormir durante el ejercicio', 0),
(1230, 312, 'Equilibrio estático', 0),
(1231, 312, 'Resistencia', 1),
(1232, 312, 'Flexibilidad únicamente', 0),
(1233, 312, 'Velocidad de reacción únicamente', 0),
(1234, 313, 'Para reponer el agua que pierde el cuerpo', 1),
(1235, 313, 'Para evitar respirar', 0),
(1236, 313, 'Para aumentar la temperatura corporal', 0),
(1237, 313, 'Para detener la circulación', 0),
(1238, 314, 'El estómago', 0),
(1239, 314, 'El páncreas', 0),
(1240, 314, 'La vejiga', 0),
(1241, 314, 'El corazón', 1),
(1242, 315, 'Entrenar sin descanso', 0),
(1243, 315, 'No utilizar equipo necesario', 0),
(1244, 315, 'Usar técnica adecuada y calentar', 1),
(1245, 315, 'Ignorar el dolor', 0),
(1246, 316, 'Velocidad', 0),
(1247, 316, 'Flexibilidad', 1),
(1248, 316, 'Fuerza máxima', 0),
(1249, 316, 'Resistencia aeróbica', 0),
(1250, 317, 'Respetar reglas y participantes', 1),
(1251, 317, 'Hacer trampa para ganar', 0),
(1252, 317, 'Desobedecer al árbitro', 0),
(1253, 317, 'Excluir a compañeros', 0),
(1254, 318, 'Debilita siempre los huesos', 0),
(1255, 318, 'Elimina la necesidad de dormir', 0),
(1256, 318, 'Impide concentrarse', 0),
(1257, 318, 'Mejora la salud cardiovascular', 1),
(1258, 319, 'Dejar de respirar profundamente', 0),
(1259, 319, 'Continuar sin descanso', 0),
(1260, 319, 'Vuelta a la calma', 1),
(1261, 319, 'Aumentar bruscamente la intensidad', 0),
(1262, 320, 'Resistencia pasiva', 0),
(1263, 320, 'Agilidad', 1),
(1264, 320, 'Memoria', 0),
(1265, 320, 'Audición', 0),
(1266, 321, 'Comer en exceso', 0),
(1267, 321, 'Calentamiento', 1),
(1268, 321, 'Dormir durante el ejercicio', 0),
(1269, 321, 'Evitar mover las articulaciones', 0),
(1270, 322, 'Resistencia', 1),
(1271, 322, 'Flexibilidad únicamente', 0),
(1272, 322, 'Velocidad de reacción únicamente', 0),
(1273, 322, 'Equilibrio estático', 0),
(1274, 323, 'Para evitar respirar', 0),
(1275, 323, 'Para aumentar la temperatura corporal', 0),
(1276, 323, 'Para detener la circulación', 0),
(1277, 323, 'Para reponer el agua que pierde el cuerpo', 1),
(1278, 324, 'El páncreas', 0),
(1279, 324, 'La vejiga', 0),
(1280, 324, 'El corazón', 1),
(1281, 324, 'El estómago', 0),
(1282, 325, 'No utilizar equipo necesario', 0),
(1283, 325, 'Usar técnica adecuada y calentar', 1),
(1284, 325, 'Ignorar el dolor', 0),
(1285, 325, 'Entrenar sin descanso', 0),
(1286, 326, 'Flexibilidad', 1),
(1287, 326, 'Fuerza máxima', 0),
(1288, 326, 'Resistencia aeróbica', 0),
(1289, 326, 'Velocidad', 0),
(1290, 327, 'Hacer trampa para ganar', 0),
(1291, 327, 'Desobedecer al árbitro', 0),
(1292, 327, 'Excluir a compañeros', 0),
(1293, 327, 'Respetar reglas y participantes', 1),
(1294, 328, 'Elimina la necesidad de dormir', 0),
(1295, 328, 'Impide concentrarse', 0),
(1296, 328, 'Mejora la salud cardiovascular', 1),
(1297, 328, 'Debilita siempre los huesos', 0),
(1298, 329, 'Continuar sin descanso', 0),
(1299, 329, 'Vuelta a la calma', 1),
(1300, 329, 'Aumentar bruscamente la intensidad', 0),
(1301, 329, 'Dejar de respirar profundamente', 0),
(1302, 330, 'Agilidad', 1),
(1303, 330, 'Memoria', 0),
(1304, 330, 'Audición', 0),
(1305, 330, 'Resistencia pasiva', 0),
(1306, 331, 'Calentamiento', 1),
(1307, 331, 'Dormir durante el ejercicio', 0),
(1308, 331, 'Evitar mover las articulaciones', 0),
(1309, 331, 'Comer en exceso', 0),
(1310, 332, 'Flexibilidad únicamente', 0),
(1311, 332, 'Velocidad de reacción únicamente', 0),
(1312, 332, 'Equilibrio estático', 0),
(1313, 332, 'Resistencia', 1),
(1314, 333, 'Para aumentar la temperatura corporal', 0),
(1315, 333, 'Para detener la circulación', 0),
(1316, 333, 'Para reponer el agua que pierde el cuerpo', 1),
(1317, 333, 'Para evitar respirar', 0),
(1318, 334, 'La vejiga', 0),
(1319, 334, 'El corazón', 1),
(1320, 334, 'El estómago', 0),
(1321, 334, 'El páncreas', 0),
(1322, 335, 'Usar técnica adecuada y calentar', 1),
(1323, 335, 'Ignorar el dolor', 0),
(1324, 335, 'Entrenar sin descanso', 0),
(1325, 335, 'No utilizar equipo necesario', 0),
(1326, 336, 'Fuerza máxima', 0),
(1327, 336, 'Resistencia aeróbica', 0),
(1328, 336, 'Velocidad', 0),
(1329, 336, 'Flexibilidad', 1),
(1330, 337, 'Desobedecer al árbitro', 0),
(1331, 337, 'Excluir a compañeros', 0),
(1332, 337, 'Respetar reglas y participantes', 1),
(1333, 337, 'Hacer trampa para ganar', 0),
(1334, 338, 'Impide concentrarse', 0),
(1335, 338, 'Mejora la salud cardiovascular', 1),
(1336, 338, 'Debilita siempre los huesos', 0),
(1337, 338, 'Elimina la necesidad de dormir', 0),
(1338, 339, 'Vuelta a la calma', 1),
(1339, 339, 'Aumentar bruscamente la intensidad', 0),
(1340, 339, 'Dejar de respirar profundamente', 0),
(1341, 339, 'Continuar sin descanso', 0),
(1342, 340, 'Memoria', 0),
(1343, 340, 'Audición', 0),
(1344, 340, 'Resistencia pasiva', 0),
(1345, 340, 'Agilidad', 1),
(1346, 341, 'Dormir durante el ejercicio', 0),
(1347, 341, 'Evitar mover las articulaciones', 0),
(1348, 341, 'Comer en exceso', 0),
(1349, 341, 'Calentamiento', 1),
(1350, 342, 'Velocidad de reacción únicamente', 0),
(1351, 342, 'Equilibrio estático', 0),
(1352, 342, 'Resistencia', 1),
(1353, 342, 'Flexibilidad únicamente', 0),
(1354, 343, 'Para detener la circulación', 0),
(1355, 343, 'Para reponer el agua que pierde el cuerpo', 1),
(1356, 343, 'Para evitar respirar', 0),
(1357, 343, 'Para aumentar la temperatura corporal', 0),
(1358, 344, 'El corazón', 1),
(1359, 344, 'El estómago', 0),
(1360, 344, 'El páncreas', 0),
(1361, 344, 'La vejiga', 0),
(1362, 345, 'Ignorar el dolor', 0),
(1363, 345, 'Entrenar sin descanso', 0),
(1364, 345, 'No utilizar equipo necesario', 0),
(1365, 345, 'Usar técnica adecuada y calentar', 1),
(1366, 346, 'Resistencia aeróbica', 0),
(1367, 346, 'Velocidad', 0),
(1368, 346, 'Flexibilidad', 1),
(1369, 346, 'Fuerza máxima', 0),
(1370, 347, 'Excluir a compañeros', 0),
(1371, 347, 'Respetar reglas y participantes', 1),
(1372, 347, 'Hacer trampa para ganar', 0),
(1373, 347, 'Desobedecer al árbitro', 0),
(1374, 348, 'Mejora la salud cardiovascular', 1),
(1375, 348, 'Debilita siempre los huesos', 0),
(1376, 348, 'Elimina la necesidad de dormir', 0),
(1377, 348, 'Impide concentrarse', 0),
(1378, 349, 'Aumentar bruscamente la intensidad', 0),
(1379, 349, 'Dejar de respirar profundamente', 0),
(1380, 349, 'Continuar sin descanso', 0),
(1381, 349, 'Vuelta a la calma', 1),
(1382, 350, 'Audición', 0),
(1383, 350, 'Resistencia pasiva', 0),
(1384, 350, 'Agilidad', 1),
(1385, 350, 'Memoria', 0),
(1386, 351, 'Verde, violeta y naranja', 0),
(1387, 351, 'Blanco, negro y gris', 0),
(1388, 351, 'Marrón, rosado y celeste', 0),
(1389, 351, 'Rojo, amarillo y azul', 1),
(1390, 352, 'La textura', 0),
(1391, 352, 'El espacio', 0),
(1392, 352, 'La línea', 1),
(1393, 352, 'El volumen', 0),
(1394, 353, 'Trompeta', 0),
(1395, 353, 'Cajón', 1),
(1396, 353, 'Flauta', 0),
(1397, 353, 'Violín', 0),
(1398, 354, 'Bienes y expresiones heredados de una comunidad', 1),
(1399, 354, 'Solo edificios modernos', 0),
(1400, 354, 'Únicamente productos comerciales', 0),
(1401, 354, 'Cualquier objeto desechable', 0),
(1402, 355, 'Acuarela', 0),
(1403, 355, 'Grabado', 0),
(1404, 355, 'Modelado', 0),
(1405, 355, 'Mosaico', 1),
(1406, 356, 'El color de los instrumentos', 0),
(1407, 356, 'La altura del edificio', 0),
(1408, 356, 'La organización de sonidos en el tiempo', 1),
(1409, 356, 'El tamaño del escenario', 0),
(1410, 357, 'Un tipo de mapa', 0),
(1411, 357, 'Una expresión de movimiento transmitida en una comunidad', 1),
(1412, 357, 'Un cálculo matemático', 0),
(1413, 357, 'Una herramienta de laboratorio', 0),
(1414, 358, 'Acuarela', 1),
(1415, 358, 'Escultura en piedra', 0),
(1416, 358, 'Cerámica al torno', 0),
(1417, 358, 'Tallado en madera', 0),
(1418, 359, 'Eliminar todas las sombras', 0),
(1419, 359, 'Cambiar el sonido', 0),
(1420, 359, 'Medir la temperatura', 0),
(1421, 359, 'Crear sensación de profundidad', 1),
(1422, 360, 'La mezcla de una pintura', 0),
(1423, 360, 'La reparación de un instrumento', 0),
(1424, 360, 'La organización visual y expresiva de una presentación teatral', 1),
(1425, 360, 'La impresión de un libro', 0),
(1426, 361, 'Blanco, negro y gris', 0),
(1427, 361, 'Marrón, rosado y celeste', 0),
(1428, 361, 'Rojo, amarillo y azul', 1),
(1429, 361, 'Verde, violeta y naranja', 0),
(1430, 362, 'El espacio', 0),
(1431, 362, 'La línea', 1),
(1432, 362, 'El volumen', 0),
(1433, 362, 'La textura', 0),
(1434, 363, 'Cajón', 1),
(1435, 363, 'Flauta', 0),
(1436, 363, 'Violín', 0),
(1437, 363, 'Trompeta', 0),
(1438, 364, 'Solo edificios modernos', 0),
(1439, 364, 'Únicamente productos comerciales', 0),
(1440, 364, 'Cualquier objeto desechable', 0),
(1441, 364, 'Bienes y expresiones heredados de una comunidad', 1),
(1442, 365, 'Grabado', 0),
(1443, 365, 'Modelado', 0),
(1444, 365, 'Mosaico', 1),
(1445, 365, 'Acuarela', 0),
(1446, 366, 'La altura del edificio', 0),
(1447, 366, 'La organización de sonidos en el tiempo', 1),
(1448, 366, 'El tamaño del escenario', 0),
(1449, 366, 'El color de los instrumentos', 0),
(1450, 367, 'Una expresión de movimiento transmitida en una comunidad', 1),
(1451, 367, 'Un cálculo matemático', 0),
(1452, 367, 'Una herramienta de laboratorio', 0),
(1453, 367, 'Un tipo de mapa', 0),
(1454, 368, 'Escultura en piedra', 0),
(1455, 368, 'Cerámica al torno', 0),
(1456, 368, 'Tallado en madera', 0),
(1457, 368, 'Acuarela', 1),
(1458, 369, 'Cambiar el sonido', 0),
(1459, 369, 'Medir la temperatura', 0),
(1460, 369, 'Crear sensación de profundidad', 1),
(1461, 369, 'Eliminar todas las sombras', 0),
(1462, 370, 'La reparación de un instrumento', 0),
(1463, 370, 'La organización visual y expresiva de una presentación teatral', 1),
(1464, 370, 'La impresión de un libro', 0),
(1465, 370, 'La mezcla de una pintura', 0),
(1466, 371, 'Marrón, rosado y celeste', 0),
(1467, 371, 'Rojo, amarillo y azul', 1),
(1468, 371, 'Verde, violeta y naranja', 0),
(1469, 371, 'Blanco, negro y gris', 0),
(1470, 372, 'La línea', 1),
(1471, 372, 'El volumen', 0),
(1472, 372, 'La textura', 0),
(1473, 372, 'El espacio', 0),
(1474, 373, 'Flauta', 0),
(1475, 373, 'Violín', 0),
(1476, 373, 'Trompeta', 0),
(1477, 373, 'Cajón', 1),
(1478, 374, 'Únicamente productos comerciales', 0),
(1479, 374, 'Cualquier objeto desechable', 0),
(1480, 374, 'Bienes y expresiones heredados de una comunidad', 1),
(1481, 374, 'Solo edificios modernos', 0),
(1482, 375, 'Modelado', 0),
(1483, 375, 'Mosaico', 1),
(1484, 375, 'Acuarela', 0),
(1485, 375, 'Grabado', 0),
(1486, 376, 'La organización de sonidos en el tiempo', 1),
(1487, 376, 'El tamaño del escenario', 0),
(1488, 376, 'El color de los instrumentos', 0),
(1489, 376, 'La altura del edificio', 0),
(1490, 377, 'Un cálculo matemático', 0),
(1491, 377, 'Una herramienta de laboratorio', 0),
(1492, 377, 'Un tipo de mapa', 0),
(1493, 377, 'Una expresión de movimiento transmitida en una comunidad', 1),
(1494, 378, 'Cerámica al torno', 0),
(1495, 378, 'Tallado en madera', 0),
(1496, 378, 'Acuarela', 1),
(1497, 378, 'Escultura en piedra', 0),
(1498, 379, 'Medir la temperatura', 0),
(1499, 379, 'Crear sensación de profundidad', 1),
(1500, 379, 'Eliminar todas las sombras', 0),
(1501, 379, 'Cambiar el sonido', 0),
(1502, 380, 'La organización visual y expresiva de una presentación teatral', 1),
(1503, 380, 'La impresión de un libro', 0),
(1504, 380, 'La mezcla de una pintura', 0),
(1505, 380, 'La reparación de un instrumento', 0),
(1506, 381, 'Rojo, amarillo y azul', 1),
(1507, 381, 'Verde, violeta y naranja', 0),
(1508, 381, 'Blanco, negro y gris', 0),
(1509, 381, 'Marrón, rosado y celeste', 0),
(1510, 382, 'El volumen', 0),
(1511, 382, 'La textura', 0),
(1512, 382, 'El espacio', 0),
(1513, 382, 'La línea', 1),
(1514, 383, 'Violín', 0),
(1515, 383, 'Trompeta', 0),
(1516, 383, 'Cajón', 1),
(1517, 383, 'Flauta', 0),
(1518, 384, 'Cualquier objeto desechable', 0),
(1519, 384, 'Bienes y expresiones heredados de una comunidad', 1),
(1520, 384, 'Solo edificios modernos', 0),
(1521, 384, 'Únicamente productos comerciales', 0),
(1522, 385, 'Mosaico', 1),
(1523, 385, 'Acuarela', 0),
(1524, 385, 'Grabado', 0),
(1525, 385, 'Modelado', 0),
(1526, 386, 'El tamaño del escenario', 0),
(1527, 386, 'El color de los instrumentos', 0),
(1528, 386, 'La altura del edificio', 0),
(1529, 386, 'La organización de sonidos en el tiempo', 1),
(1530, 387, 'Una herramienta de laboratorio', 0),
(1531, 387, 'Un tipo de mapa', 0),
(1532, 387, 'Una expresión de movimiento transmitida en una comunidad', 1),
(1533, 387, 'Un cálculo matemático', 0),
(1534, 388, 'Tallado en madera', 0),
(1535, 388, 'Acuarela', 1),
(1536, 388, 'Escultura en piedra', 0),
(1537, 388, 'Cerámica al torno', 0),
(1538, 389, 'Crear sensación de profundidad', 1),
(1539, 389, 'Eliminar todas las sombras', 0),
(1540, 389, 'Cambiar el sonido', 0),
(1541, 389, 'Medir la temperatura', 0),
(1542, 390, 'La impresión de un libro', 0),
(1543, 390, 'La mezcla de una pintura', 0),
(1544, 390, 'La reparación de un instrumento', 0),
(1545, 390, 'La organización visual y expresiva de una presentación teatral', 1),
(1546, 391, 'Verde, violeta y naranja', 0),
(1547, 391, 'Blanco, negro y gris', 0),
(1548, 391, 'Marrón, rosado y celeste', 0),
(1549, 391, 'Rojo, amarillo y azul', 1),
(1550, 392, 'La textura', 0),
(1551, 392, 'El espacio', 0),
(1552, 392, 'La línea', 1),
(1553, 392, 'El volumen', 0),
(1554, 393, 'Trompeta', 0),
(1555, 393, 'Cajón', 1),
(1556, 393, 'Flauta', 0),
(1557, 393, 'Violín', 0),
(1558, 394, 'Bienes y expresiones heredados de una comunidad', 1),
(1559, 394, 'Solo edificios modernos', 0),
(1560, 394, 'Únicamente productos comerciales', 0),
(1561, 394, 'Cualquier objeto desechable', 0),
(1562, 395, 'Acuarela', 0),
(1563, 395, 'Grabado', 0),
(1564, 395, 'Modelado', 0),
(1565, 395, 'Mosaico', 1),
(1566, 396, 'El color de los instrumentos', 0),
(1567, 396, 'La altura del edificio', 0),
(1568, 396, 'La organización de sonidos en el tiempo', 1),
(1569, 396, 'El tamaño del escenario', 0),
(1570, 397, 'Un tipo de mapa', 0),
(1571, 397, 'Una expresión de movimiento transmitida en una comunidad', 1),
(1572, 397, 'Un cálculo matemático', 0),
(1573, 397, 'Una herramienta de laboratorio', 0),
(1574, 398, 'Acuarela', 1),
(1575, 398, 'Escultura en piedra', 0),
(1576, 398, 'Cerámica al torno', 0),
(1577, 398, 'Tallado en madera', 0),
(1578, 399, 'Eliminar todas las sombras', 0),
(1579, 399, 'Cambiar el sonido', 0),
(1580, 399, 'Medir la temperatura', 0),
(1581, 399, 'Crear sensación de profundidad', 1),
(1582, 400, 'La mezcla de una pintura', 0),
(1583, 400, 'La reparación de un instrumento', 0),
(1584, 400, 'La organización visual y expresiva de una presentación teatral', 1),
(1585, 400, 'La impresión de un libro', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `partidas`
--

CREATE TABLE `partidas` (
  `id_partida` int(11) NOT NULL,
  `id_cuestionario` int(11) NOT NULL,
  `id_estudiante` int(11) NOT NULL,
  `puntaje` decimal(7,2) DEFAULT 0.00,
  `total_preguntas` int(11) NOT NULL DEFAULT 15,
  `aciertos` int(11) DEFAULT 0,
  `errores` int(11) DEFAULT 0,
  `estado` enum('En curso','Finalizada','Abandonada') DEFAULT 'En curso',
  `fecha_inicio` datetime DEFAULT current_timestamp(),
  `fecha_fin` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `partidas`
--

INSERT INTO `partidas` (`id_partida`, `id_cuestionario`, `id_estudiante`, `puntaje`, `total_preguntas`, `aciertos`, `errores`, `estado`, `fecha_inicio`, `fecha_fin`) VALUES
(1, 1, 10, 20.00, 5, 5, 0, 'Finalizada', '2026-12-07 08:24:08', '2026-12-07 08:24:51');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `partida_preguntas`
--

CREATE TABLE `partida_preguntas` (
  `id_partida_pregunta` int(11) NOT NULL,
  `id_partida` int(11) NOT NULL,
  `id_pregunta` int(11) NOT NULL,
  `orden` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `partida_preguntas`
--

INSERT INTO `partida_preguntas` (`id_partida_pregunta`, `id_partida`, `id_pregunta`, `orden`) VALUES
(1, 1, 1, 1),
(2, 1, 5, 2),
(3, 1, 4, 3),
(4, 1, 10, 4),
(5, 1, 7, 5);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `preguntas`
--

CREATE TABLE `preguntas` (
  `id_pregunta` int(11) NOT NULL,
  `id_area` int(11) NOT NULL,
  `id_grado` int(11) DEFAULT NULL,
  `id_juego` int(11) DEFAULT NULL,
  `id_docente` int(11) DEFAULT NULL,
  `origen` enum('SISTEMA','DOCENTE') NOT NULL,
  `enunciado` text NOT NULL,
  `explicacion` text DEFAULT NULL,
  `dificultad` enum('Facil','Intermedio','Dificil') NOT NULL,
  `estado` enum('Activo','Inactivo') DEFAULT 'Activo',
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `preguntas`
--

INSERT INTO `preguntas` (`id_pregunta`, `id_area`, `id_grado`, `id_juego`, `id_docente`, `origen`, `enunciado`, `explicacion`, `dificultad`, `estado`, `fecha_creacion`) VALUES
(1, 9, 6, NULL, NULL, 'SISTEMA', '¿Cuánto es 18 + 27?', 'Se suman las unidades y las decenas: 18 + 27 = 45.', 'Facil', 'Activo', '2026-12-04 04:21:01'),
(2, 9, 6, NULL, NULL, 'SISTEMA', '¿Cuál es el resultado de 9 × 7?', 'Multiplicar 9 por 7 da 63.', 'Intermedio', 'Activo', '2026-12-04 04:21:01'),
(3, 9, 6, NULL, NULL, 'SISTEMA', '¿Cuál es el valor de x si x + 12 = 30?', 'Restamos 12 a ambos lados: x = 30 − 12.', 'Dificil', 'Activo', '2026-12-04 04:21:01'),
(4, 9, 6, NULL, NULL, 'SISTEMA', '¿Qué fracción es equivalente a 1/2?', 'Al multiplicar numerador y denominador por 2 obtenemos 2/4.', 'Facil', 'Activo', '2026-12-04 04:21:01'),
(5, 9, 6, NULL, NULL, 'SISTEMA', '¿Cuál es el área de un rectángulo de 8 cm por 5 cm?', 'El área es base por altura: 8 × 5 = 40 cm².', 'Intermedio', 'Activo', '2026-12-04 04:21:01'),
(6, 9, 6, NULL, NULL, 'SISTEMA', '¿Cuánto es el 25 % de 200?', '25 % equivale a una cuarta parte; 200 ÷ 4 = 50.', 'Dificil', 'Activo', '2026-12-04 04:21:01'),
(7, 9, 6, NULL, NULL, 'SISTEMA', '¿Cuál es la raíz cuadrada de 144?', '12 × 12 = 144.', 'Facil', 'Activo', '2026-12-04 04:21:01'),
(8, 9, 6, NULL, NULL, 'SISTEMA', '¿Cuál es la suma de los ángulos interiores de un triángulo?', 'La suma de los ángulos interiores de todo triángulo es 180°.', 'Intermedio', 'Activo', '2026-12-04 04:21:01'),
(9, 9, 6, NULL, NULL, 'SISTEMA', 'Si un producto cuesta S/ 80 y tiene 10 % de descuento, ¿cuánto se descuenta?', 'El 10 % de 80 es 0,10 × 80 = 8.', 'Dificil', 'Activo', '2026-12-04 04:21:01'),
(10, 9, 6, NULL, NULL, 'SISTEMA', '¿Cuál es la media de 4, 6 y 8?', 'La media es (4 + 6 + 8) ÷ 3 = 6.', 'Facil', 'Activo', '2026-12-04 04:21:01'),
(11, 9, 7, NULL, NULL, 'SISTEMA', '¿Cuánto es 18 + 27?', 'Se suman las unidades y las decenas: 18 + 27 = 45.', 'Intermedio', 'Activo', '2026-12-04 04:21:01'),
(12, 9, 7, NULL, NULL, 'SISTEMA', '¿Cuál es el resultado de 9 × 7?', 'Multiplicar 9 por 7 da 63.', 'Dificil', 'Activo', '2026-12-04 04:21:01'),
(13, 9, 7, NULL, NULL, 'SISTEMA', '¿Cuál es el valor de x si x + 12 = 30?', 'Restamos 12 a ambos lados: x = 30 − 12.', 'Facil', 'Activo', '2026-12-04 04:21:02'),
(14, 9, 7, NULL, NULL, 'SISTEMA', '¿Qué fracción es equivalente a 1/2?', 'Al multiplicar numerador y denominador por 2 obtenemos 2/4.', 'Intermedio', 'Activo', '2026-12-04 04:21:02'),
(15, 9, 7, NULL, NULL, 'SISTEMA', '¿Cuál es el área de un rectángulo de 8 cm por 5 cm?', 'El área es base por altura: 8 × 5 = 40 cm².', 'Dificil', 'Activo', '2026-12-04 04:21:02'),
(16, 9, 7, NULL, NULL, 'SISTEMA', '¿Cuánto es el 25 % de 200?', '25 % equivale a una cuarta parte; 200 ÷ 4 = 50.', 'Facil', 'Activo', '2026-12-04 04:21:02'),
(17, 9, 7, NULL, NULL, 'SISTEMA', '¿Cuál es la raíz cuadrada de 144?', '12 × 12 = 144.', 'Intermedio', 'Activo', '2026-12-04 04:21:02'),
(18, 9, 7, NULL, NULL, 'SISTEMA', '¿Cuál es la suma de los ángulos interiores de un triángulo?', 'La suma de los ángulos interiores de todo triángulo es 180°.', 'Dificil', 'Activo', '2026-12-04 04:21:02'),
(19, 9, 7, NULL, NULL, 'SISTEMA', 'Si un producto cuesta S/ 80 y tiene 10 % de descuento, ¿cuánto se descuenta?', 'El 10 % de 80 es 0,10 × 80 = 8.', 'Facil', 'Activo', '2026-12-04 04:21:02'),
(20, 9, 7, NULL, NULL, 'SISTEMA', '¿Cuál es la media de 4, 6 y 8?', 'La media es (4 + 6 + 8) ÷ 3 = 6.', 'Intermedio', 'Activo', '2026-12-04 04:21:02'),
(21, 9, 8, NULL, NULL, 'SISTEMA', '¿Cuánto es 18 + 27?', 'Se suman las unidades y las decenas: 18 + 27 = 45.', 'Dificil', 'Activo', '2026-12-04 04:21:02'),
(22, 9, 8, NULL, NULL, 'SISTEMA', '¿Cuál es el resultado de 9 × 7?', 'Multiplicar 9 por 7 da 63.', 'Facil', 'Activo', '2026-12-04 04:21:02'),
(23, 9, 8, NULL, NULL, 'SISTEMA', '¿Cuál es el valor de x si x + 12 = 30?', 'Restamos 12 a ambos lados: x = 30 − 12.', 'Intermedio', 'Activo', '2026-12-04 04:21:02'),
(24, 9, 8, NULL, NULL, 'SISTEMA', '¿Qué fracción es equivalente a 1/2?', 'Al multiplicar numerador y denominador por 2 obtenemos 2/4.', 'Dificil', 'Activo', '2026-12-04 04:21:02'),
(25, 9, 8, NULL, NULL, 'SISTEMA', '¿Cuál es el área de un rectángulo de 8 cm por 5 cm?', 'El área es base por altura: 8 × 5 = 40 cm².', 'Facil', 'Activo', '2026-12-04 04:21:02'),
(26, 9, 8, NULL, NULL, 'SISTEMA', '¿Cuánto es el 25 % de 200?', '25 % equivale a una cuarta parte; 200 ÷ 4 = 50.', 'Intermedio', 'Activo', '2026-12-04 04:21:02'),
(27, 9, 8, NULL, NULL, 'SISTEMA', '¿Cuál es la raíz cuadrada de 144?', '12 × 12 = 144.', 'Dificil', 'Activo', '2026-12-04 04:21:02'),
(28, 9, 8, NULL, NULL, 'SISTEMA', '¿Cuál es la suma de los ángulos interiores de un triángulo?', 'La suma de los ángulos interiores de todo triángulo es 180°.', 'Facil', 'Activo', '2026-12-04 04:21:02'),
(29, 9, 8, NULL, NULL, 'SISTEMA', 'Si un producto cuesta S/ 80 y tiene 10 % de descuento, ¿cuánto se descuenta?', 'El 10 % de 80 es 0,10 × 80 = 8.', 'Intermedio', 'Activo', '2026-12-04 04:21:02'),
(30, 9, 8, NULL, NULL, 'SISTEMA', '¿Cuál es la media de 4, 6 y 8?', 'La media es (4 + 6 + 8) ÷ 3 = 6.', 'Dificil', 'Activo', '2026-12-04 04:21:02'),
(31, 9, 9, NULL, NULL, 'SISTEMA', '¿Cuánto es 18 + 27?', 'Se suman las unidades y las decenas: 18 + 27 = 45.', 'Facil', 'Activo', '2026-12-04 04:21:02'),
(32, 9, 9, NULL, NULL, 'SISTEMA', '¿Cuál es el resultado de 9 × 7?', 'Multiplicar 9 por 7 da 63.', 'Intermedio', 'Activo', '2026-12-04 04:21:02'),
(33, 9, 9, NULL, NULL, 'SISTEMA', '¿Cuál es el valor de x si x + 12 = 30?', 'Restamos 12 a ambos lados: x = 30 − 12.', 'Dificil', 'Activo', '2026-12-04 04:21:02'),
(34, 9, 9, NULL, NULL, 'SISTEMA', '¿Qué fracción es equivalente a 1/2?', 'Al multiplicar numerador y denominador por 2 obtenemos 2/4.', 'Facil', 'Activo', '2026-12-04 04:21:02'),
(35, 9, 9, NULL, NULL, 'SISTEMA', '¿Cuál es el área de un rectángulo de 8 cm por 5 cm?', 'El área es base por altura: 8 × 5 = 40 cm².', 'Intermedio', 'Activo', '2026-12-04 04:21:02'),
(36, 9, 9, NULL, NULL, 'SISTEMA', '¿Cuánto es el 25 % de 200?', '25 % equivale a una cuarta parte; 200 ÷ 4 = 50.', 'Dificil', 'Activo', '2026-12-04 04:21:02'),
(37, 9, 9, NULL, NULL, 'SISTEMA', '¿Cuál es la raíz cuadrada de 144?', '12 × 12 = 144.', 'Facil', 'Activo', '2026-12-04 04:21:02'),
(38, 9, 9, NULL, NULL, 'SISTEMA', '¿Cuál es la suma de los ángulos interiores de un triángulo?', 'La suma de los ángulos interiores de todo triángulo es 180°.', 'Intermedio', 'Activo', '2026-12-04 04:21:02'),
(39, 9, 9, NULL, NULL, 'SISTEMA', 'Si un producto cuesta S/ 80 y tiene 10 % de descuento, ¿cuánto se descuenta?', 'El 10 % de 80 es 0,10 × 80 = 8.', 'Dificil', 'Activo', '2026-12-04 04:21:02'),
(40, 9, 9, NULL, NULL, 'SISTEMA', '¿Cuál es la media de 4, 6 y 8?', 'La media es (4 + 6 + 8) ÷ 3 = 6.', 'Facil', 'Activo', '2026-12-04 04:21:02'),
(41, 9, 10, NULL, NULL, 'SISTEMA', '¿Cuánto es 18 + 27?', 'Se suman las unidades y las decenas: 18 + 27 = 45.', 'Intermedio', 'Activo', '2026-12-04 04:21:02'),
(42, 9, 10, NULL, NULL, 'SISTEMA', '¿Cuál es el resultado de 9 × 7?', 'Multiplicar 9 por 7 da 63.', 'Dificil', 'Activo', '2026-12-04 04:21:02'),
(43, 9, 10, NULL, NULL, 'SISTEMA', '¿Cuál es el valor de x si x + 12 = 30?', 'Restamos 12 a ambos lados: x = 30 − 12.', 'Facil', 'Activo', '2026-12-04 04:21:02'),
(44, 9, 10, NULL, NULL, 'SISTEMA', '¿Qué fracción es equivalente a 1/2?', 'Al multiplicar numerador y denominador por 2 obtenemos 2/4.', 'Intermedio', 'Activo', '2026-12-04 04:21:02'),
(45, 9, 10, NULL, NULL, 'SISTEMA', '¿Cuál es el área de un rectángulo de 8 cm por 5 cm?', 'El área es base por altura: 8 × 5 = 40 cm².', 'Dificil', 'Activo', '2026-12-04 04:21:02'),
(46, 9, 10, NULL, NULL, 'SISTEMA', '¿Cuánto es el 25 % de 200?', '25 % equivale a una cuarta parte; 200 ÷ 4 = 50.', 'Facil', 'Activo', '2026-12-04 04:21:02'),
(47, 9, 10, NULL, NULL, 'SISTEMA', '¿Cuál es la raíz cuadrada de 144?', '12 × 12 = 144.', 'Intermedio', 'Activo', '2026-12-04 04:21:02'),
(48, 9, 10, NULL, NULL, 'SISTEMA', '¿Cuál es la suma de los ángulos interiores de un triángulo?', 'La suma de los ángulos interiores de todo triángulo es 180°.', 'Dificil', 'Activo', '2026-12-04 04:21:02'),
(49, 9, 10, NULL, NULL, 'SISTEMA', 'Si un producto cuesta S/ 80 y tiene 10 % de descuento, ¿cuánto se descuenta?', 'El 10 % de 80 es 0,10 × 80 = 8.', 'Facil', 'Activo', '2026-12-04 04:21:02'),
(50, 9, 10, NULL, NULL, 'SISTEMA', '¿Cuál es la media de 4, 6 y 8?', 'La media es (4 + 6 + 8) ÷ 3 = 6.', 'Intermedio', 'Activo', '2026-12-04 04:21:02'),
(51, 10, 6, NULL, NULL, 'SISTEMA', '¿Cuál es el sujeto en la oración «Los estudiantes leen un libro»?', 'El sujeto indica quién realiza la acción.', 'Facil', 'Activo', '2026-12-04 04:21:03'),
(52, 10, 6, NULL, NULL, 'SISTEMA', '¿Cuál es un sinónimo de «alegre»?', 'Feliz y alegre tienen significados semejantes.', 'Intermedio', 'Activo', '2026-12-04 04:21:03'),
(53, 10, 6, NULL, NULL, 'SISTEMA', '¿Qué signo se utiliza para cerrar una pregunta directa?', 'Las preguntas directas se escriben entre signos de interrogación.', 'Dificil', 'Activo', '2026-12-04 04:21:03'),
(54, 10, 6, NULL, NULL, 'SISTEMA', '¿Cuál de estas palabras es un sustantivo?', 'Montaña nombra un lugar o elemento geográfico.', 'Facil', 'Activo', '2026-12-04 04:21:03'),
(55, 10, 6, NULL, NULL, 'SISTEMA', '¿Qué tipo de texto busca convencer al lector?', 'El texto argumentativo presenta razones para defender una postura.', 'Intermedio', 'Activo', '2026-12-04 04:21:03'),
(56, 10, 6, NULL, NULL, 'SISTEMA', '¿Cuál es el antónimo de «generoso»?', 'Egoísta expresa una actitud opuesta a generoso.', 'Dificil', 'Activo', '2026-12-04 04:21:03'),
(57, 10, 6, NULL, NULL, 'SISTEMA', '¿Qué palabra está correctamente tildada?', 'Árbol es una palabra grave terminada en consonante distinta de n o s.', 'Facil', 'Activo', '2026-12-04 04:21:03'),
(58, 10, 6, NULL, NULL, 'SISTEMA', '¿Qué elemento comunica la idea principal de un párrafo?', 'La oración temática expresa la idea central que desarrolla el párrafo.', 'Intermedio', 'Activo', '2026-12-04 04:21:03'),
(59, 10, 6, NULL, NULL, 'SISTEMA', '¿Cuál es el propósito principal de una noticia?', 'La noticia comunica hechos de interés público.', 'Dificil', 'Activo', '2026-12-04 04:21:03'),
(60, 10, 6, NULL, NULL, 'SISTEMA', '¿Qué conector expresa causa?', 'Porque introduce la razón o causa de algo.', 'Facil', 'Activo', '2026-12-04 04:21:03'),
(61, 10, 7, NULL, NULL, 'SISTEMA', '¿Cuál es el sujeto en la oración «Los estudiantes leen un libro»?', 'El sujeto indica quién realiza la acción.', 'Intermedio', 'Activo', '2026-12-04 04:21:03'),
(62, 10, 7, NULL, NULL, 'SISTEMA', '¿Cuál es un sinónimo de «alegre»?', 'Feliz y alegre tienen significados semejantes.', 'Dificil', 'Activo', '2026-12-04 04:21:03'),
(63, 10, 7, NULL, NULL, 'SISTEMA', '¿Qué signo se utiliza para cerrar una pregunta directa?', 'Las preguntas directas se escriben entre signos de interrogación.', 'Facil', 'Activo', '2026-12-04 04:21:03'),
(64, 10, 7, NULL, NULL, 'SISTEMA', '¿Cuál de estas palabras es un sustantivo?', 'Montaña nombra un lugar o elemento geográfico.', 'Intermedio', 'Activo', '2026-12-04 04:21:03'),
(65, 10, 7, NULL, NULL, 'SISTEMA', '¿Qué tipo de texto busca convencer al lector?', 'El texto argumentativo presenta razones para defender una postura.', 'Dificil', 'Activo', '2026-12-04 04:21:03'),
(66, 10, 7, NULL, NULL, 'SISTEMA', '¿Cuál es el antónimo de «generoso»?', 'Egoísta expresa una actitud opuesta a generoso.', 'Facil', 'Activo', '2026-12-04 04:21:03'),
(67, 10, 7, NULL, NULL, 'SISTEMA', '¿Qué palabra está correctamente tildada?', 'Árbol es una palabra grave terminada en consonante distinta de n o s.', 'Intermedio', 'Activo', '2026-12-04 04:21:03'),
(68, 10, 7, NULL, NULL, 'SISTEMA', '¿Qué elemento comunica la idea principal de un párrafo?', 'La oración temática expresa la idea central que desarrolla el párrafo.', 'Dificil', 'Activo', '2026-12-04 04:21:03'),
(69, 10, 7, NULL, NULL, 'SISTEMA', '¿Cuál es el propósito principal de una noticia?', 'La noticia comunica hechos de interés público.', 'Facil', 'Activo', '2026-12-04 04:21:03'),
(70, 10, 7, NULL, NULL, 'SISTEMA', '¿Qué conector expresa causa?', 'Porque introduce la razón o causa de algo.', 'Intermedio', 'Activo', '2026-12-04 04:21:03'),
(71, 10, 8, NULL, NULL, 'SISTEMA', '¿Cuál es el sujeto en la oración «Los estudiantes leen un libro»?', 'El sujeto indica quién realiza la acción.', 'Dificil', 'Activo', '2026-12-04 04:21:03'),
(72, 10, 8, NULL, NULL, 'SISTEMA', '¿Cuál es un sinónimo de «alegre»?', 'Feliz y alegre tienen significados semejantes.', 'Facil', 'Activo', '2026-12-04 04:21:03'),
(73, 10, 8, NULL, NULL, 'SISTEMA', '¿Qué signo se utiliza para cerrar una pregunta directa?', 'Las preguntas directas se escriben entre signos de interrogación.', 'Intermedio', 'Activo', '2026-12-04 04:21:03'),
(74, 10, 8, NULL, NULL, 'SISTEMA', '¿Cuál de estas palabras es un sustantivo?', 'Montaña nombra un lugar o elemento geográfico.', 'Dificil', 'Activo', '2026-12-04 04:21:03'),
(75, 10, 8, NULL, NULL, 'SISTEMA', '¿Qué tipo de texto busca convencer al lector?', 'El texto argumentativo presenta razones para defender una postura.', 'Facil', 'Activo', '2026-12-04 04:21:03'),
(76, 10, 8, NULL, NULL, 'SISTEMA', '¿Cuál es el antónimo de «generoso»?', 'Egoísta expresa una actitud opuesta a generoso.', 'Intermedio', 'Activo', '2026-12-04 04:21:03'),
(77, 10, 8, NULL, NULL, 'SISTEMA', '¿Qué palabra está correctamente tildada?', 'Árbol es una palabra grave terminada en consonante distinta de n o s.', 'Dificil', 'Activo', '2026-12-04 04:21:03'),
(78, 10, 8, NULL, NULL, 'SISTEMA', '¿Qué elemento comunica la idea principal de un párrafo?', 'La oración temática expresa la idea central que desarrolla el párrafo.', 'Facil', 'Activo', '2026-12-04 04:21:03'),
(79, 10, 8, NULL, NULL, 'SISTEMA', '¿Cuál es el propósito principal de una noticia?', 'La noticia comunica hechos de interés público.', 'Intermedio', 'Activo', '2026-12-04 04:21:03'),
(80, 10, 8, NULL, NULL, 'SISTEMA', '¿Qué conector expresa causa?', 'Porque introduce la razón o causa de algo.', 'Dificil', 'Activo', '2026-12-04 04:21:03'),
(81, 10, 9, NULL, NULL, 'SISTEMA', '¿Cuál es el sujeto en la oración «Los estudiantes leen un libro»?', 'El sujeto indica quién realiza la acción.', 'Facil', 'Activo', '2026-12-04 04:21:03'),
(82, 10, 9, NULL, NULL, 'SISTEMA', '¿Cuál es un sinónimo de «alegre»?', 'Feliz y alegre tienen significados semejantes.', 'Intermedio', 'Activo', '2026-12-04 04:21:03'),
(83, 10, 9, NULL, NULL, 'SISTEMA', '¿Qué signo se utiliza para cerrar una pregunta directa?', 'Las preguntas directas se escriben entre signos de interrogación.', 'Dificil', 'Activo', '2026-12-04 04:21:03'),
(84, 10, 9, NULL, NULL, 'SISTEMA', '¿Cuál de estas palabras es un sustantivo?', 'Montaña nombra un lugar o elemento geográfico.', 'Facil', 'Activo', '2026-12-04 04:21:03'),
(85, 10, 9, NULL, NULL, 'SISTEMA', '¿Qué tipo de texto busca convencer al lector?', 'El texto argumentativo presenta razones para defender una postura.', 'Intermedio', 'Activo', '2026-12-04 04:21:03'),
(86, 10, 9, NULL, NULL, 'SISTEMA', '¿Cuál es el antónimo de «generoso»?', 'Egoísta expresa una actitud opuesta a generoso.', 'Dificil', 'Activo', '2026-12-04 04:21:03'),
(87, 10, 9, NULL, NULL, 'SISTEMA', '¿Qué palabra está correctamente tildada?', 'Árbol es una palabra grave terminada en consonante distinta de n o s.', 'Facil', 'Activo', '2026-12-04 04:21:03'),
(88, 10, 9, NULL, NULL, 'SISTEMA', '¿Qué elemento comunica la idea principal de un párrafo?', 'La oración temática expresa la idea central que desarrolla el párrafo.', 'Intermedio', 'Activo', '2026-12-04 04:21:03'),
(89, 10, 9, NULL, NULL, 'SISTEMA', '¿Cuál es el propósito principal de una noticia?', 'La noticia comunica hechos de interés público.', 'Dificil', 'Activo', '2026-12-04 04:21:03'),
(90, 10, 9, NULL, NULL, 'SISTEMA', '¿Qué conector expresa causa?', 'Porque introduce la razón o causa de algo.', 'Facil', 'Activo', '2026-12-04 04:21:03'),
(91, 10, 10, NULL, NULL, 'SISTEMA', '¿Cuál es el sujeto en la oración «Los estudiantes leen un libro»?', 'El sujeto indica quién realiza la acción.', 'Intermedio', 'Activo', '2026-12-04 04:21:03'),
(92, 10, 10, NULL, NULL, 'SISTEMA', '¿Cuál es un sinónimo de «alegre»?', 'Feliz y alegre tienen significados semejantes.', 'Dificil', 'Activo', '2026-12-04 04:21:03'),
(93, 10, 10, NULL, NULL, 'SISTEMA', '¿Qué signo se utiliza para cerrar una pregunta directa?', 'Las preguntas directas se escriben entre signos de interrogación.', 'Facil', 'Activo', '2026-12-04 04:21:03'),
(94, 10, 10, NULL, NULL, 'SISTEMA', '¿Cuál de estas palabras es un sustantivo?', 'Montaña nombra un lugar o elemento geográfico.', 'Intermedio', 'Activo', '2026-12-04 04:21:03'),
(95, 10, 10, NULL, NULL, 'SISTEMA', '¿Qué tipo de texto busca convencer al lector?', 'El texto argumentativo presenta razones para defender una postura.', 'Dificil', 'Activo', '2026-12-04 04:21:03'),
(96, 10, 10, NULL, NULL, 'SISTEMA', '¿Cuál es el antónimo de «generoso»?', 'Egoísta expresa una actitud opuesta a generoso.', 'Facil', 'Activo', '2026-12-04 04:21:03'),
(97, 10, 10, NULL, NULL, 'SISTEMA', '¿Qué palabra está correctamente tildada?', 'Árbol es una palabra grave terminada en consonante distinta de n o s.', 'Intermedio', 'Activo', '2026-12-04 04:21:03'),
(98, 10, 10, NULL, NULL, 'SISTEMA', '¿Qué elemento comunica la idea principal de un párrafo?', 'La oración temática expresa la idea central que desarrolla el párrafo.', 'Dificil', 'Activo', '2026-12-04 04:21:03'),
(99, 10, 10, NULL, NULL, 'SISTEMA', '¿Cuál es el propósito principal de una noticia?', 'La noticia comunica hechos de interés público.', 'Facil', 'Activo', '2026-12-04 04:21:03'),
(100, 10, 10, NULL, NULL, 'SISTEMA', '¿Qué conector expresa causa?', 'Porque introduce la razón o causa de algo.', 'Intermedio', 'Activo', '2026-12-04 04:21:03'),
(101, 11, 6, NULL, NULL, 'SISTEMA', '¿Qué órgano bombea la sangre por el cuerpo?', 'El corazón impulsa la sangre a través del sistema circulatorio.', 'Facil', 'Activo', '2026-12-04 04:21:03'),
(102, 11, 6, NULL, NULL, 'SISTEMA', '¿Qué gas absorben las plantas durante la fotosíntesis?', 'Las plantas utilizan dióxido de carbono, agua y luz para producir alimento.', 'Intermedio', 'Activo', '2026-12-04 04:21:04'),
(103, 11, 6, NULL, NULL, 'SISTEMA', '¿Cuál es la unidad básica de los seres vivos?', 'Todos los seres vivos están formados por una o más células.', 'Dificil', 'Activo', '2026-12-04 04:21:04'),
(104, 11, 6, NULL, NULL, 'SISTEMA', '¿A qué temperatura hierve el agua al nivel del mar?', 'A presión atmosférica normal, el agua hierve aproximadamente a 100 °C.', 'Facil', 'Activo', '2026-12-04 04:21:04'),
(105, 11, 6, NULL, NULL, 'SISTEMA', '¿Qué planeta es conocido como el planeta rojo?', 'El óxido de hierro de su superficie le da a Marte un tono rojizo.', 'Intermedio', 'Activo', '2026-12-04 04:21:04'),
(106, 11, 6, NULL, NULL, 'SISTEMA', '¿Qué fuerza atrae los objetos hacia la Tierra?', 'La gravedad es la fuerza de atracción entre cuerpos con masa.', 'Dificil', 'Activo', '2026-12-04 04:21:04'),
(107, 11, 6, NULL, NULL, 'SISTEMA', '¿Qué sistema del cuerpo coordina respuestas y movimientos?', 'El sistema nervioso recibe información y coordina respuestas.', 'Facil', 'Activo', '2026-12-04 04:21:04'),
(108, 11, 6, NULL, NULL, 'SISTEMA', '¿Cuál es una fuente de energía renovable?', 'La energía solar proviene del Sol y se renueva continuamente.', 'Intermedio', 'Activo', '2026-12-04 04:21:04'),
(109, 11, 6, NULL, NULL, 'SISTEMA', '¿Qué cambio de estado ocurre cuando el hielo se convierte en agua?', 'La fusión es el paso del estado sólido al líquido.', 'Dificil', 'Activo', '2026-12-04 04:21:04'),
(110, 11, 6, NULL, NULL, 'SISTEMA', '¿Qué molécula contiene la información hereditaria?', 'El ADN almacena la información genética de los seres vivos.', 'Facil', 'Activo', '2026-12-04 04:21:04'),
(111, 11, 7, NULL, NULL, 'SISTEMA', '¿Qué órgano bombea la sangre por el cuerpo?', 'El corazón impulsa la sangre a través del sistema circulatorio.', 'Intermedio', 'Activo', '2026-12-04 04:21:04'),
(112, 11, 7, NULL, NULL, 'SISTEMA', '¿Qué gas absorben las plantas durante la fotosíntesis?', 'Las plantas utilizan dióxido de carbono, agua y luz para producir alimento.', 'Dificil', 'Activo', '2026-12-04 04:21:04'),
(113, 11, 7, NULL, NULL, 'SISTEMA', '¿Cuál es la unidad básica de los seres vivos?', 'Todos los seres vivos están formados por una o más células.', 'Facil', 'Activo', '2026-12-04 04:21:04'),
(114, 11, 7, NULL, NULL, 'SISTEMA', '¿A qué temperatura hierve el agua al nivel del mar?', 'A presión atmosférica normal, el agua hierve aproximadamente a 100 °C.', 'Intermedio', 'Activo', '2026-12-04 04:21:04'),
(115, 11, 7, NULL, NULL, 'SISTEMA', '¿Qué planeta es conocido como el planeta rojo?', 'El óxido de hierro de su superficie le da a Marte un tono rojizo.', 'Dificil', 'Activo', '2026-12-04 04:21:04'),
(116, 11, 7, NULL, NULL, 'SISTEMA', '¿Qué fuerza atrae los objetos hacia la Tierra?', 'La gravedad es la fuerza de atracción entre cuerpos con masa.', 'Facil', 'Activo', '2026-12-04 04:21:04'),
(117, 11, 7, NULL, NULL, 'SISTEMA', '¿Qué sistema del cuerpo coordina respuestas y movimientos?', 'El sistema nervioso recibe información y coordina respuestas.', 'Intermedio', 'Activo', '2026-12-04 04:21:04'),
(118, 11, 7, NULL, NULL, 'SISTEMA', '¿Cuál es una fuente de energía renovable?', 'La energía solar proviene del Sol y se renueva continuamente.', 'Dificil', 'Activo', '2026-12-04 04:21:04'),
(119, 11, 7, NULL, NULL, 'SISTEMA', '¿Qué cambio de estado ocurre cuando el hielo se convierte en agua?', 'La fusión es el paso del estado sólido al líquido.', 'Facil', 'Activo', '2026-12-04 04:21:04'),
(120, 11, 7, NULL, NULL, 'SISTEMA', '¿Qué molécula contiene la información hereditaria?', 'El ADN almacena la información genética de los seres vivos.', 'Intermedio', 'Activo', '2026-12-04 04:21:04'),
(121, 11, 8, NULL, NULL, 'SISTEMA', '¿Qué órgano bombea la sangre por el cuerpo?', 'El corazón impulsa la sangre a través del sistema circulatorio.', 'Dificil', 'Activo', '2026-12-04 04:21:04'),
(122, 11, 8, NULL, NULL, 'SISTEMA', '¿Qué gas absorben las plantas durante la fotosíntesis?', 'Las plantas utilizan dióxido de carbono, agua y luz para producir alimento.', 'Facil', 'Activo', '2026-12-04 04:21:04'),
(123, 11, 8, NULL, NULL, 'SISTEMA', '¿Cuál es la unidad básica de los seres vivos?', 'Todos los seres vivos están formados por una o más células.', 'Intermedio', 'Activo', '2026-12-04 04:21:04'),
(124, 11, 8, NULL, NULL, 'SISTEMA', '¿A qué temperatura hierve el agua al nivel del mar?', 'A presión atmosférica normal, el agua hierve aproximadamente a 100 °C.', 'Dificil', 'Activo', '2026-12-04 04:21:04'),
(125, 11, 8, NULL, NULL, 'SISTEMA', '¿Qué planeta es conocido como el planeta rojo?', 'El óxido de hierro de su superficie le da a Marte un tono rojizo.', 'Facil', 'Activo', '2026-12-04 04:21:04'),
(126, 11, 8, NULL, NULL, 'SISTEMA', '¿Qué fuerza atrae los objetos hacia la Tierra?', 'La gravedad es la fuerza de atracción entre cuerpos con masa.', 'Intermedio', 'Activo', '2026-12-04 04:21:04'),
(127, 11, 8, NULL, NULL, 'SISTEMA', '¿Qué sistema del cuerpo coordina respuestas y movimientos?', 'El sistema nervioso recibe información y coordina respuestas.', 'Dificil', 'Activo', '2026-12-04 04:21:04'),
(128, 11, 8, NULL, NULL, 'SISTEMA', '¿Cuál es una fuente de energía renovable?', 'La energía solar proviene del Sol y se renueva continuamente.', 'Facil', 'Activo', '2026-12-04 04:21:04'),
(129, 11, 8, NULL, NULL, 'SISTEMA', '¿Qué cambio de estado ocurre cuando el hielo se convierte en agua?', 'La fusión es el paso del estado sólido al líquido.', 'Intermedio', 'Activo', '2026-12-04 04:21:04'),
(130, 11, 8, NULL, NULL, 'SISTEMA', '¿Qué molécula contiene la información hereditaria?', 'El ADN almacena la información genética de los seres vivos.', 'Dificil', 'Activo', '2026-12-04 04:21:04'),
(131, 11, 9, NULL, NULL, 'SISTEMA', '¿Qué órgano bombea la sangre por el cuerpo?', 'El corazón impulsa la sangre a través del sistema circulatorio.', 'Facil', 'Activo', '2026-12-04 04:21:04'),
(132, 11, 9, NULL, NULL, 'SISTEMA', '¿Qué gas absorben las plantas durante la fotosíntesis?', 'Las plantas utilizan dióxido de carbono, agua y luz para producir alimento.', 'Intermedio', 'Activo', '2026-12-04 04:21:04'),
(133, 11, 9, NULL, NULL, 'SISTEMA', '¿Cuál es la unidad básica de los seres vivos?', 'Todos los seres vivos están formados por una o más células.', 'Dificil', 'Activo', '2026-12-04 04:21:04'),
(134, 11, 9, NULL, NULL, 'SISTEMA', '¿A qué temperatura hierve el agua al nivel del mar?', 'A presión atmosférica normal, el agua hierve aproximadamente a 100 °C.', 'Facil', 'Activo', '2026-12-04 04:21:04'),
(135, 11, 9, NULL, NULL, 'SISTEMA', '¿Qué planeta es conocido como el planeta rojo?', 'El óxido de hierro de su superficie le da a Marte un tono rojizo.', 'Intermedio', 'Activo', '2026-12-04 04:21:04'),
(136, 11, 9, NULL, NULL, 'SISTEMA', '¿Qué fuerza atrae los objetos hacia la Tierra?', 'La gravedad es la fuerza de atracción entre cuerpos con masa.', 'Dificil', 'Activo', '2026-12-04 04:21:04'),
(137, 11, 9, NULL, NULL, 'SISTEMA', '¿Qué sistema del cuerpo coordina respuestas y movimientos?', 'El sistema nervioso recibe información y coordina respuestas.', 'Facil', 'Activo', '2026-12-04 04:21:05'),
(138, 11, 9, NULL, NULL, 'SISTEMA', '¿Cuál es una fuente de energía renovable?', 'La energía solar proviene del Sol y se renueva continuamente.', 'Intermedio', 'Activo', '2026-12-04 04:21:05'),
(139, 11, 9, NULL, NULL, 'SISTEMA', '¿Qué cambio de estado ocurre cuando el hielo se convierte en agua?', 'La fusión es el paso del estado sólido al líquido.', 'Dificil', 'Activo', '2026-12-04 04:21:05'),
(140, 11, 9, NULL, NULL, 'SISTEMA', '¿Qué molécula contiene la información hereditaria?', 'El ADN almacena la información genética de los seres vivos.', 'Facil', 'Activo', '2026-12-04 04:21:05'),
(141, 11, 10, NULL, NULL, 'SISTEMA', '¿Qué órgano bombea la sangre por el cuerpo?', 'El corazón impulsa la sangre a través del sistema circulatorio.', 'Intermedio', 'Activo', '2026-12-04 04:21:05'),
(142, 11, 10, NULL, NULL, 'SISTEMA', '¿Qué gas absorben las plantas durante la fotosíntesis?', 'Las plantas utilizan dióxido de carbono, agua y luz para producir alimento.', 'Dificil', 'Activo', '2026-12-04 04:21:05'),
(143, 11, 10, NULL, NULL, 'SISTEMA', '¿Cuál es la unidad básica de los seres vivos?', 'Todos los seres vivos están formados por una o más células.', 'Facil', 'Activo', '2026-12-04 04:21:05'),
(144, 11, 10, NULL, NULL, 'SISTEMA', '¿A qué temperatura hierve el agua al nivel del mar?', 'A presión atmosférica normal, el agua hierve aproximadamente a 100 °C.', 'Intermedio', 'Activo', '2026-12-04 04:21:05'),
(145, 11, 10, NULL, NULL, 'SISTEMA', '¿Qué planeta es conocido como el planeta rojo?', 'El óxido de hierro de su superficie le da a Marte un tono rojizo.', 'Dificil', 'Activo', '2026-12-04 04:21:05'),
(146, 11, 10, NULL, NULL, 'SISTEMA', '¿Qué fuerza atrae los objetos hacia la Tierra?', 'La gravedad es la fuerza de atracción entre cuerpos con masa.', 'Facil', 'Activo', '2026-12-04 04:21:05'),
(147, 11, 10, NULL, NULL, 'SISTEMA', '¿Qué sistema del cuerpo coordina respuestas y movimientos?', 'El sistema nervioso recibe información y coordina respuestas.', 'Intermedio', 'Activo', '2026-12-04 04:21:05'),
(148, 11, 10, NULL, NULL, 'SISTEMA', '¿Cuál es una fuente de energía renovable?', 'La energía solar proviene del Sol y se renueva continuamente.', 'Dificil', 'Activo', '2026-12-04 04:21:05'),
(149, 11, 10, NULL, NULL, 'SISTEMA', '¿Qué cambio de estado ocurre cuando el hielo se convierte en agua?', 'La fusión es el paso del estado sólido al líquido.', 'Facil', 'Activo', '2026-12-04 04:21:05'),
(150, 11, 10, NULL, NULL, 'SISTEMA', '¿Qué molécula contiene la información hereditaria?', 'El ADN almacena la información genética de los seres vivos.', 'Intermedio', 'Activo', '2026-12-04 04:21:05'),
(151, 12, 6, NULL, NULL, 'SISTEMA', '¿Cuál es la capital del Perú?', 'Lima es la capital de la República del Perú.', 'Facil', 'Activo', '2026-12-04 04:21:05'),
(152, 12, 6, NULL, NULL, 'SISTEMA', '¿En qué continente se encuentra el Perú?', 'El Perú está ubicado en la parte occidental de América del Sur.', 'Intermedio', 'Activo', '2026-12-04 04:21:05'),
(153, 12, 6, NULL, NULL, 'SISTEMA', '¿Qué civilización construyó Machu Picchu?', 'Machu Picchu fue una importante construcción del Imperio inca.', 'Dificil', 'Activo', '2026-12-04 04:21:05'),
(154, 12, 6, NULL, NULL, 'SISTEMA', '¿Qué océano baña las costas del Perú?', 'El litoral peruano limita con el océano Pacífico.', 'Facil', 'Activo', '2026-12-04 04:21:05'),
(155, 12, 6, NULL, NULL, 'SISTEMA', '¿Qué documento contiene las normas fundamentales del Estado peruano?', 'La Constitución establece la organización del Estado y los derechos fundamentales.', 'Intermedio', 'Activo', '2026-12-04 04:21:05'),
(156, 12, 6, NULL, NULL, 'SISTEMA', '¿Qué actividad económica consiste en cultivar la tierra?', 'La agricultura produce alimentos y materias primas mediante el cultivo.', 'Dificil', 'Activo', '2026-12-04 04:21:05'),
(157, 12, 6, NULL, NULL, 'SISTEMA', '¿Qué línea imaginaria divide la Tierra en hemisferio norte y sur?', 'El ecuador divide la Tierra en hemisferios norte y sur.', 'Facil', 'Activo', '2026-12-04 04:21:05'),
(158, 12, 6, NULL, NULL, 'SISTEMA', '¿En qué año se proclamó la independencia del Perú?', 'La proclamación de la independencia se realizó el 28 de julio de 1821.', 'Intermedio', 'Activo', '2026-12-04 04:21:05'),
(159, 12, 6, NULL, NULL, 'SISTEMA', '¿Cuál es una función del municipio?', 'Los gobiernos locales atienden necesidades y servicios de su comunidad.', 'Dificil', 'Activo', '2026-12-04 04:21:05'),
(160, 12, 6, NULL, NULL, 'SISTEMA', '¿Qué recurso permite representar lugares mediante símbolos y escala?', 'Los mapas representan espacios geográficos usando escala y símbolos.', 'Facil', 'Activo', '2026-12-04 04:21:05'),
(161, 12, 7, NULL, NULL, 'SISTEMA', '¿Cuál es la capital del Perú?', 'Lima es la capital de la República del Perú.', 'Intermedio', 'Activo', '2026-12-04 04:21:05'),
(162, 12, 7, NULL, NULL, 'SISTEMA', '¿En qué continente se encuentra el Perú?', 'El Perú está ubicado en la parte occidental de América del Sur.', 'Dificil', 'Activo', '2026-12-04 04:21:05'),
(163, 12, 7, NULL, NULL, 'SISTEMA', '¿Qué civilización construyó Machu Picchu?', 'Machu Picchu fue una importante construcción del Imperio inca.', 'Facil', 'Activo', '2026-12-04 04:21:05'),
(164, 12, 7, NULL, NULL, 'SISTEMA', '¿Qué océano baña las costas del Perú?', 'El litoral peruano limita con el océano Pacífico.', 'Intermedio', 'Activo', '2026-12-04 04:21:05'),
(165, 12, 7, NULL, NULL, 'SISTEMA', '¿Qué documento contiene las normas fundamentales del Estado peruano?', 'La Constitución establece la organización del Estado y los derechos fundamentales.', 'Dificil', 'Activo', '2026-12-04 04:21:05'),
(166, 12, 7, NULL, NULL, 'SISTEMA', '¿Qué actividad económica consiste en cultivar la tierra?', 'La agricultura produce alimentos y materias primas mediante el cultivo.', 'Facil', 'Activo', '2026-12-04 04:21:05'),
(167, 12, 7, NULL, NULL, 'SISTEMA', '¿Qué línea imaginaria divide la Tierra en hemisferio norte y sur?', 'El ecuador divide la Tierra en hemisferios norte y sur.', 'Intermedio', 'Activo', '2026-12-04 04:21:05'),
(168, 12, 7, NULL, NULL, 'SISTEMA', '¿En qué año se proclamó la independencia del Perú?', 'La proclamación de la independencia se realizó el 28 de julio de 1821.', 'Dificil', 'Activo', '2026-12-04 04:21:05'),
(169, 12, 7, NULL, NULL, 'SISTEMA', '¿Cuál es una función del municipio?', 'Los gobiernos locales atienden necesidades y servicios de su comunidad.', 'Facil', 'Activo', '2026-12-04 04:21:05'),
(170, 12, 7, NULL, NULL, 'SISTEMA', '¿Qué recurso permite representar lugares mediante símbolos y escala?', 'Los mapas representan espacios geográficos usando escala y símbolos.', 'Intermedio', 'Activo', '2026-12-04 04:21:05'),
(171, 12, 8, NULL, NULL, 'SISTEMA', '¿Cuál es la capital del Perú?', 'Lima es la capital de la República del Perú.', 'Dificil', 'Activo', '2026-12-04 04:21:05'),
(172, 12, 8, NULL, NULL, 'SISTEMA', '¿En qué continente se encuentra el Perú?', 'El Perú está ubicado en la parte occidental de América del Sur.', 'Facil', 'Activo', '2026-12-04 04:21:05'),
(173, 12, 8, NULL, NULL, 'SISTEMA', '¿Qué civilización construyó Machu Picchu?', 'Machu Picchu fue una importante construcción del Imperio inca.', 'Intermedio', 'Activo', '2026-12-04 04:21:05'),
(174, 12, 8, NULL, NULL, 'SISTEMA', '¿Qué océano baña las costas del Perú?', 'El litoral peruano limita con el océano Pacífico.', 'Dificil', 'Activo', '2026-12-04 04:21:05'),
(175, 12, 8, NULL, NULL, 'SISTEMA', '¿Qué documento contiene las normas fundamentales del Estado peruano?', 'La Constitución establece la organización del Estado y los derechos fundamentales.', 'Facil', 'Activo', '2026-12-04 04:21:05'),
(176, 12, 8, NULL, NULL, 'SISTEMA', '¿Qué actividad económica consiste en cultivar la tierra?', 'La agricultura produce alimentos y materias primas mediante el cultivo.', 'Intermedio', 'Activo', '2026-12-04 04:21:05'),
(177, 12, 8, NULL, NULL, 'SISTEMA', '¿Qué línea imaginaria divide la Tierra en hemisferio norte y sur?', 'El ecuador divide la Tierra en hemisferios norte y sur.', 'Dificil', 'Activo', '2026-12-04 04:21:05'),
(178, 12, 8, NULL, NULL, 'SISTEMA', '¿En qué año se proclamó la independencia del Perú?', 'La proclamación de la independencia se realizó el 28 de julio de 1821.', 'Facil', 'Activo', '2026-12-04 04:21:05'),
(179, 12, 8, NULL, NULL, 'SISTEMA', '¿Cuál es una función del municipio?', 'Los gobiernos locales atienden necesidades y servicios de su comunidad.', 'Intermedio', 'Activo', '2026-12-04 04:21:05'),
(180, 12, 8, NULL, NULL, 'SISTEMA', '¿Qué recurso permite representar lugares mediante símbolos y escala?', 'Los mapas representan espacios geográficos usando escala y símbolos.', 'Dificil', 'Activo', '2026-12-04 04:21:05'),
(181, 12, 9, NULL, NULL, 'SISTEMA', '¿Cuál es la capital del Perú?', 'Lima es la capital de la República del Perú.', 'Facil', 'Activo', '2026-12-04 04:21:06'),
(182, 12, 9, NULL, NULL, 'SISTEMA', '¿En qué continente se encuentra el Perú?', 'El Perú está ubicado en la parte occidental de América del Sur.', 'Intermedio', 'Activo', '2026-12-04 04:21:06'),
(183, 12, 9, NULL, NULL, 'SISTEMA', '¿Qué civilización construyó Machu Picchu?', 'Machu Picchu fue una importante construcción del Imperio inca.', 'Dificil', 'Activo', '2026-12-04 04:21:06'),
(184, 12, 9, NULL, NULL, 'SISTEMA', '¿Qué océano baña las costas del Perú?', 'El litoral peruano limita con el océano Pacífico.', 'Facil', 'Activo', '2026-12-04 04:21:06'),
(185, 12, 9, NULL, NULL, 'SISTEMA', '¿Qué documento contiene las normas fundamentales del Estado peruano?', 'La Constitución establece la organización del Estado y los derechos fundamentales.', 'Intermedio', 'Activo', '2026-12-04 04:21:06'),
(186, 12, 9, NULL, NULL, 'SISTEMA', '¿Qué actividad económica consiste en cultivar la tierra?', 'La agricultura produce alimentos y materias primas mediante el cultivo.', 'Dificil', 'Activo', '2026-12-04 04:21:06'),
(187, 12, 9, NULL, NULL, 'SISTEMA', '¿Qué línea imaginaria divide la Tierra en hemisferio norte y sur?', 'El ecuador divide la Tierra en hemisferios norte y sur.', 'Facil', 'Activo', '2026-12-04 04:21:06'),
(188, 12, 9, NULL, NULL, 'SISTEMA', '¿En qué año se proclamó la independencia del Perú?', 'La proclamación de la independencia se realizó el 28 de julio de 1821.', 'Intermedio', 'Activo', '2026-12-04 04:21:06'),
(189, 12, 9, NULL, NULL, 'SISTEMA', '¿Cuál es una función del municipio?', 'Los gobiernos locales atienden necesidades y servicios de su comunidad.', 'Dificil', 'Activo', '2026-12-04 04:21:06'),
(190, 12, 9, NULL, NULL, 'SISTEMA', '¿Qué recurso permite representar lugares mediante símbolos y escala?', 'Los mapas representan espacios geográficos usando escala y símbolos.', 'Facil', 'Activo', '2026-12-04 04:21:06'),
(191, 12, 10, NULL, NULL, 'SISTEMA', '¿Cuál es la capital del Perú?', 'Lima es la capital de la República del Perú.', 'Intermedio', 'Activo', '2026-12-04 04:21:06'),
(192, 12, 10, NULL, NULL, 'SISTEMA', '¿En qué continente se encuentra el Perú?', 'El Perú está ubicado en la parte occidental de América del Sur.', 'Dificil', 'Activo', '2026-12-04 04:21:06'),
(193, 12, 10, NULL, NULL, 'SISTEMA', '¿Qué civilización construyó Machu Picchu?', 'Machu Picchu fue una importante construcción del Imperio inca.', 'Facil', 'Activo', '2026-12-04 04:21:06'),
(194, 12, 10, NULL, NULL, 'SISTEMA', '¿Qué océano baña las costas del Perú?', 'El litoral peruano limita con el océano Pacífico.', 'Intermedio', 'Activo', '2026-12-04 04:21:06'),
(195, 12, 10, NULL, NULL, 'SISTEMA', '¿Qué documento contiene las normas fundamentales del Estado peruano?', 'La Constitución establece la organización del Estado y los derechos fundamentales.', 'Dificil', 'Activo', '2026-12-04 04:21:06'),
(196, 12, 10, NULL, NULL, 'SISTEMA', '¿Qué actividad económica consiste en cultivar la tierra?', 'La agricultura produce alimentos y materias primas mediante el cultivo.', 'Facil', 'Activo', '2026-12-04 04:21:06'),
(197, 12, 10, NULL, NULL, 'SISTEMA', '¿Qué línea imaginaria divide la Tierra en hemisferio norte y sur?', 'El ecuador divide la Tierra en hemisferios norte y sur.', 'Intermedio', 'Activo', '2026-12-04 04:21:06'),
(198, 12, 10, NULL, NULL, 'SISTEMA', '¿En qué año se proclamó la independencia del Perú?', 'La proclamación de la independencia se realizó el 28 de julio de 1821.', 'Dificil', 'Activo', '2026-12-04 04:21:06'),
(199, 12, 10, NULL, NULL, 'SISTEMA', '¿Cuál es una función del municipio?', 'Los gobiernos locales atienden necesidades y servicios de su comunidad.', 'Facil', 'Activo', '2026-12-04 04:21:06'),
(200, 12, 10, NULL, NULL, 'SISTEMA', '¿Qué recurso permite representar lugares mediante símbolos y escala?', 'Los mapas representan espacios geográficos usando escala y símbolos.', 'Intermedio', 'Activo', '2026-12-04 04:21:06'),
(201, 13, 6, NULL, NULL, 'SISTEMA', 'What is the meaning of «apple»?', 'Apple significa manzana.', 'Facil', 'Activo', '2026-12-04 04:21:06'),
(202, 13, 6, NULL, NULL, 'SISTEMA', 'Choose the correct plural of «child».', 'El plural irregular de child es children.', 'Intermedio', 'Activo', '2026-12-04 04:21:06'),
(203, 13, 6, NULL, NULL, 'SISTEMA', 'Complete: «She ___ a student».', 'Con she se utiliza el verbo to be en tercera persona: is.', 'Dificil', 'Activo', '2026-12-04 04:21:06'),
(204, 13, 6, NULL, NULL, 'SISTEMA', 'What is the opposite of «hot»?', 'Cold significa frío y es el opuesto de hot.', 'Facil', 'Activo', '2026-12-04 04:21:06'),
(205, 13, 6, NULL, NULL, 'SISTEMA', 'How do you say «buenos días» in English?', 'Good morning se utiliza para saludar por la mañana.', 'Intermedio', 'Activo', '2026-12-04 04:21:06'),
(206, 13, 6, NULL, NULL, 'SISTEMA', 'Choose the correct past form of «go».', 'Went es el pasado simple irregular de go.', 'Dificil', 'Activo', '2026-12-04 04:21:06'),
(207, 13, 6, NULL, NULL, 'SISTEMA', 'What does «library» mean?', 'Library significa biblioteca.', 'Facil', 'Activo', '2026-12-04 04:21:06'),
(208, 13, 6, NULL, NULL, 'SISTEMA', 'Complete: «They ___ playing football».', 'Con they se usa are en presente continuo.', 'Intermedio', 'Activo', '2026-12-04 04:21:06'),
(209, 13, 6, NULL, NULL, 'SISTEMA', 'Which word is an adjective?', 'Beautiful describe una cualidad, por eso es un adjetivo.', 'Dificil', 'Activo', '2026-12-04 04:21:06'),
(210, 13, 6, NULL, NULL, 'SISTEMA', 'What is the meaning of «yesterday»?', 'Yesterday significa ayer.', 'Facil', 'Activo', '2026-12-04 04:21:06'),
(211, 13, 7, NULL, NULL, 'SISTEMA', 'What is the meaning of «apple»?', 'Apple significa manzana.', 'Intermedio', 'Activo', '2026-12-04 04:21:06'),
(212, 13, 7, NULL, NULL, 'SISTEMA', 'Choose the correct plural of «child».', 'El plural irregular de child es children.', 'Dificil', 'Activo', '2026-12-04 04:21:06'),
(213, 13, 7, NULL, NULL, 'SISTEMA', 'Complete: «She ___ a student».', 'Con she se utiliza el verbo to be en tercera persona: is.', 'Facil', 'Activo', '2026-12-04 04:21:06'),
(214, 13, 7, NULL, NULL, 'SISTEMA', 'What is the opposite of «hot»?', 'Cold significa frío y es el opuesto de hot.', 'Intermedio', 'Activo', '2026-12-04 04:21:06'),
(215, 13, 7, NULL, NULL, 'SISTEMA', 'How do you say «buenos días» in English?', 'Good morning se utiliza para saludar por la mañana.', 'Dificil', 'Activo', '2026-12-04 04:21:06'),
(216, 13, 7, NULL, NULL, 'SISTEMA', 'Choose the correct past form of «go».', 'Went es el pasado simple irregular de go.', 'Facil', 'Activo', '2026-12-04 04:21:06'),
(217, 13, 7, NULL, NULL, 'SISTEMA', 'What does «library» mean?', 'Library significa biblioteca.', 'Intermedio', 'Activo', '2026-12-04 04:21:06'),
(218, 13, 7, NULL, NULL, 'SISTEMA', 'Complete: «They ___ playing football».', 'Con they se usa are en presente continuo.', 'Dificil', 'Activo', '2026-12-04 04:21:06'),
(219, 13, 7, NULL, NULL, 'SISTEMA', 'Which word is an adjective?', 'Beautiful describe una cualidad, por eso es un adjetivo.', 'Facil', 'Activo', '2026-12-04 04:21:06'),
(220, 13, 7, NULL, NULL, 'SISTEMA', 'What is the meaning of «yesterday»?', 'Yesterday significa ayer.', 'Intermedio', 'Activo', '2026-12-04 04:21:06'),
(221, 13, 8, NULL, NULL, 'SISTEMA', 'What is the meaning of «apple»?', 'Apple significa manzana.', 'Dificil', 'Activo', '2026-12-04 04:21:06'),
(222, 13, 8, NULL, NULL, 'SISTEMA', 'Choose the correct plural of «child».', 'El plural irregular de child es children.', 'Facil', 'Activo', '2026-12-04 04:21:06'),
(223, 13, 8, NULL, NULL, 'SISTEMA', 'Complete: «She ___ a student».', 'Con she se utiliza el verbo to be en tercera persona: is.', 'Intermedio', 'Activo', '2026-12-04 04:21:06'),
(224, 13, 8, NULL, NULL, 'SISTEMA', 'What is the opposite of «hot»?', 'Cold significa frío y es el opuesto de hot.', 'Dificil', 'Activo', '2026-12-04 04:21:06'),
(225, 13, 8, NULL, NULL, 'SISTEMA', 'How do you say «buenos días» in English?', 'Good morning se utiliza para saludar por la mañana.', 'Facil', 'Activo', '2026-12-04 04:21:06'),
(226, 13, 8, NULL, NULL, 'SISTEMA', 'Choose the correct past form of «go».', 'Went es el pasado simple irregular de go.', 'Intermedio', 'Activo', '2026-12-04 04:21:06'),
(227, 13, 8, NULL, NULL, 'SISTEMA', 'What does «library» mean?', 'Library significa biblioteca.', 'Dificil', 'Activo', '2026-12-04 04:21:06'),
(228, 13, 8, NULL, NULL, 'SISTEMA', 'Complete: «They ___ playing football».', 'Con they se usa are en presente continuo.', 'Facil', 'Activo', '2026-12-04 04:21:06'),
(229, 13, 8, NULL, NULL, 'SISTEMA', 'Which word is an adjective?', 'Beautiful describe una cualidad, por eso es un adjetivo.', 'Intermedio', 'Activo', '2026-12-04 04:21:06'),
(230, 13, 8, NULL, NULL, 'SISTEMA', 'What is the meaning of «yesterday»?', 'Yesterday significa ayer.', 'Dificil', 'Activo', '2026-12-04 04:21:06'),
(231, 13, 9, NULL, NULL, 'SISTEMA', 'What is the meaning of «apple»?', 'Apple significa manzana.', 'Facil', 'Activo', '2026-12-04 04:21:06'),
(232, 13, 9, NULL, NULL, 'SISTEMA', 'Choose the correct plural of «child».', 'El plural irregular de child es children.', 'Intermedio', 'Activo', '2026-12-04 04:21:07'),
(233, 13, 9, NULL, NULL, 'SISTEMA', 'Complete: «She ___ a student».', 'Con she se utiliza el verbo to be en tercera persona: is.', 'Dificil', 'Activo', '2026-12-04 04:21:07'),
(234, 13, 9, NULL, NULL, 'SISTEMA', 'What is the opposite of «hot»?', 'Cold significa frío y es el opuesto de hot.', 'Facil', 'Activo', '2026-12-04 04:21:07'),
(235, 13, 9, NULL, NULL, 'SISTEMA', 'How do you say «buenos días» in English?', 'Good morning se utiliza para saludar por la mañana.', 'Intermedio', 'Activo', '2026-12-04 04:21:07'),
(236, 13, 9, NULL, NULL, 'SISTEMA', 'Choose the correct past form of «go».', 'Went es el pasado simple irregular de go.', 'Dificil', 'Activo', '2026-12-04 04:21:07'),
(237, 13, 9, NULL, NULL, 'SISTEMA', 'What does «library» mean?', 'Library significa biblioteca.', 'Facil', 'Activo', '2026-12-04 04:21:07'),
(238, 13, 9, NULL, NULL, 'SISTEMA', 'Complete: «They ___ playing football».', 'Con they se usa are en presente continuo.', 'Intermedio', 'Activo', '2026-12-04 04:21:07'),
(239, 13, 9, NULL, NULL, 'SISTEMA', 'Which word is an adjective?', 'Beautiful describe una cualidad, por eso es un adjetivo.', 'Dificil', 'Activo', '2026-12-04 04:21:07'),
(240, 13, 9, NULL, NULL, 'SISTEMA', 'What is the meaning of «yesterday»?', 'Yesterday significa ayer.', 'Facil', 'Activo', '2026-12-04 04:21:07'),
(241, 13, 10, NULL, NULL, 'SISTEMA', 'What is the meaning of «apple»?', 'Apple significa manzana.', 'Intermedio', 'Activo', '2026-12-04 04:21:07'),
(242, 13, 10, NULL, NULL, 'SISTEMA', 'Choose the correct plural of «child».', 'El plural irregular de child es children.', 'Dificil', 'Activo', '2026-12-04 04:21:07'),
(243, 13, 10, NULL, NULL, 'SISTEMA', 'Complete: «She ___ a student».', 'Con she se utiliza el verbo to be en tercera persona: is.', 'Facil', 'Activo', '2026-12-04 04:21:07'),
(244, 13, 10, NULL, NULL, 'SISTEMA', 'What is the opposite of «hot»?', 'Cold significa frío y es el opuesto de hot.', 'Intermedio', 'Activo', '2026-12-04 04:21:07'),
(245, 13, 10, NULL, NULL, 'SISTEMA', 'How do you say «buenos días» in English?', 'Good morning se utiliza para saludar por la mañana.', 'Dificil', 'Activo', '2026-12-04 04:21:07'),
(246, 13, 10, NULL, NULL, 'SISTEMA', 'Choose the correct past form of «go».', 'Went es el pasado simple irregular de go.', 'Facil', 'Activo', '2026-12-04 04:21:07'),
(247, 13, 10, NULL, NULL, 'SISTEMA', 'What does «library» mean?', 'Library significa biblioteca.', 'Intermedio', 'Activo', '2026-12-04 04:21:07'),
(248, 13, 10, NULL, NULL, 'SISTEMA', 'Complete: «They ___ playing football».', 'Con they se usa are en presente continuo.', 'Dificil', 'Activo', '2026-12-04 04:21:07'),
(249, 13, 10, NULL, NULL, 'SISTEMA', 'Which word is an adjective?', 'Beautiful describe una cualidad, por eso es un adjetivo.', 'Facil', 'Activo', '2026-12-04 04:21:07'),
(250, 13, 10, NULL, NULL, 'SISTEMA', 'What is the meaning of «yesterday»?', 'Yesterday significa ayer.', 'Intermedio', 'Activo', '2026-12-04 04:21:07'),
(251, 14, 6, NULL, NULL, 'SISTEMA', '¿Qué es un emprendimiento?', 'Un emprendimiento organiza recursos para ofrecer una solución o producto.', 'Facil', 'Activo', '2026-12-04 04:21:07'),
(252, 14, 6, NULL, NULL, 'SISTEMA', '¿Para qué sirve un presupuesto?', 'Un presupuesto permite prever y controlar el uso del dinero.', 'Intermedio', 'Activo', '2026-12-04 04:21:07'),
(253, 14, 6, NULL, NULL, 'SISTEMA', '¿Qué es un prototipo?', 'El prototipo permite evaluar una solución antes de producirla.', 'Dificil', 'Activo', '2026-12-04 04:21:07'),
(254, 14, 6, NULL, NULL, 'SISTEMA', '¿Qué significa reciclar?', 'Reciclar convierte materiales usados en materia prima o nuevos productos.', 'Facil', 'Activo', '2026-12-04 04:21:07'),
(255, 14, 6, NULL, NULL, 'SISTEMA', '¿Qué herramienta ayuda a organizar tareas por prioridad y fecha?', 'El cronograma ordena actividades y plazos.', 'Intermedio', 'Activo', '2026-12-04 04:21:07'),
(256, 14, 6, NULL, NULL, 'SISTEMA', '¿Qué es un cliente?', 'El cliente compra o utiliza un producto o servicio.', 'Dificil', 'Activo', '2026-12-04 04:21:07'),
(257, 14, 6, NULL, NULL, 'SISTEMA', '¿Qué busca una encuesta de mercado?', 'La encuesta recoge información de posibles clientes.', 'Facil', 'Activo', '2026-12-04 04:21:07'),
(258, 14, 6, NULL, NULL, 'SISTEMA', '¿Qué es la innovación?', 'Innovar significa introducir mejoras útiles en productos o procesos.', 'Intermedio', 'Activo', '2026-12-04 04:21:07'),
(259, 14, 6, NULL, NULL, 'SISTEMA', '¿Qué dato debe protegerse al usar servicios digitales?', 'La contraseña es información privada que protege las cuentas.', 'Dificil', 'Activo', '2026-12-04 04:21:07'),
(260, 14, 6, NULL, NULL, 'SISTEMA', '¿Qué representa el costo de producción?', 'Incluye materiales, trabajo y otros recursos necesarios para producir.', 'Facil', 'Activo', '2026-12-04 04:21:07'),
(261, 14, 7, NULL, NULL, 'SISTEMA', '¿Qué es un emprendimiento?', 'Un emprendimiento organiza recursos para ofrecer una solución o producto.', 'Intermedio', 'Activo', '2026-12-04 04:21:07'),
(262, 14, 7, NULL, NULL, 'SISTEMA', '¿Para qué sirve un presupuesto?', 'Un presupuesto permite prever y controlar el uso del dinero.', 'Dificil', 'Activo', '2026-12-04 04:21:07'),
(263, 14, 7, NULL, NULL, 'SISTEMA', '¿Qué es un prototipo?', 'El prototipo permite evaluar una solución antes de producirla.', 'Facil', 'Activo', '2026-12-04 04:21:07'),
(264, 14, 7, NULL, NULL, 'SISTEMA', '¿Qué significa reciclar?', 'Reciclar convierte materiales usados en materia prima o nuevos productos.', 'Intermedio', 'Activo', '2026-12-04 04:21:07'),
(265, 14, 7, NULL, NULL, 'SISTEMA', '¿Qué herramienta ayuda a organizar tareas por prioridad y fecha?', 'El cronograma ordena actividades y plazos.', 'Dificil', 'Activo', '2026-12-04 04:21:07'),
(266, 14, 7, NULL, NULL, 'SISTEMA', '¿Qué es un cliente?', 'El cliente compra o utiliza un producto o servicio.', 'Facil', 'Activo', '2026-12-04 04:21:07'),
(267, 14, 7, NULL, NULL, 'SISTEMA', '¿Qué busca una encuesta de mercado?', 'La encuesta recoge información de posibles clientes.', 'Intermedio', 'Activo', '2026-12-04 04:21:07'),
(268, 14, 7, NULL, NULL, 'SISTEMA', '¿Qué es la innovación?', 'Innovar significa introducir mejoras útiles en productos o procesos.', 'Dificil', 'Activo', '2026-12-04 04:21:07'),
(269, 14, 7, NULL, NULL, 'SISTEMA', '¿Qué dato debe protegerse al usar servicios digitales?', 'La contraseña es información privada que protege las cuentas.', 'Facil', 'Activo', '2026-12-04 04:21:07'),
(270, 14, 7, NULL, NULL, 'SISTEMA', '¿Qué representa el costo de producción?', 'Incluye materiales, trabajo y otros recursos necesarios para producir.', 'Intermedio', 'Activo', '2026-12-04 04:21:07'),
(271, 14, 8, NULL, NULL, 'SISTEMA', '¿Qué es un emprendimiento?', 'Un emprendimiento organiza recursos para ofrecer una solución o producto.', 'Dificil', 'Activo', '2026-12-04 04:21:07'),
(272, 14, 8, NULL, NULL, 'SISTEMA', '¿Para qué sirve un presupuesto?', 'Un presupuesto permite prever y controlar el uso del dinero.', 'Facil', 'Activo', '2026-12-04 04:21:07'),
(273, 14, 8, NULL, NULL, 'SISTEMA', '¿Qué es un prototipo?', 'El prototipo permite evaluar una solución antes de producirla.', 'Intermedio', 'Activo', '2026-12-04 04:21:07');
INSERT INTO `preguntas` (`id_pregunta`, `id_area`, `id_grado`, `id_juego`, `id_docente`, `origen`, `enunciado`, `explicacion`, `dificultad`, `estado`, `fecha_creacion`) VALUES
(274, 14, 8, NULL, NULL, 'SISTEMA', '¿Qué significa reciclar?', 'Reciclar convierte materiales usados en materia prima o nuevos productos.', 'Dificil', 'Activo', '2026-12-04 04:21:07'),
(275, 14, 8, NULL, NULL, 'SISTEMA', '¿Qué herramienta ayuda a organizar tareas por prioridad y fecha?', 'El cronograma ordena actividades y plazos.', 'Facil', 'Activo', '2026-12-04 04:21:07'),
(276, 14, 8, NULL, NULL, 'SISTEMA', '¿Qué es un cliente?', 'El cliente compra o utiliza un producto o servicio.', 'Intermedio', 'Activo', '2026-12-04 04:21:07'),
(277, 14, 8, NULL, NULL, 'SISTEMA', '¿Qué busca una encuesta de mercado?', 'La encuesta recoge información de posibles clientes.', 'Dificil', 'Activo', '2026-12-04 04:21:07'),
(278, 14, 8, NULL, NULL, 'SISTEMA', '¿Qué es la innovación?', 'Innovar significa introducir mejoras útiles en productos o procesos.', 'Facil', 'Activo', '2026-12-04 04:21:08'),
(279, 14, 8, NULL, NULL, 'SISTEMA', '¿Qué dato debe protegerse al usar servicios digitales?', 'La contraseña es información privada que protege las cuentas.', 'Intermedio', 'Activo', '2026-12-04 04:21:08'),
(280, 14, 8, NULL, NULL, 'SISTEMA', '¿Qué representa el costo de producción?', 'Incluye materiales, trabajo y otros recursos necesarios para producir.', 'Dificil', 'Activo', '2026-12-04 04:21:08'),
(281, 14, 9, NULL, NULL, 'SISTEMA', '¿Qué es un emprendimiento?', 'Un emprendimiento organiza recursos para ofrecer una solución o producto.', 'Facil', 'Activo', '2026-12-04 04:21:08'),
(282, 14, 9, NULL, NULL, 'SISTEMA', '¿Para qué sirve un presupuesto?', 'Un presupuesto permite prever y controlar el uso del dinero.', 'Intermedio', 'Activo', '2026-12-04 04:21:08'),
(283, 14, 9, NULL, NULL, 'SISTEMA', '¿Qué es un prototipo?', 'El prototipo permite evaluar una solución antes de producirla.', 'Dificil', 'Activo', '2026-12-04 04:21:08'),
(284, 14, 9, NULL, NULL, 'SISTEMA', '¿Qué significa reciclar?', 'Reciclar convierte materiales usados en materia prima o nuevos productos.', 'Facil', 'Activo', '2026-12-04 04:21:08'),
(285, 14, 9, NULL, NULL, 'SISTEMA', '¿Qué herramienta ayuda a organizar tareas por prioridad y fecha?', 'El cronograma ordena actividades y plazos.', 'Intermedio', 'Activo', '2026-12-04 04:21:08'),
(286, 14, 9, NULL, NULL, 'SISTEMA', '¿Qué es un cliente?', 'El cliente compra o utiliza un producto o servicio.', 'Dificil', 'Activo', '2026-12-04 04:21:08'),
(287, 14, 9, NULL, NULL, 'SISTEMA', '¿Qué busca una encuesta de mercado?', 'La encuesta recoge información de posibles clientes.', 'Facil', 'Activo', '2026-12-04 04:21:08'),
(288, 14, 9, NULL, NULL, 'SISTEMA', '¿Qué es la innovación?', 'Innovar significa introducir mejoras útiles en productos o procesos.', 'Intermedio', 'Activo', '2026-12-04 04:21:08'),
(289, 14, 9, NULL, NULL, 'SISTEMA', '¿Qué dato debe protegerse al usar servicios digitales?', 'La contraseña es información privada que protege las cuentas.', 'Dificil', 'Activo', '2026-12-04 04:21:08'),
(290, 14, 9, NULL, NULL, 'SISTEMA', '¿Qué representa el costo de producción?', 'Incluye materiales, trabajo y otros recursos necesarios para producir.', 'Facil', 'Activo', '2026-12-04 04:21:08'),
(291, 14, 10, NULL, NULL, 'SISTEMA', '¿Qué es un emprendimiento?', 'Un emprendimiento organiza recursos para ofrecer una solución o producto.', 'Intermedio', 'Activo', '2026-12-04 04:21:08'),
(292, 14, 10, NULL, NULL, 'SISTEMA', '¿Para qué sirve un presupuesto?', 'Un presupuesto permite prever y controlar el uso del dinero.', 'Dificil', 'Activo', '2026-12-04 04:21:08'),
(293, 14, 10, NULL, NULL, 'SISTEMA', '¿Qué es un prototipo?', 'El prototipo permite evaluar una solución antes de producirla.', 'Facil', 'Activo', '2026-12-04 04:21:08'),
(294, 14, 10, NULL, NULL, 'SISTEMA', '¿Qué significa reciclar?', 'Reciclar convierte materiales usados en materia prima o nuevos productos.', 'Intermedio', 'Activo', '2026-12-04 04:21:08'),
(295, 14, 10, NULL, NULL, 'SISTEMA', '¿Qué herramienta ayuda a organizar tareas por prioridad y fecha?', 'El cronograma ordena actividades y plazos.', 'Dificil', 'Activo', '2026-12-04 04:21:08'),
(296, 14, 10, NULL, NULL, 'SISTEMA', '¿Qué es un cliente?', 'El cliente compra o utiliza un producto o servicio.', 'Facil', 'Activo', '2026-12-04 04:21:08'),
(297, 14, 10, NULL, NULL, 'SISTEMA', '¿Qué busca una encuesta de mercado?', 'La encuesta recoge información de posibles clientes.', 'Intermedio', 'Activo', '2026-12-04 04:21:08'),
(298, 14, 10, NULL, NULL, 'SISTEMA', '¿Qué es la innovación?', 'Innovar significa introducir mejoras útiles en productos o procesos.', 'Dificil', 'Activo', '2026-12-04 04:21:08'),
(299, 14, 10, NULL, NULL, 'SISTEMA', '¿Qué dato debe protegerse al usar servicios digitales?', 'La contraseña es información privada que protege las cuentas.', 'Facil', 'Activo', '2026-12-04 04:21:08'),
(300, 14, 10, NULL, NULL, 'SISTEMA', '¿Qué representa el costo de producción?', 'Incluye materiales, trabajo y otros recursos necesarios para producir.', 'Intermedio', 'Activo', '2026-12-04 04:21:08'),
(301, 15, 6, NULL, NULL, 'SISTEMA', '¿Qué se debe realizar antes de una actividad física intensa?', 'El calentamiento prepara músculos y articulaciones para el esfuerzo.', 'Facil', 'Activo', '2026-12-04 04:21:08'),
(302, 15, 6, NULL, NULL, 'SISTEMA', '¿Qué capacidad permite mantener un esfuerzo durante tiempo prolongado?', 'La resistencia permite sostener una actividad física durante más tiempo.', 'Intermedio', 'Activo', '2026-12-04 04:21:08'),
(303, 15, 6, NULL, NULL, 'SISTEMA', '¿Por qué es importante hidratarse al hacer ejercicio?', 'La hidratación ayuda a mantener el funcionamiento del organismo.', 'Dificil', 'Activo', '2026-12-04 04:21:08'),
(304, 15, 6, NULL, NULL, 'SISTEMA', '¿Qué órgano trabaja más para transportar oxígeno durante el ejercicio?', 'El corazón aumenta su actividad para distribuir sangre y oxígeno.', 'Facil', 'Activo', '2026-12-04 04:21:08'),
(305, 15, 6, NULL, NULL, 'SISTEMA', '¿Qué acción ayuda a prevenir lesiones deportivas?', 'La técnica correcta y la preparación reducen el riesgo de lesiones.', 'Intermedio', 'Activo', '2026-12-04 04:21:08'),
(306, 15, 6, NULL, NULL, 'SISTEMA', '¿Qué capacidad física se relaciona con mover una articulación ampliamente?', 'La flexibilidad es la amplitud de movimiento de las articulaciones.', 'Dificil', 'Activo', '2026-12-04 04:21:08'),
(307, 15, 6, NULL, NULL, 'SISTEMA', '¿Qué significa jugar limpio?', 'El juego limpio promueve respeto, honestidad y responsabilidad.', 'Facil', 'Activo', '2026-12-04 04:21:08'),
(308, 15, 6, NULL, NULL, 'SISTEMA', '¿Cuál es un beneficio de la actividad física regular?', 'La actividad física fortalece el corazón y mejora la circulación.', 'Intermedio', 'Activo', '2026-12-04 04:21:08'),
(309, 15, 6, NULL, NULL, 'SISTEMA', '¿Qué se recomienda después de un ejercicio intenso?', 'La vuelta a la calma permite reducir gradualmente la intensidad.', 'Dificil', 'Activo', '2026-12-04 04:21:08'),
(310, 15, 6, NULL, NULL, 'SISTEMA', '¿Qué capacidad permite cambiar de dirección con control?', 'La agilidad combina coordinación y rapidez para cambiar de dirección.', 'Facil', 'Activo', '2026-12-04 04:21:08'),
(311, 15, 7, NULL, NULL, 'SISTEMA', '¿Qué se debe realizar antes de una actividad física intensa?', 'El calentamiento prepara músculos y articulaciones para el esfuerzo.', 'Intermedio', 'Activo', '2026-12-04 04:21:08'),
(312, 15, 7, NULL, NULL, 'SISTEMA', '¿Qué capacidad permite mantener un esfuerzo durante tiempo prolongado?', 'La resistencia permite sostener una actividad física durante más tiempo.', 'Dificil', 'Activo', '2026-12-04 04:21:08'),
(313, 15, 7, NULL, NULL, 'SISTEMA', '¿Por qué es importante hidratarse al hacer ejercicio?', 'La hidratación ayuda a mantener el funcionamiento del organismo.', 'Facil', 'Activo', '2026-12-04 04:21:08'),
(314, 15, 7, NULL, NULL, 'SISTEMA', '¿Qué órgano trabaja más para transportar oxígeno durante el ejercicio?', 'El corazón aumenta su actividad para distribuir sangre y oxígeno.', 'Intermedio', 'Activo', '2026-12-04 04:21:08'),
(315, 15, 7, NULL, NULL, 'SISTEMA', '¿Qué acción ayuda a prevenir lesiones deportivas?', 'La técnica correcta y la preparación reducen el riesgo de lesiones.', 'Dificil', 'Activo', '2026-12-04 04:21:08'),
(316, 15, 7, NULL, NULL, 'SISTEMA', '¿Qué capacidad física se relaciona con mover una articulación ampliamente?', 'La flexibilidad es la amplitud de movimiento de las articulaciones.', 'Facil', 'Activo', '2026-12-04 04:21:08'),
(317, 15, 7, NULL, NULL, 'SISTEMA', '¿Qué significa jugar limpio?', 'El juego limpio promueve respeto, honestidad y responsabilidad.', 'Intermedio', 'Activo', '2026-12-04 04:21:08'),
(318, 15, 7, NULL, NULL, 'SISTEMA', '¿Cuál es un beneficio de la actividad física regular?', 'La actividad física fortalece el corazón y mejora la circulación.', 'Dificil', 'Activo', '2026-12-04 04:21:08'),
(319, 15, 7, NULL, NULL, 'SISTEMA', '¿Qué se recomienda después de un ejercicio intenso?', 'La vuelta a la calma permite reducir gradualmente la intensidad.', 'Facil', 'Activo', '2026-12-04 04:21:08'),
(320, 15, 7, NULL, NULL, 'SISTEMA', '¿Qué capacidad permite cambiar de dirección con control?', 'La agilidad combina coordinación y rapidez para cambiar de dirección.', 'Intermedio', 'Activo', '2026-12-04 04:21:08'),
(321, 15, 8, NULL, NULL, 'SISTEMA', '¿Qué se debe realizar antes de una actividad física intensa?', 'El calentamiento prepara músculos y articulaciones para el esfuerzo.', 'Dificil', 'Activo', '2026-12-04 04:21:08'),
(322, 15, 8, NULL, NULL, 'SISTEMA', '¿Qué capacidad permite mantener un esfuerzo durante tiempo prolongado?', 'La resistencia permite sostener una actividad física durante más tiempo.', 'Facil', 'Activo', '2026-12-04 04:21:08'),
(323, 15, 8, NULL, NULL, 'SISTEMA', '¿Por qué es importante hidratarse al hacer ejercicio?', 'La hidratación ayuda a mantener el funcionamiento del organismo.', 'Intermedio', 'Activo', '2026-12-04 04:21:09'),
(324, 15, 8, NULL, NULL, 'SISTEMA', '¿Qué órgano trabaja más para transportar oxígeno durante el ejercicio?', 'El corazón aumenta su actividad para distribuir sangre y oxígeno.', 'Dificil', 'Activo', '2026-12-04 04:21:09'),
(325, 15, 8, NULL, NULL, 'SISTEMA', '¿Qué acción ayuda a prevenir lesiones deportivas?', 'La técnica correcta y la preparación reducen el riesgo de lesiones.', 'Facil', 'Activo', '2026-12-04 04:21:09'),
(326, 15, 8, NULL, NULL, 'SISTEMA', '¿Qué capacidad física se relaciona con mover una articulación ampliamente?', 'La flexibilidad es la amplitud de movimiento de las articulaciones.', 'Intermedio', 'Activo', '2026-12-04 04:21:09'),
(327, 15, 8, NULL, NULL, 'SISTEMA', '¿Qué significa jugar limpio?', 'El juego limpio promueve respeto, honestidad y responsabilidad.', 'Dificil', 'Activo', '2026-12-04 04:21:09'),
(328, 15, 8, NULL, NULL, 'SISTEMA', '¿Cuál es un beneficio de la actividad física regular?', 'La actividad física fortalece el corazón y mejora la circulación.', 'Facil', 'Activo', '2026-12-04 04:21:09'),
(329, 15, 8, NULL, NULL, 'SISTEMA', '¿Qué se recomienda después de un ejercicio intenso?', 'La vuelta a la calma permite reducir gradualmente la intensidad.', 'Intermedio', 'Activo', '2026-12-04 04:21:09'),
(330, 15, 8, NULL, NULL, 'SISTEMA', '¿Qué capacidad permite cambiar de dirección con control?', 'La agilidad combina coordinación y rapidez para cambiar de dirección.', 'Dificil', 'Activo', '2026-12-04 04:21:09'),
(331, 15, 9, NULL, NULL, 'SISTEMA', '¿Qué se debe realizar antes de una actividad física intensa?', 'El calentamiento prepara músculos y articulaciones para el esfuerzo.', 'Facil', 'Activo', '2026-12-04 04:21:09'),
(332, 15, 9, NULL, NULL, 'SISTEMA', '¿Qué capacidad permite mantener un esfuerzo durante tiempo prolongado?', 'La resistencia permite sostener una actividad física durante más tiempo.', 'Intermedio', 'Activo', '2026-12-04 04:21:09'),
(333, 15, 9, NULL, NULL, 'SISTEMA', '¿Por qué es importante hidratarse al hacer ejercicio?', 'La hidratación ayuda a mantener el funcionamiento del organismo.', 'Dificil', 'Activo', '2026-12-04 04:21:09'),
(334, 15, 9, NULL, NULL, 'SISTEMA', '¿Qué órgano trabaja más para transportar oxígeno durante el ejercicio?', 'El corazón aumenta su actividad para distribuir sangre y oxígeno.', 'Facil', 'Activo', '2026-12-04 04:21:09'),
(335, 15, 9, NULL, NULL, 'SISTEMA', '¿Qué acción ayuda a prevenir lesiones deportivas?', 'La técnica correcta y la preparación reducen el riesgo de lesiones.', 'Intermedio', 'Activo', '2026-12-04 04:21:09'),
(336, 15, 9, NULL, NULL, 'SISTEMA', '¿Qué capacidad física se relaciona con mover una articulación ampliamente?', 'La flexibilidad es la amplitud de movimiento de las articulaciones.', 'Dificil', 'Activo', '2026-12-04 04:21:09'),
(337, 15, 9, NULL, NULL, 'SISTEMA', '¿Qué significa jugar limpio?', 'El juego limpio promueve respeto, honestidad y responsabilidad.', 'Facil', 'Activo', '2026-12-04 04:21:09'),
(338, 15, 9, NULL, NULL, 'SISTEMA', '¿Cuál es un beneficio de la actividad física regular?', 'La actividad física fortalece el corazón y mejora la circulación.', 'Intermedio', 'Activo', '2026-12-04 04:21:09'),
(339, 15, 9, NULL, NULL, 'SISTEMA', '¿Qué se recomienda después de un ejercicio intenso?', 'La vuelta a la calma permite reducir gradualmente la intensidad.', 'Dificil', 'Activo', '2026-12-04 04:21:09'),
(340, 15, 9, NULL, NULL, 'SISTEMA', '¿Qué capacidad permite cambiar de dirección con control?', 'La agilidad combina coordinación y rapidez para cambiar de dirección.', 'Facil', 'Activo', '2026-12-04 04:21:09'),
(341, 15, 10, NULL, NULL, 'SISTEMA', '¿Qué se debe realizar antes de una actividad física intensa?', 'El calentamiento prepara músculos y articulaciones para el esfuerzo.', 'Intermedio', 'Activo', '2026-12-04 04:21:09'),
(342, 15, 10, NULL, NULL, 'SISTEMA', '¿Qué capacidad permite mantener un esfuerzo durante tiempo prolongado?', 'La resistencia permite sostener una actividad física durante más tiempo.', 'Dificil', 'Activo', '2026-12-04 04:21:09'),
(343, 15, 10, NULL, NULL, 'SISTEMA', '¿Por qué es importante hidratarse al hacer ejercicio?', 'La hidratación ayuda a mantener el funcionamiento del organismo.', 'Facil', 'Activo', '2026-12-04 04:21:09'),
(344, 15, 10, NULL, NULL, 'SISTEMA', '¿Qué órgano trabaja más para transportar oxígeno durante el ejercicio?', 'El corazón aumenta su actividad para distribuir sangre y oxígeno.', 'Intermedio', 'Activo', '2026-12-04 04:21:09'),
(345, 15, 10, NULL, NULL, 'SISTEMA', '¿Qué acción ayuda a prevenir lesiones deportivas?', 'La técnica correcta y la preparación reducen el riesgo de lesiones.', 'Dificil', 'Activo', '2026-12-04 04:21:09'),
(346, 15, 10, NULL, NULL, 'SISTEMA', '¿Qué capacidad física se relaciona con mover una articulación ampliamente?', 'La flexibilidad es la amplitud de movimiento de las articulaciones.', 'Facil', 'Activo', '2026-12-04 04:21:09'),
(347, 15, 10, NULL, NULL, 'SISTEMA', '¿Qué significa jugar limpio?', 'El juego limpio promueve respeto, honestidad y responsabilidad.', 'Intermedio', 'Activo', '2026-12-04 04:21:09'),
(348, 15, 10, NULL, NULL, 'SISTEMA', '¿Cuál es un beneficio de la actividad física regular?', 'La actividad física fortalece el corazón y mejora la circulación.', 'Dificil', 'Activo', '2026-12-04 04:21:09'),
(349, 15, 10, NULL, NULL, 'SISTEMA', '¿Qué se recomienda después de un ejercicio intenso?', 'La vuelta a la calma permite reducir gradualmente la intensidad.', 'Facil', 'Activo', '2026-12-04 04:21:09'),
(350, 15, 10, NULL, NULL, 'SISTEMA', '¿Qué capacidad permite cambiar de dirección con control?', 'La agilidad combina coordinación y rapidez para cambiar de dirección.', 'Intermedio', 'Activo', '2026-12-04 04:21:09'),
(351, 16, 6, NULL, NULL, 'SISTEMA', '¿Cuáles son los colores primarios tradicionales en pintura?', 'En el modelo tradicional de pintura se consideran primarios rojo, amarillo y azul.', 'Facil', 'Activo', '2026-12-04 04:21:09'),
(352, 16, 6, NULL, NULL, 'SISTEMA', '¿Qué elemento del arte se refiere a la trayectoria de un punto?', 'La línea es el recorrido de un punto en una superficie.', 'Intermedio', 'Activo', '2026-12-04 04:21:09'),
(353, 16, 6, NULL, NULL, 'SISTEMA', '¿Qué instrumento pertenece a la familia de percusión?', 'El cajón produce sonido al ser golpeado.', 'Dificil', 'Activo', '2026-12-04 04:21:09'),
(354, 16, 6, NULL, NULL, 'SISTEMA', '¿Qué es el patrimonio cultural?', 'El patrimonio reúne bienes materiales e inmateriales con valor cultural.', 'Facil', 'Activo', '2026-12-04 04:21:09'),
(355, 16, 6, NULL, NULL, 'SISTEMA', '¿Qué técnica artística utiliza pequeñas piezas para formar una imagen?', 'El mosaico compone imágenes con piezas pequeñas de distintos materiales.', 'Intermedio', 'Activo', '2026-12-04 04:21:09'),
(356, 16, 6, NULL, NULL, 'SISTEMA', '¿Qué expresa el ritmo en la música?', 'El ritmo organiza duraciones y acentos de los sonidos.', 'Dificil', 'Activo', '2026-12-04 04:21:09'),
(357, 16, 6, NULL, NULL, 'SISTEMA', '¿Qué es una danza tradicional?', 'Las danzas tradicionales transmiten identidad y costumbres.', 'Facil', 'Activo', '2026-12-04 04:21:09'),
(358, 16, 6, NULL, NULL, 'SISTEMA', '¿Qué técnica consiste en aplicar pigmentos disueltos en agua?', 'La acuarela utiliza pigmentos mezclados con agua.', 'Intermedio', 'Activo', '2026-12-04 04:21:09'),
(359, 16, 6, NULL, NULL, 'SISTEMA', '¿Qué función cumple la perspectiva en el dibujo?', 'La perspectiva representa profundidad y distancia en una superficie plana.', 'Dificil', 'Activo', '2026-12-04 04:21:09'),
(360, 16, 6, NULL, NULL, 'SISTEMA', '¿Qué es una puesta en escena?', 'La puesta en escena integra actuación, espacio, iluminación y otros elementos.', 'Facil', 'Activo', '2026-12-04 04:21:09'),
(361, 16, 7, NULL, NULL, 'SISTEMA', '¿Cuáles son los colores primarios tradicionales en pintura?', 'En el modelo tradicional de pintura se consideran primarios rojo, amarillo y azul.', 'Intermedio', 'Activo', '2026-12-04 04:21:09'),
(362, 16, 7, NULL, NULL, 'SISTEMA', '¿Qué elemento del arte se refiere a la trayectoria de un punto?', 'La línea es el recorrido de un punto en una superficie.', 'Dificil', 'Activo', '2026-12-04 04:21:09'),
(363, 16, 7, NULL, NULL, 'SISTEMA', '¿Qué instrumento pertenece a la familia de percusión?', 'El cajón produce sonido al ser golpeado.', 'Facil', 'Activo', '2026-12-04 04:21:09'),
(364, 16, 7, NULL, NULL, 'SISTEMA', '¿Qué es el patrimonio cultural?', 'El patrimonio reúne bienes materiales e inmateriales con valor cultural.', 'Intermedio', 'Activo', '2026-12-04 04:21:09'),
(365, 16, 7, NULL, NULL, 'SISTEMA', '¿Qué técnica artística utiliza pequeñas piezas para formar una imagen?', 'El mosaico compone imágenes con piezas pequeñas de distintos materiales.', 'Dificil', 'Activo', '2026-12-04 04:21:09'),
(366, 16, 7, NULL, NULL, 'SISTEMA', '¿Qué expresa el ritmo en la música?', 'El ritmo organiza duraciones y acentos de los sonidos.', 'Facil', 'Activo', '2026-12-04 04:21:09'),
(367, 16, 7, NULL, NULL, 'SISTEMA', '¿Qué es una danza tradicional?', 'Las danzas tradicionales transmiten identidad y costumbres.', 'Intermedio', 'Activo', '2026-12-04 04:21:09'),
(368, 16, 7, NULL, NULL, 'SISTEMA', '¿Qué técnica consiste en aplicar pigmentos disueltos en agua?', 'La acuarela utiliza pigmentos mezclados con agua.', 'Dificil', 'Activo', '2026-12-04 04:21:10'),
(369, 16, 7, NULL, NULL, 'SISTEMA', '¿Qué función cumple la perspectiva en el dibujo?', 'La perspectiva representa profundidad y distancia en una superficie plana.', 'Facil', 'Activo', '2026-12-04 04:21:10'),
(370, 16, 7, NULL, NULL, 'SISTEMA', '¿Qué es una puesta en escena?', 'La puesta en escena integra actuación, espacio, iluminación y otros elementos.', 'Intermedio', 'Activo', '2026-12-04 04:21:10'),
(371, 16, 8, NULL, NULL, 'SISTEMA', '¿Cuáles son los colores primarios tradicionales en pintura?', 'En el modelo tradicional de pintura se consideran primarios rojo, amarillo y azul.', 'Dificil', 'Activo', '2026-12-04 04:21:10'),
(372, 16, 8, NULL, NULL, 'SISTEMA', '¿Qué elemento del arte se refiere a la trayectoria de un punto?', 'La línea es el recorrido de un punto en una superficie.', 'Facil', 'Activo', '2026-12-04 04:21:10'),
(373, 16, 8, NULL, NULL, 'SISTEMA', '¿Qué instrumento pertenece a la familia de percusión?', 'El cajón produce sonido al ser golpeado.', 'Intermedio', 'Activo', '2026-12-04 04:21:10'),
(374, 16, 8, NULL, NULL, 'SISTEMA', '¿Qué es el patrimonio cultural?', 'El patrimonio reúne bienes materiales e inmateriales con valor cultural.', 'Dificil', 'Activo', '2026-12-04 04:21:10'),
(375, 16, 8, NULL, NULL, 'SISTEMA', '¿Qué técnica artística utiliza pequeñas piezas para formar una imagen?', 'El mosaico compone imágenes con piezas pequeñas de distintos materiales.', 'Facil', 'Activo', '2026-12-04 04:21:10'),
(376, 16, 8, NULL, NULL, 'SISTEMA', '¿Qué expresa el ritmo en la música?', 'El ritmo organiza duraciones y acentos de los sonidos.', 'Intermedio', 'Activo', '2026-12-04 04:21:10'),
(377, 16, 8, NULL, NULL, 'SISTEMA', '¿Qué es una danza tradicional?', 'Las danzas tradicionales transmiten identidad y costumbres.', 'Dificil', 'Activo', '2026-12-04 04:21:10'),
(378, 16, 8, NULL, NULL, 'SISTEMA', '¿Qué técnica consiste en aplicar pigmentos disueltos en agua?', 'La acuarela utiliza pigmentos mezclados con agua.', 'Facil', 'Activo', '2026-12-04 04:21:10'),
(379, 16, 8, NULL, NULL, 'SISTEMA', '¿Qué función cumple la perspectiva en el dibujo?', 'La perspectiva representa profundidad y distancia en una superficie plana.', 'Intermedio', 'Activo', '2026-12-04 04:21:10'),
(380, 16, 8, NULL, NULL, 'SISTEMA', '¿Qué es una puesta en escena?', 'La puesta en escena integra actuación, espacio, iluminación y otros elementos.', 'Dificil', 'Activo', '2026-12-04 04:21:10'),
(381, 16, 9, NULL, NULL, 'SISTEMA', '¿Cuáles son los colores primarios tradicionales en pintura?', 'En el modelo tradicional de pintura se consideran primarios rojo, amarillo y azul.', 'Facil', 'Activo', '2026-12-04 04:21:10'),
(382, 16, 9, NULL, NULL, 'SISTEMA', '¿Qué elemento del arte se refiere a la trayectoria de un punto?', 'La línea es el recorrido de un punto en una superficie.', 'Intermedio', 'Activo', '2026-12-04 04:21:10'),
(383, 16, 9, NULL, NULL, 'SISTEMA', '¿Qué instrumento pertenece a la familia de percusión?', 'El cajón produce sonido al ser golpeado.', 'Dificil', 'Activo', '2026-12-04 04:21:10'),
(384, 16, 9, NULL, NULL, 'SISTEMA', '¿Qué es el patrimonio cultural?', 'El patrimonio reúne bienes materiales e inmateriales con valor cultural.', 'Facil', 'Activo', '2026-12-04 04:21:10'),
(385, 16, 9, NULL, NULL, 'SISTEMA', '¿Qué técnica artística utiliza pequeñas piezas para formar una imagen?', 'El mosaico compone imágenes con piezas pequeñas de distintos materiales.', 'Intermedio', 'Activo', '2026-12-04 04:21:10'),
(386, 16, 9, NULL, NULL, 'SISTEMA', '¿Qué expresa el ritmo en la música?', 'El ritmo organiza duraciones y acentos de los sonidos.', 'Dificil', 'Activo', '2026-12-04 04:21:10'),
(387, 16, 9, NULL, NULL, 'SISTEMA', '¿Qué es una danza tradicional?', 'Las danzas tradicionales transmiten identidad y costumbres.', 'Facil', 'Activo', '2026-12-04 04:21:10'),
(388, 16, 9, NULL, NULL, 'SISTEMA', '¿Qué técnica consiste en aplicar pigmentos disueltos en agua?', 'La acuarela utiliza pigmentos mezclados con agua.', 'Intermedio', 'Activo', '2026-12-04 04:21:10'),
(389, 16, 9, NULL, NULL, 'SISTEMA', '¿Qué función cumple la perspectiva en el dibujo?', 'La perspectiva representa profundidad y distancia en una superficie plana.', 'Dificil', 'Activo', '2026-12-04 04:21:10'),
(390, 16, 9, NULL, NULL, 'SISTEMA', '¿Qué es una puesta en escena?', 'La puesta en escena integra actuación, espacio, iluminación y otros elementos.', 'Facil', 'Activo', '2026-12-04 04:21:10'),
(391, 16, 10, NULL, NULL, 'SISTEMA', '¿Cuáles son los colores primarios tradicionales en pintura?', 'En el modelo tradicional de pintura se consideran primarios rojo, amarillo y azul.', 'Intermedio', 'Activo', '2026-12-04 04:21:10'),
(392, 16, 10, NULL, NULL, 'SISTEMA', '¿Qué elemento del arte se refiere a la trayectoria de un punto?', 'La línea es el recorrido de un punto en una superficie.', 'Dificil', 'Activo', '2026-12-04 04:21:10'),
(393, 16, 10, NULL, NULL, 'SISTEMA', '¿Qué instrumento pertenece a la familia de percusión?', 'El cajón produce sonido al ser golpeado.', 'Facil', 'Activo', '2026-12-04 04:21:10'),
(394, 16, 10, NULL, NULL, 'SISTEMA', '¿Qué es el patrimonio cultural?', 'El patrimonio reúne bienes materiales e inmateriales con valor cultural.', 'Intermedio', 'Activo', '2026-12-04 04:21:10'),
(395, 16, 10, NULL, NULL, 'SISTEMA', '¿Qué técnica artística utiliza pequeñas piezas para formar una imagen?', 'El mosaico compone imágenes con piezas pequeñas de distintos materiales.', 'Dificil', 'Activo', '2026-12-04 04:21:10'),
(396, 16, 10, NULL, NULL, 'SISTEMA', '¿Qué expresa el ritmo en la música?', 'El ritmo organiza duraciones y acentos de los sonidos.', 'Facil', 'Activo', '2026-12-04 04:21:10'),
(397, 16, 10, NULL, NULL, 'SISTEMA', '¿Qué es una danza tradicional?', 'Las danzas tradicionales transmiten identidad y costumbres.', 'Intermedio', 'Activo', '2026-12-04 04:21:10'),
(398, 16, 10, NULL, NULL, 'SISTEMA', '¿Qué técnica consiste en aplicar pigmentos disueltos en agua?', 'La acuarela utiliza pigmentos mezclados con agua.', 'Dificil', 'Activo', '2026-12-04 04:21:10'),
(399, 16, 10, NULL, NULL, 'SISTEMA', '¿Qué función cumple la perspectiva en el dibujo?', 'La perspectiva representa profundidad y distancia en una superficie plana.', 'Facil', 'Activo', '2026-12-04 04:21:10'),
(400, 16, 10, NULL, NULL, 'SISTEMA', '¿Qué es una puesta en escena?', 'La puesta en escena integra actuación, espacio, iluminación y otros elementos.', 'Intermedio', 'Activo', '2026-12-04 04:21:10');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `respuestas_estudiantes`
--

CREATE TABLE `respuestas_estudiantes` (
  `id_respuesta` int(11) NOT NULL,
  `id_partida_pregunta` int(11) NOT NULL,
  `id_opcion` int(11) DEFAULT NULL,
  `es_correcta` tinyint(1) DEFAULT 0,
  `fecha_respuesta` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `respuestas_estudiantes`
--

INSERT INTO `respuestas_estudiantes` (`id_respuesta`, `id_partida_pregunta`, `id_opcion`, `es_correcta`, `fecha_respuesta`) VALUES
(1, 1, 4, 1, '2026-12-07 08:24:16'),
(2, 2, 20, 1, '2026-12-07 08:24:22'),
(3, 3, 13, 1, '2026-12-07 08:24:29'),
(4, 4, 39, 1, '2026-12-07 08:24:45'),
(5, 5, 26, 1, '2026-12-07 08:24:50');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `secciones`
--

CREATE TABLE `secciones` (
  `id_seccion` int(11) NOT NULL,
  `id_grado` int(11) NOT NULL,
  `nombre` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `secciones`
--

INSERT INTO `secciones` (`id_seccion`, `id_grado`, `nombre`) VALUES
(16, 6, 'A'),
(21, 6, 'B'),
(26, 6, 'C'),
(31, 6, 'D'),
(36, 6, 'E'),
(41, 6, 'F'),
(46, 6, 'G'),
(51, 6, 'H'),
(56, 6, 'I'),
(61, 6, 'J'),
(66, 6, 'K'),
(71, 6, 'L'),
(76, 6, 'M'),
(81, 6, 'N'),
(86, 6, 'O'),
(91, 6, 'P'),
(96, 6, 'Q'),
(101, 6, 'R'),
(17, 7, 'A'),
(22, 7, 'B'),
(27, 7, 'C'),
(32, 7, 'D'),
(37, 7, 'E'),
(42, 7, 'F'),
(47, 7, 'G'),
(52, 7, 'H'),
(57, 7, 'I'),
(62, 7, 'J'),
(67, 7, 'K'),
(72, 7, 'L'),
(77, 7, 'M'),
(82, 7, 'N'),
(87, 7, 'O'),
(92, 7, 'P'),
(97, 7, 'Q'),
(102, 7, 'R'),
(18, 8, 'A'),
(23, 8, 'B'),
(28, 8, 'C'),
(33, 8, 'D'),
(38, 8, 'E'),
(43, 8, 'F'),
(48, 8, 'G'),
(53, 8, 'H'),
(58, 8, 'I'),
(63, 8, 'J'),
(68, 8, 'K'),
(73, 8, 'L'),
(78, 8, 'M'),
(83, 8, 'N'),
(88, 8, 'O'),
(93, 8, 'P'),
(98, 8, 'Q'),
(103, 8, 'R'),
(19, 9, 'A'),
(24, 9, 'B'),
(29, 9, 'C'),
(34, 9, 'D'),
(39, 9, 'E'),
(44, 9, 'F'),
(49, 9, 'G'),
(54, 9, 'H'),
(59, 9, 'I'),
(64, 9, 'J'),
(69, 9, 'K'),
(74, 9, 'L'),
(79, 9, 'M'),
(84, 9, 'N'),
(89, 9, 'O'),
(94, 9, 'P'),
(99, 9, 'Q'),
(104, 9, 'R'),
(20, 10, 'A'),
(25, 10, 'B'),
(30, 10, 'C'),
(35, 10, 'D'),
(40, 10, 'E'),
(45, 10, 'F'),
(50, 10, 'G'),
(55, 10, 'H'),
(60, 10, 'I'),
(65, 10, 'J'),
(70, 10, 'K'),
(75, 10, 'L'),
(80, 10, 'M'),
(85, 10, 'N'),
(90, 10, 'O'),
(95, 10, 'P'),
(100, 10, 'Q'),
(105, 10, 'R');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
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
  `avatar` varchar(20) NOT NULL DEFAULT '?‍♂️',
  `nombre_padre` varchar(150) DEFAULT NULL,
  `telefono_padre` varchar(20) DEFAULT NULL,
  `nombre_madre` varchar(150) DEFAULT NULL,
  `telefono_madre` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nombres`, `apellidos`, `dni`, `usuario`, `correo`, `password`, `rol`, `id_grado`, `id_seccion`, `estado`, `fecha_registro`, `sexo`, `fecha_nacimiento`, `avatar`, `nombre_padre`, `telefono_padre`, `nombre_madre`, `telefono_madre`) VALUES
(8, 'Administrador', 'Sistema', NULL, 'admin', NULL, '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'administrador', NULL, NULL, 'Activo', '2026-12-04 04:06:32', NULL, NULL, '🦸‍♂️', NULL, NULL, NULL, NULL),
(9, 'Carlos', 'Docente Prueba', NULL, 'docente01', NULL, '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'docente', NULL, NULL, 'Activo', '2026-12-04 04:06:32', NULL, NULL, '🦸‍♂️', NULL, NULL, NULL, NULL),
(10, 'Juan', 'Estudiante Prueba', NULL, 'estudiante01', NULL, '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'estudiante', 6, 16, 'Activo', '2026-12-04 04:06:32', NULL, NULL, '🥷', NULL, NULL, NULL, NULL);

--
-- Disparadores `usuarios`
--
DELIMITER $$
CREATE TRIGGER `trg_usuarios_grado_seccion_insert` BEFORE INSERT ON `usuarios` FOR EACH ROW BEGIN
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
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_usuarios_grado_seccion_update` BEFORE UPDATE ON `usuarios` FOR EACH ROW BEGIN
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
END
$$
DELIMITER ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `areas`
--
ALTER TABLE `areas`
  ADD PRIMARY KEY (`id_area`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `aventura_partidas`
--
ALTER TABLE `aventura_partidas`
  ADD PRIMARY KEY (`id_partida_aventura`),
  ADD KEY `idx_aventura_estudiante` (`id_estudiante`,`fecha_inicio`),
  ADD KEY `idx_aventura_estado` (`estado`),
  ADD KEY `fk_aventura_grado` (`id_grado`);

--
-- Indices de la tabla `aventura_preguntas_usadas`
--
ALTER TABLE `aventura_preguntas_usadas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_aventura_pregunta` (`id_partida_aventura`,`id_pregunta`),
  ADD KEY `idx_aventura_pregunta` (`id_pregunta`);

--
-- Indices de la tabla `aventura_respuestas`
--
ALTER TABLE `aventura_respuestas`
  ADD PRIMARY KEY (`id_respuesta_aventura`),
  ADD KEY `idx_aventura_respuestas_partida` (`id_partida_aventura`),
  ADD KEY `idx_aventura_respuestas_pregunta` (`id_pregunta`),
  ADD KEY `fk_aventura_respuestas_opcion` (`id_opcion`);

--
-- Indices de la tabla `cuestionarios`
--
ALTER TABLE `cuestionarios`
  ADD PRIMARY KEY (`id_cuestionario`),
  ADD KEY `id_docente` (`id_docente`),
  ADD KEY `id_area` (`id_area`),
  ADD KEY `id_grado` (`id_grado`),
  ADD KEY `id_seccion` (`id_seccion`);

--
-- Indices de la tabla `cuestionario_preguntas`
--
ALTER TABLE `cuestionario_preguntas`
  ADD PRIMARY KEY (`id_cuestionario`,`id_pregunta`),
  ADD KEY `id_pregunta` (`id_pregunta`);

--
-- Indices de la tabla `estudiantes_logros`
--
ALTER TABLE `estudiantes_logros`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_estudiante` (`id_estudiante`,`id_logro`),
  ADD KEY `id_logro` (`id_logro`);

--
-- Indices de la tabla `grados`
--
ALTER TABLE `grados`
  ADD PRIMARY KEY (`id_grado`),
  ADD UNIQUE KEY `nivel` (`nivel`,`numero`);

--
-- Indices de la tabla `juegos`
--
ALTER TABLE `juegos`
  ADD PRIMARY KEY (`id_juego`),
  ADD KEY `id_area` (`id_area`);

--
-- Indices de la tabla `logros`
--
ALTER TABLE `logros`
  ADD PRIMARY KEY (`id_logro`);

--
-- Indices de la tabla `opciones`
--
ALTER TABLE `opciones`
  ADD PRIMARY KEY (`id_opcion`),
  ADD KEY `id_pregunta` (`id_pregunta`);

--
-- Indices de la tabla `partidas`
--
ALTER TABLE `partidas`
  ADD PRIMARY KEY (`id_partida`),
  ADD KEY `id_cuestionario` (`id_cuestionario`),
  ADD KEY `id_estudiante` (`id_estudiante`);

--
-- Indices de la tabla `partida_preguntas`
--
ALTER TABLE `partida_preguntas`
  ADD PRIMARY KEY (`id_partida_pregunta`),
  ADD UNIQUE KEY `id_partida` (`id_partida`,`id_pregunta`),
  ADD UNIQUE KEY `id_partida_2` (`id_partida`,`orden`),
  ADD KEY `id_pregunta` (`id_pregunta`);

--
-- Indices de la tabla `preguntas`
--
ALTER TABLE `preguntas`
  ADD PRIMARY KEY (`id_pregunta`),
  ADD KEY `id_area` (`id_area`),
  ADD KEY `id_grado` (`id_grado`),
  ADD KEY `id_juego` (`id_juego`),
  ADD KEY `id_docente` (`id_docente`);

--
-- Indices de la tabla `respuestas_estudiantes`
--
ALTER TABLE `respuestas_estudiantes`
  ADD PRIMARY KEY (`id_respuesta`),
  ADD UNIQUE KEY `id_partida_pregunta` (`id_partida_pregunta`),
  ADD KEY `id_opcion` (`id_opcion`);

--
-- Indices de la tabla `secciones`
--
ALTER TABLE `secciones`
  ADD PRIMARY KEY (`id_seccion`),
  ADD UNIQUE KEY `id_grado` (`id_grado`,`nombre`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `usuario` (`usuario`),
  ADD UNIQUE KEY `correo` (`correo`),
  ADD UNIQUE KEY `uq_usuarios_dni` (`dni`),
  ADD KEY `id_grado` (`id_grado`),
  ADD KEY `id_seccion` (`id_seccion`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `areas`
--
ALTER TABLE `areas`
  MODIFY `id_area` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `aventura_partidas`
--
ALTER TABLE `aventura_partidas`
  MODIFY `id_partida_aventura` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de la tabla `aventura_preguntas_usadas`
--
ALTER TABLE `aventura_preguntas_usadas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT de la tabla `aventura_respuestas`
--
ALTER TABLE `aventura_respuestas`
  MODIFY `id_respuesta_aventura` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT de la tabla `cuestionarios`
--
ALTER TABLE `cuestionarios`
  MODIFY `id_cuestionario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `estudiantes_logros`
--
ALTER TABLE `estudiantes_logros`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `grados`
--
ALTER TABLE `grados`
  MODIFY `id_grado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `juegos`
--
ALTER TABLE `juegos`
  MODIFY `id_juego` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de la tabla `logros`
--
ALTER TABLE `logros`
  MODIFY `id_logro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `opciones`
--
ALTER TABLE `opciones`
  MODIFY `id_opcion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1586;

--
-- AUTO_INCREMENT de la tabla `partidas`
--
ALTER TABLE `partidas`
  MODIFY `id_partida` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `partida_preguntas`
--
ALTER TABLE `partida_preguntas`
  MODIFY `id_partida_pregunta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `preguntas`
--
ALTER TABLE `preguntas`
  MODIFY `id_pregunta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=401;

--
-- AUTO_INCREMENT de la tabla `respuestas_estudiantes`
--
ALTER TABLE `respuestas_estudiantes`
  MODIFY `id_respuesta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `secciones`
--
ALTER TABLE `secciones`
  MODIFY `id_seccion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=106;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `aventura_partidas`
--
ALTER TABLE `aventura_partidas`
  ADD CONSTRAINT `fk_aventura_estudiante` FOREIGN KEY (`id_estudiante`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_aventura_grado` FOREIGN KEY (`id_grado`) REFERENCES `grados` (`id_grado`) ON DELETE SET NULL;

--
-- Filtros para la tabla `aventura_preguntas_usadas`
--
ALTER TABLE `aventura_preguntas_usadas`
  ADD CONSTRAINT `fk_aventura_usadas_partida` FOREIGN KEY (`id_partida_aventura`) REFERENCES `aventura_partidas` (`id_partida_aventura`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_aventura_usadas_pregunta` FOREIGN KEY (`id_pregunta`) REFERENCES `preguntas` (`id_pregunta`) ON DELETE CASCADE;

--
-- Filtros para la tabla `aventura_respuestas`
--
ALTER TABLE `aventura_respuestas`
  ADD CONSTRAINT `fk_aventura_respuestas_opcion` FOREIGN KEY (`id_opcion`) REFERENCES `opciones` (`id_opcion`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_aventura_respuestas_partida` FOREIGN KEY (`id_partida_aventura`) REFERENCES `aventura_partidas` (`id_partida_aventura`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_aventura_respuestas_pregunta` FOREIGN KEY (`id_pregunta`) REFERENCES `preguntas` (`id_pregunta`) ON DELETE CASCADE;

--
-- Filtros para la tabla `cuestionarios`
--
ALTER TABLE `cuestionarios`
  ADD CONSTRAINT `cuestionarios_ibfk_1` FOREIGN KEY (`id_docente`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `cuestionarios_ibfk_2` FOREIGN KEY (`id_area`) REFERENCES `areas` (`id_area`),
  ADD CONSTRAINT `cuestionarios_ibfk_3` FOREIGN KEY (`id_grado`) REFERENCES `grados` (`id_grado`),
  ADD CONSTRAINT `cuestionarios_ibfk_4` FOREIGN KEY (`id_seccion`) REFERENCES `secciones` (`id_seccion`);

--
-- Filtros para la tabla `cuestionario_preguntas`
--
ALTER TABLE `cuestionario_preguntas`
  ADD CONSTRAINT `cuestionario_preguntas_ibfk_1` FOREIGN KEY (`id_cuestionario`) REFERENCES `cuestionarios` (`id_cuestionario`) ON DELETE CASCADE,
  ADD CONSTRAINT `cuestionario_preguntas_ibfk_2` FOREIGN KEY (`id_pregunta`) REFERENCES `preguntas` (`id_pregunta`) ON DELETE CASCADE;

--
-- Filtros para la tabla `estudiantes_logros`
--
ALTER TABLE `estudiantes_logros`
  ADD CONSTRAINT `estudiantes_logros_ibfk_1` FOREIGN KEY (`id_estudiante`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `estudiantes_logros_ibfk_2` FOREIGN KEY (`id_logro`) REFERENCES `logros` (`id_logro`);

--
-- Filtros para la tabla `juegos`
--
ALTER TABLE `juegos`
  ADD CONSTRAINT `juegos_ibfk_1` FOREIGN KEY (`id_area`) REFERENCES `areas` (`id_area`);

--
-- Filtros para la tabla `opciones`
--
ALTER TABLE `opciones`
  ADD CONSTRAINT `opciones_ibfk_1` FOREIGN KEY (`id_pregunta`) REFERENCES `preguntas` (`id_pregunta`) ON DELETE CASCADE;

--
-- Filtros para la tabla `partidas`
--
ALTER TABLE `partidas`
  ADD CONSTRAINT `partidas_ibfk_1` FOREIGN KEY (`id_cuestionario`) REFERENCES `cuestionarios` (`id_cuestionario`),
  ADD CONSTRAINT `partidas_ibfk_2` FOREIGN KEY (`id_estudiante`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `partida_preguntas`
--
ALTER TABLE `partida_preguntas`
  ADD CONSTRAINT `partida_preguntas_ibfk_1` FOREIGN KEY (`id_partida`) REFERENCES `partidas` (`id_partida`) ON DELETE CASCADE,
  ADD CONSTRAINT `partida_preguntas_ibfk_2` FOREIGN KEY (`id_pregunta`) REFERENCES `preguntas` (`id_pregunta`);

--
-- Filtros para la tabla `preguntas`
--
ALTER TABLE `preguntas`
  ADD CONSTRAINT `preguntas_ibfk_1` FOREIGN KEY (`id_area`) REFERENCES `areas` (`id_area`),
  ADD CONSTRAINT `preguntas_ibfk_2` FOREIGN KEY (`id_grado`) REFERENCES `grados` (`id_grado`),
  ADD CONSTRAINT `preguntas_ibfk_3` FOREIGN KEY (`id_juego`) REFERENCES `juegos` (`id_juego`),
  ADD CONSTRAINT `preguntas_ibfk_4` FOREIGN KEY (`id_docente`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `respuestas_estudiantes`
--
ALTER TABLE `respuestas_estudiantes`
  ADD CONSTRAINT `respuestas_estudiantes_ibfk_1` FOREIGN KEY (`id_partida_pregunta`) REFERENCES `partida_preguntas` (`id_partida_pregunta`) ON DELETE CASCADE,
  ADD CONSTRAINT `respuestas_estudiantes_ibfk_2` FOREIGN KEY (`id_opcion`) REFERENCES `opciones` (`id_opcion`);

--
-- Filtros para la tabla `secciones`
--
ALTER TABLE `secciones`
  ADD CONSTRAINT `secciones_ibfk_1` FOREIGN KEY (`id_grado`) REFERENCES `grados` (`id_grado`);

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`id_grado`) REFERENCES `grados` (`id_grado`),
  ADD CONSTRAINT `usuarios_ibfk_2` FOREIGN KEY (`id_seccion`) REFERENCES `secciones` (`id_seccion`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
