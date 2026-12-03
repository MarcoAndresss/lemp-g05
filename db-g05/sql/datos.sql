-- Registros originales; categorias primero por la clave foranea.
SET NAMES utf8mb4;
USE `lemp_g05`;
START TRANSACTION;

INSERT INTO `categorias` (`id`, `nombre`) VALUES
(1, 'Destilados de Caña'),
(2, 'Cervezas Artesanales'),
(3, 'Bebidas Calientes y Tradicionales'),
(4, 'Fermentados Ancestrales'),
(5, 'Licores y Macerados');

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

COMMIT;
