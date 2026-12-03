-- phpMyAdmin SQL Dump
-- version 5.2.3deb1
-- https://www.phpmyadmin.net/
--
-- Host: 172.17.138.144:3306
-- Generation Time: Dec 03, 2026 at 04:14 PM
-- Server version: 11.8.6-MariaDB-5ubuntu0.1 from Ubuntu
-- PHP Version: 8.5.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `lemp_g05`
--
CREATE DATABASE IF NOT EXISTS `lemp_g05` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `lemp_g05`;

-- --------------------------------------------------------

--
-- Table structure for table `bebidas`
--

CREATE TABLE `bebidas` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `origen` varchar(100) NOT NULL,
  `descripcion` text NOT NULL,
  `categoria_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bebidas`
--

INSERT INTO `bebidas` (`id`, `nombre`, `origen`, `descripcion`, `categoria_id`) VALUES
(1, 'Zhumir Tradicional', 'Paute, Azuay', 'Aguardiente puro de caña de azúcar destilado en los valles azuayos.', 1),
(2, 'Pájaro Azul', 'Guaranda, Bolívar', 'Aguardiente artesanal destilado con hojas de naranja, mandarina, panela y especias.', 1),
(3, 'Currincho Manabita', 'Junín, Manabí', 'Destilado tradicional de caña producido artesanalmente en trapiches de la costa.', 1),
(4, 'Cerveza Latitud Cero', 'Quito, Pichincha', 'Cerveza artesanal ecuatoriana de estilo Sierra Blanca con notas cítricas y refrescantes.', 2),
(5, 'Sabai Beer', 'Cumbayá, Pichincha', 'Cerveza artesanal de cuerpo medio elaborada con maltas seleccionadas y lúpulos aromáticos.', 2),
(6, 'Canelazo Quiteño', 'Quito, Pichincha', 'Infusión caliente de agua de canela, naranjilla, panela y aguardiente de caña.', 3),
(7, 'Rompope Cuencano', 'Cuenca, Azuay', 'Bebida cremosa tradicional preparada con leche, yemas de huevo, vainilla, canela y licor.', 3),
(8, 'Chicha de Jora', 'Otavalo, Imbabura', 'Bebida ancestral fermentada a base de maíz malteado (jora) y panela.', 4),
(9, 'Chicha de Chonta', 'Puyo, Pastaza', 'Fermentado amazónico tradicional elaborado a partir del fruto cocido de la palma de chonta.', 4),
(10, 'Vino de Mortiño', 'Sigchos, Cotopaxi', 'Vino artesanal fermentado con mortiños silvestres recolectados en los páramos andinos.', 4),
(11, 'Mistela de Frutas', 'Ambato, Tungurahua', 'Licor dulce obtenido de la maceración de frutas andinas en aguardiente de caña.', 5),
(12, 'Licor de Cacao Fino', 'Vinces, Los Ríos', 'Macerado aromático elaborado con granos tostados de cacao fino de aroma ecuatoriano.', 5),
(13, 'Licor de Café Ecuatoriano', 'Loja, Ecuador', 'Licor elaborado a base de café ecuatoriano.', 5);

-- --------------------------------------------------------

--
-- Table structure for table `categorias`
--

CREATE TABLE `categorias` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categorias`
--

INSERT INTO `categorias` (`id`, `nombre`) VALUES
(1, 'Destilados de Caña'),
(2, 'Cervezas Artesanales'),
(3, 'Bebidas Calientes y Tradicionales'),
(4, 'Fermentados Ancestrales'),
(5, 'Licores y Macerados');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bebidas`
--
ALTER TABLE `bebidas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_bebida_categoria` (`categoria_id`);

--
-- Indexes for table `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bebidas`
--
ALTER TABLE `bebidas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bebidas`
--
ALTER TABLE `bebidas`
  ADD CONSTRAINT `fk_bebida_categoria` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
