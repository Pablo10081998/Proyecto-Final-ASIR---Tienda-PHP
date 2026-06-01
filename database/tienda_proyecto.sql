-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 16-05-2026 a las 18:51:59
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
-- Base de datos: `tienda_proyecto`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id_categoria` int(11) NOT NULL,
  `nombre_categoria` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id_categoria`, `nombre_categoria`) VALUES
(1, 'Mascotas'),
(2, 'Electrónica e Informática'),
(3, 'Hogar'),
(4, 'Deportes');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `comentarios`
--

CREATE TABLE `comentarios` (
  `id_comentario` int(11) NOT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `comentario` text NOT NULL,
  `valoracion` int(11) DEFAULT NULL CHECK (`valoracion` between 1 and 5),
  `fecha_comentario` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mensajes_contacto`
--

CREATE TABLE `mensajes_contacto` (
  `id_mensaje` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `mensaje` text NOT NULL,
  `respuesta_gestor` text DEFAULT NULL,
  `fecha_envio` timestamp NOT NULL DEFAULT current_timestamp(),
  `leido_por_usuario` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `mensajes_contacto`
--

INSERT INTO `mensajes_contacto` (`id_mensaje`, `id_usuario`, `mensaje`, `respuesta_gestor`, `fecha_envio`, `leido_por_usuario`) VALUES
(1, 3, 'Este es un mensaje de prueba para comprobar si este servicio funciona correctamente.', 'Funciona perfectamente.\r\n\r\nAhora puedo editar este mensaje desde el nuevo usuario gestor.', '2026-04-25 16:06:13', 0),
(2, 4, 'Soy un nuevo usuario.', 'Bienvenido a la tienda.', '2026-04-27 16:18:57', 0),
(3, 3, 'He hecho dos pedidos. El correcto es el de las zapatillas negras.', 'De acuerdo. Ya esta averiguado.\r\n\r\n', '2026-04-29 07:07:13', 0),
(5, 3, 'He hecho un pedido, pero no he recibido ninguna confirmación. Me podéis avisar en cuanto este?', 'El pedido ya ha sido aceptado. Le llegara en breve.', '2026-05-14 20:24:10', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

CREATE TABLE `pedidos` (
  `id_pedido` int(11) NOT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `fecha_pedido` timestamp NOT NULL DEFAULT current_timestamp(),
  `estado` enum('pendiente','aceptado','enviado','retrasado','devuelto','rechazado') DEFAULT 'pendiente',
  `total` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pedidos`
--

INSERT INTO `pedidos` (`id_pedido`, `id_usuario`, `fecha_pedido`, `estado`, `total`) VALUES
(1, 3, '2026-04-14 22:43:38', 'aceptado', 449.99),
(2, 3, '2026-04-14 22:45:16', 'aceptado', 449.99),
(3, 3, '2026-04-21 21:58:03', 'aceptado', 17.98),
(4, 3, '2026-04-21 22:09:35', 'aceptado', 17.98),
(5, 3, '2026-04-21 22:10:52', 'aceptado', 17.98),
(6, 3, '2026-04-21 22:16:10', 'aceptado', 9.98),
(7, 3, '2026-04-21 22:42:06', 'aceptado', 19.99),
(8, 3, '2026-04-25 08:00:59', 'aceptado', 29.99),
(9, 3, '2026-04-29 07:06:06', 'aceptado', 29.99),
(10, 3, '2026-04-29 07:06:51', 'aceptado', 29.99),
(11, 3, '2026-04-29 07:35:44', 'aceptado', 249.99),
(12, 3, '2026-04-29 07:36:25', 'aceptado', 1249.95),
(13, 4, '2026-04-29 08:45:39', 'aceptado', 249.99),
(14, 4, '2026-04-29 08:46:16', 'aceptado', 24.99),
(15, 3, '2026-05-06 10:17:33', 'aceptado', 29.99),
(16, 3, '2026-05-06 10:25:27', 'aceptado', 29.99),
(17, 3, '2026-05-06 11:51:25', 'aceptado', 29.99),
(18, 3, '2026-05-06 11:53:57', 'aceptado', 19.99),
(19, 7, '2026-05-06 12:06:53', 'aceptado', 317.99),
(20, 3, '2026-05-14 20:20:47', 'aceptado', 74.96),
(21, 3, '2026-05-16 16:24:48', 'rechazado', 19.99);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedido_detalle`
--

CREATE TABLE `pedido_detalle` (
  `id_detalle` int(11) NOT NULL,
  `id_pedido` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `color` varchar(50) DEFAULT NULL,
  `talla` varchar(20) DEFAULT NULL,
  `personalizacion` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pedido_detalle`
--

INSERT INTO `pedido_detalle` (`id_detalle`, `id_pedido`, `id_producto`, `cantidad`, `precio_unitario`, `color`, `talla`, `personalizacion`) VALUES
(1, 2, 6, 1, 449.99, NULL, NULL, NULL),
(2, 3, 1, 1, 8.99, NULL, NULL, NULL),
(3, 3, 1, 1, 8.99, NULL, NULL, NULL),
(4, 4, 1, 1, 8.99, NULL, NULL, NULL),
(5, 4, 1, 1, 8.99, NULL, NULL, NULL),
(6, 5, 1, 1, 8.99, NULL, NULL, NULL),
(7, 5, 1, 1, 8.99, NULL, NULL, NULL),
(8, 6, 1, 1, 8.99, NULL, NULL, NULL),
(9, 6, 2, 1, 0.99, NULL, NULL, NULL),
(10, 7, 11, 1, 19.99, NULL, NULL, NULL),
(11, 8, 13, 1, 29.99, NULL, NULL, NULL),
(12, 9, 13, 1, 29.99, NULL, NULL, NULL),
(13, 10, 13, 1, 29.99, NULL, NULL, NULL),
(14, 11, 5, 1, 249.99, NULL, NULL, NULL),
(15, 12, 5, 5, 249.99, NULL, NULL, NULL),
(16, 13, 5, 1, 249.99, NULL, NULL, NULL),
(17, 14, 10, 1, 24.99, NULL, NULL, NULL),
(18, 15, 13, 1, 29.99, 'Azul', '38', NULL),
(19, 16, 13, 1, 29.99, 'Naranja', '39', NULL),
(20, 17, 13, 1, 29.99, 'Negro', '44', NULL),
(21, 18, 11, 1, 19.99, 'Azul', NULL, 'AGUIRRE'),
(22, 19, 12, 2, 149.00, NULL, NULL, NULL),
(23, 19, 11, 1, 19.99, 'Negro', NULL, 'ESENCIA'),
(24, 20, 3, 1, 15.99, NULL, NULL, NULL),
(25, 20, 13, 1, 29.99, 'Naranja', '38', NULL),
(26, 20, 11, 1, 19.99, 'Azul', NULL, 'Usuario'),
(27, 20, 1, 1, 8.99, NULL, NULL, NULL),
(28, 21, 4, 1, 19.99, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock` int(11) DEFAULT 0,
  `imagen` varchar(255) DEFAULT NULL,
  `id_categoria` int(11) DEFAULT NULL,
  `precio_anterior` decimal(10,2) DEFAULT NULL,
  `en_oferta` tinyint(1) DEFAULT 0,
  `destacado` tinyint(1) DEFAULT 0,
  `es_personalizable` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_producto`, `nombre`, `descripcion`, `precio`, `stock`, `imagen`, `id_categoria`, `precio_anterior`, `en_oferta`, `destacado`, `es_personalizable`) VALUES
(1, 'Yerbero Nature POLLO y ARROZ', 'El combustible saludable para su día a día. Sabemos que no solo buscas comida, sino salud para tu perro. Esta receta de Yerbero Nature apuesta por lo clásico que siempre funciona: pollo de alta calidad como fuente de energía y arroz para una digestión suave y sin líos. Es un pienso equilibrado, sin ingredientes raros, pensado para que se termine el cuenco con ganas y se mantenga en su peso ideal. Ideal para perros con estómagos algo sensibles que necesitan un extra de cuidado en su piel y pelaje.', 8.99, 12, 'comida-perro.jpg', 1, 12.99, 0, 0, 0),
(2, 'Collar Luminoso Para Perros', 'Seguridad total en vuestros paseos nocturnos. Si eres de los que disfruta soltando al perro en el parque cuando ya ha caído el sol, este collar te va a dar la vida. Olvídate de ir entrecerrando los ojos para ver dónde se ha metido; con su luz LED de alta visibilidad, lo tendrás localizado a metros de distancia. Es resistente, cómodo para él y se recarga fácilmente. Un imprescindible para evitar sustos y que los coches o ciclistas también lo vean de lejos.', 0.99, 48, 'collarperro.jpg', 1, NULL, 0, 1, 0),
(3, 'Cama Ortopédica XXL Extra Grande', 'El descanso que los \"grandullones\" se merecen. A los perros grandes les suelen sufrir las articulaciones, y dormir en cualquier sitio no ayuda. Esta cama XXL no es solo un cojín gigante; es un colchón ortopédico diseñado para repartir el peso y aliviar la presión en caderas y codos. Es firme pero acogedora, con espacio de sobra para que se estire a sus anchas sin salirse por los bordes. Además, la funda es fácil de lavar, porque sabemos que un perro grande también ensucia a lo grande.', 15.99, 9, 'camaperro.jpg', 1, 24.99, 1, 0, 0),
(4, 'Audio-Technica ATH-PRO5 X BK', 'Sonido profesional para los que no se conforman. Tanto si pinchas en cabina como si simplemente te gusta escuchar música con una claridad brutal, los ATH-PRO5 X son una apuesta segura. Son ligeros pero construidos como un tanque, aguantando horas de uso sin que te pesen en la cabeza. Los bajos son potentes pero definidos, sin emborronar el resto de frecuencias. Vienen con un par de cables intercambiables, así que tienes auriculares para años.', 19.99, 19, 'auriculares.png', 2, 39.99, 1, 0, 0),
(5, 'Blackview MEGA 12 Tableta AI 5G', 'Potencia y velocidad en la palma de tu mano. La Blackview MEGA 12 no es la típica tablet para ver vídeos y ya está; es una herramienta de productividad bestial. Con conectividad 5G, la velocidad de descarga es una locura, y gracias a su procesador optimizado con IA, la multitarea va fluida como la seda. Perfecta para estudiar, diseñar o jugar a títulos exigentes en una pantalla que se ve increíble desde cualquier ángulo. Si buscas rendimiento de gama alta sin pagar el \"impuesto\" de las marcas de siempre, es esta.', 249.99, 19, 'tablet.jpg', 2, 499.99, 1, 1, 0),
(6, 'Portátil Lenovo IdeaPad Slim 3', 'Tu compañero de batalla diario. El IdeaPad Slim 3 es el equilibrio perfecto entre peso y potencia. Es lo suficientemente fino para llevarlo en la mochila todo el día sin que te destroce la espalda, pero por dentro tiene potencia de sobra para gestionar documentos, videollamadas y streaming sin despeinarse. La batería aguanta bien la jornada y el teclado tiene ese tacto de Lenovo que hace que escribir durante horas no sea una tortura. Un portátil honesto para gente que necesita que las cosas simplemente funcionen.', 449.99, 5, 'portatil.jpg', 2, 899.99, 1, 1, 0),
(7, 'Set de Velas Aromáticas', 'Crea tu propio oasis en casa. Hay días que piden llegar, encender una vela y desconectar del mundo. Este set incluye una selección de fragancias naturales diseñadas para relajar el ambiente sin resultar empalagosas. Duran muchísimo y el aroma se reparte por toda la estancia de forma suave. Además, los recipientes tienen un diseño tan cuidado que, cuando se acabe la cera, querrás guardarlos para poner clips o plantas pequeñas. El regalo perfecto (aunque probablemente te los acabes quedando tú).', 9.99, 15, 'vela.jpg', 3, 14.99, 1, 0, 0),
(8, 'Jarra-florero de cerámica blanca', 'Minimalismo con un toque artesanal. Esta pieza es la definición de versatilidad. Úsala para servir agua en una cena especial o como florero para ese ramo de flores frescas que alegra el salón. Su acabado en cerámica blanca mate combina con cualquier estilo decorativo, desde el más moderno al más rústico. Tiene ese aire de \"objeto único\" que parece comprado en un pequeño taller de alfarería. Elegante, sencilla y muy estética.', 4.99, 30, 'jarron.jpg', 3, NULL, 0, 0, 0),
(9, 'Manta de sofá de pelo rosa', 'El nivel definitivo de \"comfy\". Advertencia: una vez que te metas debajo de esta manta, no querrás levantarte del sofá. Es increíblemente suave, con una textura de pelo sintético que retiene el calor de maravilla sin agobiar. El color rosa le da un toque de personalidad y calidez a cualquier habitación. Es esa manta que siempre está en el brazo del sofá porque es la primera que todos quieren pillar cuando empieza la película.', 19.99, 10, 'manta.jpg', 3, 29.99, 1, 0, 0),
(10, 'Bolsa Under Armour Undeniable 5.0', 'Resistente a todo lo que le eches. El nombre \"Undeniable\" no es marketing; esta bolsa aguanta el trote diario del gimnasio, viajes de fin de semana y lo que haga falta. Tiene un compartimento específico para las zapatillas o la ropa sucia (así no se mezcla el olor con lo limpio) y bolsillos organizadores para que no pierdas las llaves en el fondo. El tejido repele el agua, así que si te pilla la lluvia yendo al entreno, tus cosas se quedan secas. Durabilidad pura.', 24.99, 14, 'bolsadeportiva.jpg', 4, NULL, 0, 0, 0),
(11, 'Botellas de Agua Personalizables', 'Tu hidratación, con tu estilo. Olvida las botellas de plástico de un solo uso. Estas botellas de acero inoxidable mantienen el agua fría durante horas (y el café caliente). Lo mejor es que puedes personalizarlas para que nadie te la \"robe\" en la oficina o el gimnasio. Son resistentes, no gotean nada en la mochila y tienen un acabado premium que aguanta los golpes del día a día. Sostenibles, prácticas y únicas.', 19.99, 26, 'botellas.jpg', 4, NULL, 0, 0, 1),
(12, 'Apple Watch Series 9', 'Más que un reloj, un asistente de salud en tu muñeca. El Series 9 da un paso más allá con un chip mucho más rápido y una pantalla que brilla incluso bajo el sol más fuerte del mediodía. Lo mejor es su capacidad para entender tu cuerpo: mide el oxígeno en sangre, te hace un electro y monitoriza tu sueño con una precisión asombrosa. Y con el nuevo gesto de \"doble toque\", puedes controlar el reloj sin ni siquiera tocar la pantalla cuando tienes las manos ocupadas. Es el compañero perfecto para tu iPhone.', 149.00, 3, 'applewatch.jpg', 2, NULL, 0, 1, 0),
(13, 'Nike Pegasus Premium', 'Siente que flotas en cada zancada. Si las Pegasus normales ya eran las favoritas de medio mundo, la versión Premium eleva la experiencia. La amortiguación es otro nivel; la reactividad que sientes al apoyar el pie te impulsa hacia adelante casi sin esfuerzo, protegiendo tus rodillas en cada impacto. El ajuste es como el de un calcetín: firme pero sin apretar. Da igual si sales a correr 5km o te estás preparando para una maratón, estas zapatillas te van a pedir siempre un kilómetro más.', 29.99, 3, 'nike.jpg', 4, 45.99, 1, 1, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos_atributos`
--

CREATE TABLE `productos_atributos` (
  `id_atributo` int(11) NOT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `talla` varchar(20) DEFAULT NULL,
  `stock_especifico` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos_atributos`
--

INSERT INTO `productos_atributos` (`id_atributo`, `id_producto`, `talla`, `stock_especifico`) VALUES
(1, 2, 'Rojo', 20),
(2, 2, 'Verde', 20),
(3, 2, 'Azul', 20),
(4, 11, 'Blanco', 50),
(5, 11, 'Negro', 50),
(6, 11, 'Azul', 50),
(7, 11, 'Gris', 50),
(8, 11, 'Amarillo', 50),
(9, 11, 'Rojo', 50),
(10, 11, 'Verde', 50),
(11, 11, 'Naranja', 50),
(12, 11, 'Rosa', 50),
(13, 11, 'Morado', 50),
(14, 11, 'Marron', 50),
(15, 13, '38', 10),
(16, 13, '39', 10),
(17, 13, '40', 10),
(18, 13, '41', 10),
(19, 13, '42', 10),
(20, 13, '43', 10),
(21, 13, '44', 10),
(22, 13, '45', 10),
(23, 5, 'Gris', 10),
(24, 5, 'Naranja', 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos_imagenes`
--

CREATE TABLE `productos_imagenes` (
  `id_imagen` int(11) NOT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `ruta_imagen` varchar(255) DEFAULT NULL,
  `color_asociado` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos_imagenes`
--

INSERT INTO `productos_imagenes` (`id_imagen`, `id_producto`, `ruta_imagen`, `color_asociado`) VALUES
(1, 4, 'auriculares/auriculares1.jpg', NULL),
(2, 4, 'auriculares/auriculares2.jpg', NULL),
(3, 4, 'auriculares/auriculares3.jpg', NULL),
(4, 4, 'auriculares/auriculares4.jpg', NULL),
(5, 10, 'bolsa/bolsa1azulmarino.jpg', 'Azul Marino'),
(6, 10, 'bolsa/bolsa2azulmarino.jpg', 'Azul Marino'),
(7, 10, 'bolsa/bolsa3azulmarino.jpg', 'Azul Marino'),
(8, 10, 'bolsa/bolsa4azulmarino.jpg', 'Azul Marino'),
(9, 10, 'bolsa/bolsa1grisnegro.jpg', 'Gris Negro'),
(10, 10, 'bolsa/bolsa2grisnegro.jpg', 'Gris Negro'),
(11, 10, 'bolsa/bolsa3grisnegro.jpg', 'Gris Negro'),
(12, 10, 'bolsa/bolsa4grisnegro.jpg', 'Gris Negro'),
(13, 10, 'bolsa/bolsa1negrocamuflaje.jpg', 'Negro Camuflaje'),
(14, 10, 'bolsa/bolsa2negrocamuflaje.jpg', 'Negro Camuflaje'),
(15, 10, 'bolsa/bolsa3negrocamuflaje.jpg', 'Negro Camuflaje'),
(16, 10, 'bolsa/bolsa4negrocamuflaje.jpg', 'Negro Camuflaje'),
(17, 11, 'botella/botella1.jpg', NULL),
(18, 11, 'botella/botella2.jpg', NULL),
(19, 11, 'botella/botella3.jpg', NULL),
(20, 11, 'botella/botella4.jpg', NULL),
(21, 2, 'collar/collar1.jpg', NULL),
(22, 2, 'collar/Collar2.jpg', NULL),
(23, 8, 'jarron/jarron1.jpg', NULL),
(24, 8, 'jarron/jarron2.jpg', NULL),
(25, 8, 'jarron/jarron3.jpg', NULL),
(26, 9, 'manta/manta1.jpg', NULL),
(27, 9, 'manta/manta2.jpg', NULL),
(28, 7, 'vela/vela1.jpg', NULL),
(29, 7, 'vela/vela2.jpg', NULL),
(30, 13, 'nike/deportes1azul.jpg', 'Verde'),
(31, 13, 'nike/deportes2azul.jpg', 'Verde'),
(32, 13, 'nike/deportes3azul.jpg', 'Verde'),
(33, 13, 'nike/deportes4azul.jpg', 'Verde'),
(34, 13, 'nike/deportes1blanco.jpg', 'Blanco'),
(35, 13, 'nike/deportes2blanco.jpg', 'Blanco'),
(36, 13, 'nike/deportes3blanco.jpg', 'Blanco'),
(37, 13, 'nike/deportes4blanco.jpg', 'Blanco'),
(38, 13, 'nike/deportes1naranja.jpg', 'Naranja'),
(39, 13, 'nike/deportes2naranja.jpg', 'Naranja'),
(40, 13, 'nike/deportes3naranja.jpg', 'Naranja'),
(41, 13, 'nike/deportes4naranja.jpg', 'Naranja'),
(42, 13, 'nike/deportes1negro.jpg', 'Negro'),
(43, 13, 'nike/deportes2negro.jpg', 'Negro'),
(44, 13, 'nike/deportes3negro.jpg', 'Negro'),
(45, 13, 'nike/deportes4negro.jpg', 'Negro'),
(46, 6, 'portatil/portatil1.jpg', NULL),
(47, 6, 'portatil/portatil2.jpg', NULL),
(48, 6, 'portatil/portatil3.jpg', NULL),
(49, 6, 'portatil/portatil4.jpg', NULL),
(50, 6, 'portatil/portatil5.jpg', NULL),
(51, 5, 'tablet/tablet1gris.jpg', 'Gris'),
(52, 5, 'tablet/tablet2gris.jpg', 'Gris'),
(53, 5, 'tablet/tablet3gris.jpg', 'Gris'),
(54, 5, 'tablet/tablet1naranja.jpg', 'Naranja'),
(55, 5, 'tablet/tablet2naranja.jpg', 'Naranja'),
(56, 12, 'reloj/reloj1azul.jpg', 'Azul'),
(57, 12, 'reloj/reloj2azul.jpg', 'Azul'),
(58, 12, 'reloj/reloj3azul.jpg', 'Azul'),
(59, 12, 'reloj/reloj1negro.jpg', 'Negro'),
(60, 12, 'reloj/reloj2negro.jpg', 'Negro'),
(61, 12, 'reloj/reloj3negro.jpg', 'Negro'),
(62, 12, 'reloj/reloj1rosa.jpg', 'Rosa'),
(63, 12, 'reloj/reloj2rosa.jpg', 'Rosa'),
(64, 12, 'reloj/reloj3rosa.jpg', 'Rosa');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('cliente','admin','gestor') DEFAULT 'cliente',
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nombre`, `email`, `password`, `rol`, `fecha_registro`) VALUES
(1, 'AdminTienda', 'admintienda@gmail.com', '751cb3f4aa17c36186f4856c8982bf27', 'admin', '2026-04-12 15:40:00'),
(2, 'GestorTienda', 'gestortienda@gmail.com', 'b08d420d89c2556b6ffba85cfd1545a8', 'gestor', '2026-04-12 15:40:00'),
(3, 'UsuarioTienda', 'usertienda@gmail.com', '6edf26f6e0badff12fca32b16db38bf2', 'cliente', '2026-04-12 15:40:00'),
(4, 'Pablo Angelina Granado', 'pabloag1998.pag@gmail.com', '99e1eb0eaa99329eb9d91e913811e077', 'gestor', '2026-04-27 16:17:05'),
(7, 'Sergio Díaz Romero', 'sergiodiaz200027@gmail.com', '935e24d4f9bb097b4ccbffec9c4b3c64', 'cliente', '2026-05-06 12:04:50');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `valoraciones`
--

CREATE TABLE `valoraciones` (
  `id_valoracion` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `nombre_usuario` varchar(100) NOT NULL,
  `comentario` text NOT NULL,
  `puntuacion` int(11) NOT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `valoraciones`
--

INSERT INTO `valoraciones` (`id_valoracion`, `id_producto`, `nombre_usuario`, `comentario`, `puntuacion`, `fecha`) VALUES
(1, 2, 'UsuarioTienda', 'Viene perfecto para sacar al perro por la noche y no perderlo de vista.', 5, '2026-04-14 22:49:52'),
(3, 13, 'UsuarioTienda', 'Son unas zapatillas muy comodas.', 5, '2026-05-14 20:21:25');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Indices de la tabla `comentarios`
--
ALTER TABLE `comentarios`
  ADD PRIMARY KEY (`id_comentario`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `mensajes_contacto`
--
ALTER TABLE `mensajes_contacto`
  ADD PRIMARY KEY (`id_mensaje`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id_pedido`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `pedido_detalle`
--
ALTER TABLE `pedido_detalle`
  ADD PRIMARY KEY (`id_detalle`),
  ADD KEY `id_pedido` (`id_pedido`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`),
  ADD KEY `id_categoria` (`id_categoria`);

--
-- Indices de la tabla `productos_atributos`
--
ALTER TABLE `productos_atributos`
  ADD PRIMARY KEY (`id_atributo`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `productos_imagenes`
--
ALTER TABLE `productos_imagenes`
  ADD PRIMARY KEY (`id_imagen`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indices de la tabla `valoraciones`
--
ALTER TABLE `valoraciones`
  ADD PRIMARY KEY (`id_valoracion`),
  ADD KEY `id_producto` (`id_producto`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `comentarios`
--
ALTER TABLE `comentarios`
  MODIFY `id_comentario` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `mensajes_contacto`
--
ALTER TABLE `mensajes_contacto`
  MODIFY `id_mensaje` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id_pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `pedido_detalle`
--
ALTER TABLE `pedido_detalle`
  MODIFY `id_detalle` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `productos_atributos`
--
ALTER TABLE `productos_atributos`
  MODIFY `id_atributo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT de la tabla `productos_imagenes`
--
ALTER TABLE `productos_imagenes`
  MODIFY `id_imagen` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `valoraciones`
--
ALTER TABLE `valoraciones`
  MODIFY `id_valoracion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `comentarios`
--
ALTER TABLE `comentarios`
  ADD CONSTRAINT `comentarios_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE,
  ADD CONSTRAINT `comentarios_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`) ON DELETE CASCADE;

--
-- Filtros para la tabla `mensajes_contacto`
--
ALTER TABLE `mensajes_contacto`
  ADD CONSTRAINT `mensajes_contacto_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE;

--
-- Filtros para la tabla `pedido_detalle`
--
ALTER TABLE `pedido_detalle`
  ADD CONSTRAINT `pedido_detalle_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`) ON DELETE CASCADE,
  ADD CONSTRAINT `pedido_detalle_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`) ON DELETE CASCADE;

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`) ON DELETE SET NULL;

--
-- Filtros para la tabla `productos_atributos`
--
ALTER TABLE `productos_atributos`
  ADD CONSTRAINT `productos_atributos_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`) ON DELETE CASCADE;

--
-- Filtros para la tabla `productos_imagenes`
--
ALTER TABLE `productos_imagenes`
  ADD CONSTRAINT `productos_imagenes_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`) ON DELETE CASCADE;

--
-- Filtros para la tabla `valoraciones`
--
ALTER TABLE `valoraciones`
  ADD CONSTRAINT `valoraciones_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
