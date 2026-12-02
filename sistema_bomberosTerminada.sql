-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 01-12-2026 a las 19:39:15
-- Versión del servidor: 10.11.16-MariaDB
-- Versión de PHP: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `sistema_bomberos`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `bomberos`
--

CREATE TABLE `bomberos` (
  `id_bombero` int(11) NOT NULL,
  `nombre` varchar(60) DEFAULT NULL,
  `apellido` varchar(60) DEFAULT NULL,
  `DNI` int(11) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `legajo` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `bomberos`
--

INSERT INTO `bomberos` (`id_bombero`, `nombre`, `apellido`, `DNI`, `telefono`, `legajo`) VALUES
(1, 'Juan', 'Perez', 30123456, '29145678901', 101),
(2, 'Martin', 'Cirio', 32456789, '2915541667', 102),
(3, 'Romina', 'Gonzalez', 35678901, '2915982671', 103),
(4, 'Lucas', 'Fernandez', 38901234, '2912953784', 104),
(5, 'Camila', 'Martinez', 40123456, '2915978111', 105),
(10, 'tomas', 'anguita', 47666777, '291676767', 67);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `id_categoria` int(11) NOT NULL,
  `nombre` varchar(60) DEFAULT NULL,
  `descripcion` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`id_categoria`, `nombre`, `descripcion`) VALUES
(1, 'Proteccion', 'Elementos de proteccion personal'),
(2, 'Herramientas', 'Herramientas de trabajo'),
(3, 'Extincion', 'Elementos para combatir incendios'),
(4, 'Primeros auxilios', 'Elementos para asistencia medica'),
(5, 'Rescate', 'Elementos utilizados en rescates');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `emergencia`
--

CREATE TABLE `emergencia` (
  `id_emergencia` int(11) NOT NULL,
  `id_tipo` int(11) DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `hora` time DEFAULT NULL,
  `direccion` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `emergencia`
--

INSERT INTO `emergencia` (`id_emergencia`, `id_tipo`, `fecha`, `hora`, `direccion`) VALUES
(1, 1, '2026-11-01', '10:30:00', 'Av. Alem 450'),
(2, 2, '2026-11-01', '14:15:00', 'Calle San Martin 320'),
(3, 3, '2026-11-02', '09:45:00', 'Ruta 3'),
(4, 1, '2026-11-02', '18:20:00', 'Belgrano 780'),
(5, 2, '2026-11-03', '16:00:00', 'Rivadavia 560');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `material`
--

CREATE TABLE `material` (
  `id_material` int(11) NOT NULL,
  `nombre` varchar(60) DEFAULT NULL,
  `estado` varchar(60) DEFAULT NULL,
  `cantidad` int(11) DEFAULT NULL,
  `descripcion` varchar(100) DEFAULT NULL,
  `id_categoria` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `material`
--

INSERT INTO `material` (`id_material`, `nombre`, `estado`, `cantidad`, `descripcion`, `id_categoria`) VALUES
(1, 'Casco', 'Disponible', 20, 'Casco de proteccion para bomberos', 1),
(2, 'Extintores', 'Disponible', 15, 'Extintores para combatir incendios', 3),
(3, 'Guantes', 'Disponible', 30, 'Guantes de proteccion', 1),
(4, 'Botiquin', 'Disponible', 5, 'Elementos de primeros auxilios', 4),
(5, 'Hacha', 'Disponible', 8, 'Herramienta para rescate y acceso', 2),
(8, 'manguera', 'bueno', 0, 'hola', 3),
(9, 'prueba2', 'malo', 3, 'no', 2),
(10, 'prueba 3', 'regular', 2, 'no', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `movimiento`
--

CREATE TABLE `movimiento` (
  `id_movimiento` int(11) NOT NULL,
  `id_material` int(11) DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `tipo` varchar(30) DEFAULT NULL,
  `ingreso` int(11) DEFAULT NULL,
  `retiro` int(11) DEFAULT NULL,
  `observaciones` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `movimiento`
--

INSERT INTO `movimiento` (`id_movimiento`, `id_material`, `fecha`, `tipo`, `ingreso`, `retiro`, `observaciones`) VALUES
(4, 2, '2026-12-01', 'donacion', 12, 2, 'holaaaaa');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `participacion_bomberos`
--

CREATE TABLE `participacion_bomberos` (
  `id_participacion` int(11) NOT NULL,
  `id_bombero` int(11) DEFAULT NULL,
  `id_emergencia` int(11) DEFAULT NULL,
  `presente` varchar(10) DEFAULT NULL,
  `salio_emergencia` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `persona_accidentada`
--

CREATE TABLE `persona_accidentada` (
  `id_persona` int(11) NOT NULL,
  `id_emergencia` int(11) DEFAULT NULL,
  `nombre` varchar(60) DEFAULT NULL,
  `apellido` varchar(60) DEFAULT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `DNI` int(11) DEFAULT NULL,
  `observaciones` varchar(150) DEFAULT NULL,
  `estado` varchar(60) DEFAULT NULL,
  `sexo` varchar(60) DEFAULT NULL,
  `edad` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `salida_vehiculo`
--

CREATE TABLE `salida_vehiculo` (
  `id_emergencia` int(11) NOT NULL,
  `id_vehiculo` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_emergencia`
--

CREATE TABLE `tipo_emergencia` (
  `id_tipo` int(11) NOT NULL,
  `nombre` varchar(60) DEFAULT NULL,
  `descripcion` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tipo_emergencia`
--

INSERT INTO `tipo_emergencia` (`id_tipo`, `nombre`, `descripcion`) VALUES
(1, 'Incendio', 'Incendios en propiedades, campos o vehiculos'),
(2, 'Accidente', 'Accidentes de tránsito'),
(3, 'Rescate', 'Rescate de personas o animales'),
(4, 'inundacion', 'Emergencias por inundaciones'),
(5, 'Materiales Peligrosos', 'Derrames o sustancias peligrosas');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `uso_material`
--

CREATE TABLE `uso_material` (
  `id_emergencia` int(11) NOT NULL,
  `id_material` int(11) NOT NULL,
  `cantidad_utilizada` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vehiculos`
--

CREATE TABLE `vehiculos` (
  `id_vehiculo` int(11) NOT NULL,
  `h_entrada` time DEFAULT NULL,
  `h_salida` time DEFAULT NULL,
  `tipo` varchar(60) DEFAULT NULL,
  `estado` varchar(60) DEFAULT NULL,
  `numero` int(11) DEFAULT NULL,
  `patente` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `vehiculos`
--

INSERT INTO `vehiculos` (`id_vehiculo`, `h_entrada`, `h_salida`, `tipo`, `estado`, `numero`, `patente`) VALUES
(1, '08:00:00', '12:34:00', 'Autobomba', 'Disponible', 1, 'AB123CD'),
(2, '09:30:00', '11:32:00', 'Camioneta', 'Disponible', 2, 'AC456EF'),
(3, '10:05:00', '14:09:00', 'Unidad de rescate', 'Disponible', 3, 'AD789GH'),
(4, '07:39:00', '13:15:00', 'Autobomba', 'En mantenimiento', 4, 'AE123JK');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `bomberos`
--
ALTER TABLE `bomberos`
  ADD PRIMARY KEY (`id_bombero`);

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Indices de la tabla `emergencia`
--
ALTER TABLE `emergencia`
  ADD PRIMARY KEY (`id_emergencia`),
  ADD KEY `id_tipo` (`id_tipo`);

--
-- Indices de la tabla `material`
--
ALTER TABLE `material`
  ADD PRIMARY KEY (`id_material`),
  ADD KEY `id_categoria` (`id_categoria`);

--
-- Indices de la tabla `movimiento`
--
ALTER TABLE `movimiento`
  ADD PRIMARY KEY (`id_movimiento`),
  ADD KEY `id_material` (`id_material`);

--
-- Indices de la tabla `participacion_bomberos`
--
ALTER TABLE `participacion_bomberos`
  ADD PRIMARY KEY (`id_participacion`),
  ADD KEY `id_bombero` (`id_bombero`),
  ADD KEY `id_emergencia` (`id_emergencia`);

--
-- Indices de la tabla `persona_accidentada`
--
ALTER TABLE `persona_accidentada`
  ADD PRIMARY KEY (`id_persona`),
  ADD KEY `id_emergencia` (`id_emergencia`);

--
-- Indices de la tabla `salida_vehiculo`
--
ALTER TABLE `salida_vehiculo`
  ADD PRIMARY KEY (`id_emergencia`,`id_vehiculo`),
  ADD KEY `id_vehiculo` (`id_vehiculo`);

--
-- Indices de la tabla `tipo_emergencia`
--
ALTER TABLE `tipo_emergencia`
  ADD PRIMARY KEY (`id_tipo`);

--
-- Indices de la tabla `uso_material`
--
ALTER TABLE `uso_material`
  ADD PRIMARY KEY (`id_emergencia`,`id_material`),
  ADD KEY `id_material` (`id_material`);

--
-- Indices de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  ADD PRIMARY KEY (`id_vehiculo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `bomberos`
--
ALTER TABLE `bomberos`
  MODIFY `id_bombero` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `emergencia`
--
ALTER TABLE `emergencia`
  MODIFY `id_emergencia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT de la tabla `material`
--
ALTER TABLE `material`
  MODIFY `id_material` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `movimiento`
--
ALTER TABLE `movimiento`
  MODIFY `id_movimiento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `participacion_bomberos`
--
ALTER TABLE `participacion_bomberos`
  MODIFY `id_participacion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `persona_accidentada`
--
ALTER TABLE `persona_accidentada`
  MODIFY `id_persona` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `tipo_emergencia`
--
ALTER TABLE `tipo_emergencia`
  MODIFY `id_tipo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  MODIFY `id_vehiculo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `emergencia`
--
ALTER TABLE `emergencia`
  ADD CONSTRAINT `emergencia_ibfk_1` FOREIGN KEY (`id_tipo`) REFERENCES `tipo_emergencia` (`id_tipo`);

--
-- Filtros para la tabla `material`
--
ALTER TABLE `material`
  ADD CONSTRAINT `material_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`);

--
-- Filtros para la tabla `movimiento`
--
ALTER TABLE `movimiento`
  ADD CONSTRAINT `movimiento_ibfk_1` FOREIGN KEY (`id_material`) REFERENCES `material` (`id_material`);

--
-- Filtros para la tabla `participacion_bomberos`
--
ALTER TABLE `participacion_bomberos`
  ADD CONSTRAINT `participacion_bomberos_ibfk_1` FOREIGN KEY (`id_bombero`) REFERENCES `bomberos` (`id_bombero`),
  ADD CONSTRAINT `participacion_bomberos_ibfk_2` FOREIGN KEY (`id_emergencia`) REFERENCES `emergencia` (`id_emergencia`);

--
-- Filtros para la tabla `persona_accidentada`
--
ALTER TABLE `persona_accidentada`
  ADD CONSTRAINT `persona_accidentada_ibfk_1` FOREIGN KEY (`id_emergencia`) REFERENCES `emergencia` (`id_emergencia`);

--
-- Filtros para la tabla `salida_vehiculo`
--
ALTER TABLE `salida_vehiculo`
  ADD CONSTRAINT `salida_vehiculo_ibfk_1` FOREIGN KEY (`id_emergencia`) REFERENCES `emergencia` (`id_emergencia`),
  ADD CONSTRAINT `salida_vehiculo_ibfk_2` FOREIGN KEY (`id_vehiculo`) REFERENCES `vehiculos` (`id_vehiculo`);

--
-- Filtros para la tabla `uso_material`
--
ALTER TABLE `uso_material`
  ADD CONSTRAINT `uso_material_ibfk_1` FOREIGN KEY (`id_emergencia`) REFERENCES `emergencia` (`id_emergencia`),
  ADD CONSTRAINT `uso_material_ibfk_2` FOREIGN KEY (`id_material`) REFERENCES `material` (`id_material`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
