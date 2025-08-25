-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 12-08-2025 a las 22:52:30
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
-- Base de datos: `school_event`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `agenda_escolar`
--

CREATE TABLE `agenda_escolar` (
  `Codigo_Agend` varchar(10) NOT NULL,
  `Codigo_Event` varchar(10) NOT NULL,
  `Titulo` varchar(25) NOT NULL,
  `Fecha` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `eventos`
--

CREATE TABLE `eventos` (
  `Codigo_Event` varchar(10) NOT NULL,
  `Tipo_Event` varchar(25) NOT NULL,
  `Fecha_ingre` date NOT NULL,
  `Hora` time NOT NULL,
  `Fecha_Final` datetime NOT NULL,
  `Lugar_Event` varchar(35) NOT NULL,
  `Modalidad` varchar(20) NOT NULL,
  `Descrp_Event` varchar(50) NOT NULL,
  `Objetiv_Event` varchar(50) NOT NULL,
  `Control_Person` varchar(13) NOT NULL,
  `Nomb_Event` varchar(35) NOT NULL,
  `Grupo_Destinad` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `evento_recursos`
--

CREATE TABLE `evento_recursos` (
  `Codigo_Event` varchar(10) NOT NULL,
  `Codigo_Recurs` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notificaciones`
--

CREATE TABLE `notificaciones` (
  `Codigo_Notifi` varchar(10) NOT NULL,
  `Codigo_Event` varchar(10) NOT NULL,
  `Tipo_Notifi` varchar(15) NOT NULL,
  `Canal_Envio` varchar(25) NOT NULL,
  `Mensaje` text NOT NULL,
  `Fecha_Crea` datetime NOT NULL,
  `Titulo` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `recurso_logistica`
--

CREATE TABLE `recurso_logistica` (
  `Codigo_Recurs` varchar(10) NOT NULL,
  `Nomb_Recurs` varchar(25) NOT NULL,
  `Tipo_Recurs` varchar(15) NOT NULL,
  `Ubicacion` varchar(40) NOT NULL,
  `Estado` varchar(20) NOT NULL,
  `Fecha_Entreg` datetime NOT NULL,
  `Fecha_Devoluc` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reportes`
--

CREATE TABLE `reportes` (
  `Codigo_Report` varchar(10) NOT NULL,
  `Codigo_Usuar` varchar(10) NOT NULL,
  `Codigo_Event` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `Codigo_Rol` varchar(10) NOT NULL,
  `Nomb_Rol` varchar(18) NOT NULL,
  `Descrip_Rol` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `Codigo_Usuar` varchar(10) NOT NULL,
  `Nombre` varchar(25) NOT NULL,
  `Documento` bigint(20) NOT NULL,
  `Tip_Doc` varchar(6) NOT NULL,
  `Usuario` varchar(27) NOT NULL,
  `Contrasena` varchar(25) NOT NULL,
  `Correo` varchar(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_roles`
--

CREATE TABLE `usuario_roles` (
  `Codigo_Usuar` varchar(10) NOT NULL,
  `Codigo_Rol` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `agenda_escolar`
--
ALTER TABLE `agenda_escolar`
  ADD PRIMARY KEY (`Codigo_Agend`),
  ADD KEY `Codigo_Event` (`Codigo_Event`);

--
-- Indices de la tabla `eventos`
--
ALTER TABLE `eventos`
  ADD PRIMARY KEY (`Codigo_Event`);

--
-- Indices de la tabla `evento_recursos`
--
ALTER TABLE `evento_recursos`
  ADD PRIMARY KEY (`Codigo_Event`,`Codigo_Recurs`),
  ADD KEY `Codigo_Recurs` (`Codigo_Recurs`);

--
-- Indices de la tabla `notificaciones`
--
ALTER TABLE `notificaciones`
  ADD PRIMARY KEY (`Codigo_Notifi`),
  ADD KEY `Codigo_Event` (`Codigo_Event`);

--
-- Indices de la tabla `recurso_logistica`
--
ALTER TABLE `recurso_logistica`
  ADD PRIMARY KEY (`Codigo_Recurs`);

--
-- Indices de la tabla `reportes`
--
ALTER TABLE `reportes`
  ADD PRIMARY KEY (`Codigo_Report`),
  ADD KEY `Codigo_Usuar` (`Codigo_Usuar`),
  ADD KEY `Codigo_Event` (`Codigo_Event`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`Codigo_Rol`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`Codigo_Usuar`);

--
-- Indices de la tabla `usuario_roles`
--
ALTER TABLE `usuario_roles`
  ADD PRIMARY KEY (`Codigo_Usuar`,`Codigo_Rol`),
  ADD KEY `Codigo_Rol` (`Codigo_Rol`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `agenda_escolar`
--
ALTER TABLE `agenda_escolar`
  ADD CONSTRAINT `agenda_escolar_ibfk_1` FOREIGN KEY (`Codigo_Event`) REFERENCES `eventos` (`Codigo_Event`) ON DELETE CASCADE;

--
-- Filtros para la tabla `evento_recursos`
--
ALTER TABLE `evento_recursos`
  ADD CONSTRAINT `evento_recursos_ibfk_1` FOREIGN KEY (`Codigo_Event`) REFERENCES `eventos` (`Codigo_Event`) ON DELETE CASCADE,
  ADD CONSTRAINT `evento_recursos_ibfk_2` FOREIGN KEY (`Codigo_Recurs`) REFERENCES `recurso_logistica` (`Codigo_Recurs`) ON DELETE CASCADE;

--
-- Filtros para la tabla `notificaciones`
--
ALTER TABLE `notificaciones`
  ADD CONSTRAINT `notificaciones_ibfk_1` FOREIGN KEY (`Codigo_Event`) REFERENCES `eventos` (`Codigo_Event`) ON DELETE CASCADE;

--
-- Filtros para la tabla `reportes`
--
ALTER TABLE `reportes`
  ADD CONSTRAINT `reportes_ibfk_1` FOREIGN KEY (`Codigo_Usuar`) REFERENCES `usuario` (`Codigo_Usuar`) ON DELETE CASCADE,
  ADD CONSTRAINT `reportes_ibfk_2` FOREIGN KEY (`Codigo_Event`) REFERENCES `eventos` (`Codigo_Event`) ON DELETE CASCADE;

--
-- Filtros para la tabla `usuario_roles`
--
ALTER TABLE `usuario_roles`
  ADD CONSTRAINT `usuario_roles_ibfk_1` FOREIGN KEY (`Codigo_Usuar`) REFERENCES `usuario` (`Codigo_Usuar`) ON DELETE CASCADE,
  ADD CONSTRAINT `usuario_roles_ibfk_2` FOREIGN KEY (`Codigo_Rol`) REFERENCES `roles` (`Codigo_Rol`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
