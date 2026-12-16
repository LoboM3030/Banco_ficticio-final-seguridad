-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 11-12-2024 a las 00:25:25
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
-- Base de datos: `final_seguridad`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cuentas_bancarias`
--

CREATE TABLE `cuentas_bancarias` (
  `id_cuenta` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `numero_cuenta` varchar(20) NOT NULL,
  `saldo` decimal(15,2) NOT NULL DEFAULT 0.00,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cuentas_bancarias`
--

INSERT INTO `cuentas_bancarias` (`id_cuenta`, `id_usuario`, `numero_cuenta`, `saldo`, `fecha_creacion`) VALUES
(1, 1, '32456453', 999690.00, '2024-12-06 18:14:07'),
(2, 2, '87678665', 500.00, '2024-12-06 19:08:12'),
(3, 3, '15563274', 1010.00, '2024-12-07 04:34:02');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `permisos`
--

CREATE TABLE `permisos` (
  `id_permiso` int(11) NOT NULL,
  `nombre_permiso` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `permisos`
--

INSERT INTO `permisos` (`id_permiso`, `nombre_permiso`, `descripcion`) VALUES
(1, 'ver_dashboard_cliente', 'Acceso al dashboard del cliente'),
(2, 'ver_dashboard_empleado', 'Acceso al dashboard del empleado'),
(3, 'ver_dashboard_admin', 'Acceso al dashboard del administrador'),
(4, 'ver_clientes', 'Ver la lista de clientes'),
(5, 'ver_empleados', 'Ver la lista de empleados'),
(6, 'realizar_transferencias', 'Realizar transferencias bancarias'),
(7, 'aprobar_transferencias', 'Aprobar transferencias en nombre de otros'),
(8, 'editar_perfil', 'editar perfil personal'),
(9, 'eliminar_clientes', 'seccion eliminar cliente'),
(10, 'editar_roles', 'seccion editar roles'),
(11, 'editar_permisos', 'seccion editar permisos'),
(12, 'crear_cuentas', 'crear cuentas bancarias'),
(13, 'editar_empleado', 'seccion editar empleados'),
(14, 'eliminar_empleados', 'seccion eliminar empleados'),
(15, 'editar_roles_permisos', 'seccion editar roles y permisos');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id_rol` int(11) NOT NULL,
  `nombre_rol` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id_rol`, `nombre_rol`) VALUES
(1, 'admin'),
(3, 'cliente'),
(2, 'empleado');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles_permisos`
--

CREATE TABLE `roles_permisos` (
  `id_rol` int(11) NOT NULL,
  `id_permiso` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `roles_permisos`
--

INSERT INTO `roles_permisos` (`id_rol`, `id_permiso`) VALUES
(1, 3),
(1, 4),
(1, 5),
(1, 7),
(1, 9),
(1, 10),
(1, 11),
(1, 12),
(1, 13),
(1, 14),
(1, 15),
(2, 2),
(2, 4),
(3, 1),
(3, 6),
(3, 8);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tarjetas_credito`
--

CREATE TABLE `tarjetas_credito` (
  `id_tarjeta` int(11) NOT NULL,
  `numero_tarjeta` varchar(19) NOT NULL,
  `fecha_expiracion` varchar(5) NOT NULL,
  `tipo_tarjeta` enum('VISA','Mastercard','American Express','Discover') NOT NULL,
  `limite_credito` decimal(10,2) NOT NULL,
  `saldo_disponible` decimal(10,2) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `numero_cuenta` varchar(20) DEFAULT NULL,
  `saldo_cuenta` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tarjetas_credito`
--

INSERT INTO `tarjetas_credito` (`id_tarjeta`, `numero_tarjeta`, `fecha_expiracion`, `tipo_tarjeta`, `limite_credito`, `saldo_disponible`, `id_usuario`, `numero_cuenta`, `saldo_cuenta`) VALUES
(1, '4000 0000 0000 0004', '12/24', 'Mastercard', 0.00, 5000.00, 1, '32456453', 999800.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tarjetas_debito`
--

CREATE TABLE `tarjetas_debito` (
  `id_tarjeta` int(11) NOT NULL,
  `numero_tarjeta` varchar(19) NOT NULL,
  `fecha_expiracion` varchar(5) NOT NULL,
  `tipo_tarjeta` enum('VISA','Mastercard','American Express','Discover') NOT NULL,
  `saldo_disponible` decimal(10,2) NOT NULL,
  `numero_cuenta` varchar(20) NOT NULL,
  `saldo_cuenta` decimal(10,2) DEFAULT NULL,
  `id_usuario` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tarjetas_debito`
--

INSERT INTO `tarjetas_debito` (`id_tarjeta`, `numero_tarjeta`, `fecha_expiracion`, `tipo_tarjeta`, `saldo_disponible`, `numero_cuenta`, `saldo_cuenta`, `id_usuario`) VALUES
(2, '5500 0000 0000 0004', '11/25', 'VISA', 1500.00, '32456453', 999800.00, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `transferencias`
--

CREATE TABLE `transferencias` (
  `id_transferencia` int(11) NOT NULL,
  `id_cuenta_origen` int(11) NOT NULL,
  `id_cuenta_destino` int(11) NOT NULL,
  `monto` decimal(15,2) NOT NULL,
  `fecha_transferencia` timestamp NOT NULL DEFAULT current_timestamp(),
  `token_validacion` varchar(255) NOT NULL,
  `saldo_restante` decimal(10,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `transferencias`
--

INSERT INTO `transferencias` (`id_transferencia`, `id_cuenta_origen`, `id_cuenta_destino`, `monto`, `fecha_transferencia`, `token_validacion`, `saldo_restante`) VALUES
(1, 1, 2, 200.00, '2024-12-06 19:14:54', '113dca13320f20ebf9e3f6312fb15c6d', 999800),
(2, 1, 2, 100.00, '2024-12-07 03:52:12', 'cc5ccfba9d18443d6113a8d6586e6e7c', 999700),
(3, 1, 3, 10.00, '2024-12-08 19:39:43', '0fffb1b523118fa27350f951d0a3e9ed', 999690);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `id_rol` int(11) NOT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nombre`, `email`, `password`, `id_rol`, `fecha_registro`) VALUES
(1, 'milagros', 'mlobo2424@gmail.com', 'scrypt:32768:8:1$DYiJrN4oggByB3ea$622bb09702133daf54d021d73d031a929b602897a3496fe49dba8c4d64b71f783a7f0c41655b48393564b05bdb23e7a355be599829e7ca16bf94aa5539fa4630', 3, '2024-12-06 03:35:24'),
(2, 'tian', 'tian@gmail.com', 'scrypt:32768:8:1$F7CSLDKJyHsdPj1N$0572d925e05701e659dcf97b227cd254e5d8e829468cdf753aea97c9d82cd18a016ff2aa5339d9ffd16fa09fe9a7047125704b06c1391794d1f5aef43b68651b', 3, '2024-12-06 19:04:56'),
(3, 'juan Roman', 'boca@gmail.com', 'scrypt:32768:8:1$YyUxIzgoc7A8XACd$1175a5911d808d865abc58549959adfc8b5003f50ed553a58acf986a7ed9f05529c97966a2b10644ab9248fe4a6e0656f85fc6f1d627d2e3de46ce9367a3b2f2', 3, '2024-12-07 04:58:42'),
(4, 'Homero', 'homero@gmail.com', 'scrypt:32768:8:1$Xy8vILQwsCdlNHWi$a19bf6938b03f549c4b86d50157b2a3e4e3ae90ece2661ee14ebbd35570fbfab66ef8b413766e0c45256787392400edddd363bff3955b5479c22d63e6672a60e', 2, '2024-12-08 22:31:25'),
(5, 'Laura', 'laura@gmail.com', 'scrypt:32768:8:1$V1sLKERpy3vaxFCn$47694bcd70eeaf622c1cb327978e207bc8748bbb600c05d7500cb51c4631ce33f2f8c0c577f6b259464586aac99ec0f3019acd7adb67922083bb3639d621ea92', 2, '2024-12-08 22:32:17'),
(6, 'bruno', 'bruno@gmail.com', 'scrypt:32768:8:1$C96UKDHSUD5JAsw3$82a1709201a8ff564ba686b772b5e63223f03c3f675917bc8b9ae2364d822b14a81a741d4618c5e799bc8f3bc4224e0acc5b9712e08b32a310fcc378265fdf86', 1, '2024-12-10 23:22:55');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cuentas_bancarias`
--
ALTER TABLE `cuentas_bancarias`
  ADD PRIMARY KEY (`id_cuenta`),
  ADD UNIQUE KEY `numero_cuenta` (`numero_cuenta`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `permisos`
--
ALTER TABLE `permisos`
  ADD PRIMARY KEY (`id_permiso`),
  ADD UNIQUE KEY `nombre_permiso` (`nombre_permiso`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id_rol`),
  ADD UNIQUE KEY `nombre_rol` (`nombre_rol`);

--
-- Indices de la tabla `roles_permisos`
--
ALTER TABLE `roles_permisos`
  ADD PRIMARY KEY (`id_rol`,`id_permiso`),
  ADD KEY `id_permiso` (`id_permiso`);

--
-- Indices de la tabla `tarjetas_credito`
--
ALTER TABLE `tarjetas_credito`
  ADD PRIMARY KEY (`id_tarjeta`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `numero_cuenta` (`numero_cuenta`);

--
-- Indices de la tabla `tarjetas_debito`
--
ALTER TABLE `tarjetas_debito`
  ADD PRIMARY KEY (`id_tarjeta`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `numero_cuenta` (`numero_cuenta`);

--
-- Indices de la tabla `transferencias`
--
ALTER TABLE `transferencias`
  ADD PRIMARY KEY (`id_transferencia`),
  ADD KEY `id_cuenta_origen` (`id_cuenta_origen`),
  ADD KEY `id_cuenta_destino` (`id_cuenta_destino`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `id_rol` (`id_rol`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cuentas_bancarias`
--
ALTER TABLE `cuentas_bancarias`
  MODIFY `id_cuenta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `permisos`
--
ALTER TABLE `permisos`
  MODIFY `id_permiso` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `id_rol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `tarjetas_credito`
--
ALTER TABLE `tarjetas_credito`
  MODIFY `id_tarjeta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `tarjetas_debito`
--
ALTER TABLE `tarjetas_debito`
  MODIFY `id_tarjeta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `transferencias`
--
ALTER TABLE `transferencias`
  MODIFY `id_transferencia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `cuentas_bancarias`
--
ALTER TABLE `cuentas_bancarias`
  ADD CONSTRAINT `cuentas_bancarias_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `roles_permisos`
--
ALTER TABLE `roles_permisos`
  ADD CONSTRAINT `roles_permisos_ibfk_1` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`) ON DELETE CASCADE,
  ADD CONSTRAINT `roles_permisos_ibfk_2` FOREIGN KEY (`id_permiso`) REFERENCES `permisos` (`id_permiso`) ON DELETE CASCADE;

--
-- Filtros para la tabla `tarjetas_credito`
--
ALTER TABLE `tarjetas_credito`
  ADD CONSTRAINT `tarjetas_credito_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `tarjetas_credito_ibfk_2` FOREIGN KEY (`numero_cuenta`) REFERENCES `cuentas_bancarias` (`numero_cuenta`);

--
-- Filtros para la tabla `tarjetas_debito`
--
ALTER TABLE `tarjetas_debito`
  ADD CONSTRAINT `tarjetas_debito_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `tarjetas_debito_ibfk_2` FOREIGN KEY (`numero_cuenta`) REFERENCES `cuentas_bancarias` (`numero_cuenta`);

--
-- Filtros para la tabla `transferencias`
--
ALTER TABLE `transferencias`
  ADD CONSTRAINT `transferencias_ibfk_1` FOREIGN KEY (`id_cuenta_origen`) REFERENCES `cuentas_bancarias` (`id_cuenta`),
  ADD CONSTRAINT `transferencias_ibfk_2` FOREIGN KEY (`id_cuenta_destino`) REFERENCES `cuentas_bancarias` (`id_cuenta`);

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
