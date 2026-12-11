-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: sql110.infinityfree.com
-- Tiempo de generación: 09-12-2026 a las 12:18:29
-- Versión del servidor: 11.8.10-MariaDB
-- Versión de PHP: 8.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `if0_42742175_orbital_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `compras`
--

CREATE TABLE `compras` (
  `id` int(11) NOT NULL,
  `folio` varchar(20) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `fecha` datetime NOT NULL DEFAULT current_timestamp(),
  `total` decimal(10,2) NOT NULL,
  `estado` enum('Completada','Procesando') NOT NULL DEFAULT 'Completada'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `compras`
--

INSERT INTO `compras` (`id`, `folio`, `usuario_id`, `fecha`, `total`, `estado`) VALUES
(1, 'NV-1048', 1, '2026-12-08 09:02:17', 480.00, 'Completada'),
(2, 'NV-1047', 2, '2026-12-07 09:02:17', 4700.00, 'Completada'),
(3, 'NV-1046', 3, '2026-12-06 09:02:17', 80.00, 'Procesando'),
(4, 'NV-1045', 4, '2026-12-05 09:02:17', 5850.00, 'Completada');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `compra_detalle`
--

CREATE TABLE `compra_detalle` (
  `id` int(11) NOT NULL,
  `compra_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `compra_detalle`
--

INSERT INTO `compra_detalle` (`id`, `compra_id`, `producto_id`, `cantidad`, `precio_unitario`, `subtotal`) VALUES
(1, 1, 1, 1, 400.00, 400.00),
(2, 1, 5, 1, 80.00, 80.00),
(3, 2, 2, 1, 4700.00, 4700.00),
(4, 3, 5, 1, 80.00, 80.00),
(5, 4, 4, 1, 4300.00, 4300.00),
(6, 4, 3, 1, 1550.00, 1550.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `sku` varchar(20) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `precio` decimal(10,2) NOT NULL CHECK (`precio` >= 0),
  `descripcion` text DEFAULT NULL,
  `categoria` varchar(80) NOT NULL,
  `imagen` varchar(255) DEFAULT 'https://placehold.co/300x220/ffffff/154734?text=Orbiter',
  `stock` int(11) NOT NULL DEFAULT 0 CHECK (`stock` >= 0),
  `descuento` decimal(5,2) NOT NULL DEFAULT 0.00,
  `estado` enum('disponible','no_disponible') NOT NULL DEFAULT 'disponible'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `sku`, `nombre`, `precio`, `descripcion`, `categoria`, `imagen`, `stock`, `descuento`, `estado`) VALUES
(1, 'SKU-0001', 'Audiculares TWS STF', 400.00, 'Audífonos inalámbricos Bluetooth con estuche de carga portátil.', 'Audio', 'https://placehold.co/300x220/ffffff/154734?text=Audiculares+TWS', 24, 0.00, 'disponible'),
(2, 'SKU-0002', 'Tenis Miu Miu Tyre Sports', 4700.00, 'Tenis deportivos urbanos con suela dentada de alta tracción.', 'Calzado', 'https://placehold.co/300x220/ffffff/154734?text=Tenis+Miu+Miu', 8, 0.00, 'disponible'),
(3, 'SKU-0003', 'Audífonos in-ear gamer KZ', 1500.00, 'Monitores in-ear de alta fidelidad con cable desmontable.', 'Audio', 'https://placehold.co/300x220/ffffff/154734?text=Audifonos+KZ', 0, 0.00, 'no_disponible'),
(4, 'SKU-0004', 'Tacones mary jane de charol', 4300.00, 'Calzado de charol acabado brillante con doble hebilla.', 'Calzado', 'https://placehold.co/300x220/ffffff/154734?text=Tacones+Charol', 29, 0.00, 'disponible'),
(5, 'SKU-0005', 'Audífonos con Cable CE-AU47', 80.00, 'Audífonos alámbricos ligeros con conector jack 3.5 mm.', 'Audio', 'https://placehold.co/300x220/ffffff/154734?text=Audifonos+CE-AU47', 31, 0.00, 'disponible');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombres` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('cliente','admin') NOT NULL DEFAULT 'cliente',
  `direccion` varchar(255) DEFAULT '',
  `telefono` varchar(25) DEFAULT '',
  `fecha_registro` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombres`, `apellidos`, `email`, `password`, `rol`, `direccion`, `telefono`, `fecha_registro`) VALUES
(1, 'Marta', 'Habla', 'martahabla123@orbiter.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin', 'La Paz, BCS', '6121112233', '2026-12-09 09:01:47'),
(2, 'Mateo', 'López', 'mateo@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'cliente', 'Todos Santos, BCS', '6122223344', '2026-12-09 09:01:47'),
(3, 'Sofía', 'Martín', 'sofia@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'cliente', 'San José del Cabo, BCS', '6123334455', '2026-12-09 09:01:47'),
(4, 'Lucas', 'Pérez', 'lucas@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'cliente', 'Cabo San Lucas, BCS', '6124445566', '2026-12-09 09:01:47');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `compras`
--
ALTER TABLE `compras`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `folio` (`folio`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `compra_detalle`
--
ALTER TABLE `compra_detalle`
  ADD PRIMARY KEY (`id`),
  ADD KEY `compra_id` (`compra_id`),
  ADD KEY `producto_id` (`producto_id`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sku` (`sku`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `compras`
--
ALTER TABLE `compras`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `compra_detalle`
--
ALTER TABLE `compra_detalle`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `compras`
--
ALTER TABLE `compras`
  ADD CONSTRAINT `compras_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `compra_detalle`
--
ALTER TABLE `compra_detalle`
  ADD CONSTRAINT `compra_detalle_ibfk_1` FOREIGN KEY (`compra_id`) REFERENCES `compras` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `compra_detalle_ibfk_2` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
