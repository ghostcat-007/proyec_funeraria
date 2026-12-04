-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 04-12-2026 a las 02:51:46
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
-- Base de datos: `sistema_funeraria`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `capillas`
--

CREATE TABLE `capillas` (
  `id_capilla` int(11) NOT NULL,
  `nombre_capilla` varchar(50) NOT NULL,
  `capacidad_personas` int(11) NOT NULL,
  `estado_disponibilidad` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id_cliente` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `direccion` text NOT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id_cliente`, `nombre`, `telefono`, `direccion`, `email`) VALUES
(7, 'jaie', '13e1', 'acdac', NULL),
(8, 'kjcs', 'lkc sl', 'alkc a', NULL),
(9, 'iaemoa', 'jv s', 'caleldada', NULL),
(10, 'mier', '848194841', 'call', NULL),
(11, 'calaco', '94618934193', 'calle', 'papsig3d@gmail.com'),
(12, 'calaco', '94618934193', 'calle', 'papsig3d@gmail.com'),
(13, 'calaco', '94618934193', 'calle', 'papsig3d@gmail.com'),
(14, 'luis ricardo santiago lopez', '7353321490', 'calle tenallo s/n barrio san antonio', 'papsig3d@gmail.com'),
(15, 'luis ricardo santiago lopez', '94618934193', 'calle', 'papsig3d@gmail.com'),
(16, 'luis ricardo santiago lopez', '94618934193', 'calle', 'papsig3d@gmail.com');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `difuntos`
--

CREATE TABLE `difuntos` (
  `id_difunto` int(11) NOT NULL,
  `nombre_completo` varchar(150) NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `fecha_fallecimiento` date NOT NULL,
  `causa_deceso` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `difuntos`
--

INSERT INTO `difuntos` (`id_difunto`, `nombre_completo`, `fecha_nacimiento`, `fecha_fallecimiento`, `causa_deceso`) VALUES
(1, 'charlie', '1956-05-12', '2026-12-02', 'por snu nu'),
(2, 'charlie', '1956-05-12', '2026-12-02', 'por snu nu'),
(3, 'charlie', '1956-05-12', '2026-12-02', 'por snu nu'),
(4, 'melesio lopez sanchez', '1956-05-12', '2026-12-02', 'causas naturales'),
(5, 'melesio lopez sanchez', '1963-04-12', '2026-12-03', 'causas naturales'),
(6, 'melesio lopez sanchez', '1932-07-19', '2026-12-03', 'causas naturales');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `facturas`
--

CREATE TABLE `facturas` (
  `id_factura` int(11) NOT NULL,
  `id_servicio` int(11) NOT NULL,
  `fecha_emision` date NOT NULL,
  `monto_total` decimal(10,2) NOT NULL,
  `metodo_pago` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `paquetes`
--

CREATE TABLE `paquetes` (
  `id_paquete` int(11) NOT NULL,
  `nombre_paquete` varchar(50) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `precio_base` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `paquetes`
--

INSERT INTO `paquetes` (`id_paquete`, `nombre_paquete`, `descripcion`, `precio_base`) VALUES
(1, 'BASICO', 'Paquete funerario básico con atención y traslado', 5000.00),
(2, 'PREMIUM', 'Paquete funerario integral con capilla y acompañamiento', 12000.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos_inventario`
--

CREATE TABLE `productos_inventario` (
  `id_producto` int(11) NOT NULL,
  `nombre_producto` varchar(100) NOT NULL,
  `tipo` varchar(50) NOT NULL,
  `stock` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos_inventario`
--

INSERT INTO `productos_inventario` (`id_producto`, `nombre_producto`, `tipo`, `stock`, `precio_unitario`) VALUES
(1, 'flores del venezolanas', 'Arreglo Floral', 2, 753.00),
(3, 'ataud mexicana', 'Ataúd', 1, 7927.00),
(4, 'ataud de oro', 'Ataúd', 4, 18393.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicios_funerarios`
--

CREATE TABLE `servicios_funerarios` (
  `id_servicio` int(11) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `id_difunto` int(11) NOT NULL,
  `id_paquete` int(11) NOT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `servicios_adicionales` varchar(255) DEFAULT NULL,
  `id_capilla` int(11) DEFAULT NULL,
  `fecha_servicio` date NOT NULL,
  `dias_luto` int(11) NOT NULL DEFAULT 1,
  `costo_total` decimal(10,2) NOT NULL,
  `estado_servicio` varchar(50) DEFAULT 'Activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `servicios_funerarios`
--

INSERT INTO `servicios_funerarios` (`id_servicio`, `id_cliente`, `id_difunto`, `id_paquete`, `id_producto`, `servicios_adicionales`, `id_capilla`, `fecha_servicio`, `dias_luto`, `costo_total`, `estado_servicio`) VALUES
(3, 11, 1, 1, 4, NULL, NULL, '2026-12-02', 1, 18393.00, 'Finalizado'),
(4, 12, 2, 1, 1, NULL, NULL, '2026-12-02', 1, 753.00, 'Finalizado'),
(5, 13, 3, 1, 1, NULL, NULL, '2026-12-02', 1, 753.00, 'Finalizado'),
(6, 14, 4, 1, 4, NULL, NULL, '2026-12-02', 1, 18393.00, 'Finalizado'),
(7, 15, 5, 1, 4, NULL, NULL, '2026-12-03', 1, 21405.00, 'Finalizado'),
(8, 16, 6, 1, 1, 'ataud de oro, ataud de oro (Ataúd) | ataud de oro (Ataúd) x1 | flores del venezolanas (Arreglo Floral) x1', NULL, '2026-12-03', 1, 56685.00, 'Finalizado');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicio_productos`
--

CREATE TABLE `servicio_productos` (
  `id_servicio` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `capillas`
--
ALTER TABLE `capillas`
  ADD PRIMARY KEY (`id_capilla`);

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id_cliente`);

--
-- Indices de la tabla `difuntos`
--
ALTER TABLE `difuntos`
  ADD PRIMARY KEY (`id_difunto`);

--
-- Indices de la tabla `facturas`
--
ALTER TABLE `facturas`
  ADD PRIMARY KEY (`id_factura`),
  ADD KEY `id_servicio` (`id_servicio`);

--
-- Indices de la tabla `paquetes`
--
ALTER TABLE `paquetes`
  ADD PRIMARY KEY (`id_paquete`);

--
-- Indices de la tabla `productos_inventario`
--
ALTER TABLE `productos_inventario`
  ADD PRIMARY KEY (`id_producto`);

--
-- Indices de la tabla `servicios_funerarios`
--
ALTER TABLE `servicios_funerarios`
  ADD PRIMARY KEY (`id_servicio`),
  ADD KEY `id_cliente` (`id_cliente`),
  ADD KEY `id_difunto` (`id_difunto`),
  ADD KEY `id_paquete` (`id_paquete`),
  ADD KEY `id_capilla` (`id_capilla`),
  ADD KEY `fk_srv_producto` (`id_producto`);

--
-- Indices de la tabla `servicio_productos`
--
ALTER TABLE `servicio_productos`
  ADD PRIMARY KEY (`id_servicio`,`id_producto`),
  ADD KEY `id_producto` (`id_producto`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `capillas`
--
ALTER TABLE `capillas`
  MODIFY `id_capilla` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `difuntos`
--
ALTER TABLE `difuntos`
  MODIFY `id_difunto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `facturas`
--
ALTER TABLE `facturas`
  MODIFY `id_factura` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `paquetes`
--
ALTER TABLE `paquetes`
  MODIFY `id_paquete` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `productos_inventario`
--
ALTER TABLE `productos_inventario`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `servicios_funerarios`
--
ALTER TABLE `servicios_funerarios`
  MODIFY `id_servicio` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `facturas`
--
ALTER TABLE `facturas`
  ADD CONSTRAINT `facturas_ibfk_1` FOREIGN KEY (`id_servicio`) REFERENCES `servicios_funerarios` (`id_servicio`);

--
-- Filtros para la tabla `servicios_funerarios`
--
ALTER TABLE `servicios_funerarios`
  ADD CONSTRAINT `fk_srv_producto` FOREIGN KEY (`id_producto`) REFERENCES `productos_inventario` (`id_producto`),
  ADD CONSTRAINT `servicios_funerarios_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`),
  ADD CONSTRAINT `servicios_funerarios_ibfk_2` FOREIGN KEY (`id_difunto`) REFERENCES `difuntos` (`id_difunto`),
  ADD CONSTRAINT `servicios_funerarios_ibfk_3` FOREIGN KEY (`id_paquete`) REFERENCES `paquetes` (`id_paquete`),
  ADD CONSTRAINT `servicios_funerarios_ibfk_4` FOREIGN KEY (`id_capilla`) REFERENCES `capillas` (`id_capilla`);

--
-- Filtros para la tabla `servicio_productos`
--
ALTER TABLE `servicio_productos`
  ADD CONSTRAINT `servicio_productos_ibfk_1` FOREIGN KEY (`id_servicio`) REFERENCES `servicios_funerarios` (`id_servicio`),
  ADD CONSTRAINT `servicio_productos_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos_inventario` (`id_producto`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
