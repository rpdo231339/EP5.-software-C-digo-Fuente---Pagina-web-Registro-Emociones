DROP DATABASE IF EXISTS emociones_db;
CREATE DATABASE emociones_db;
USE emociones_db;

CREATE TABLE `rol` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(40) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tipoemocion` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codigo` varchar(10) NOT NULL,
  `nombre` varchar(60) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `clasificacion` enum('Positiva','Negativa','Neutra') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `usuario` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `rol_id` int(11) NOT NULL,
  `estado` enum('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
  `creado_en` datetime DEFAULT current_timestamp(),
  `actualizado_en` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `ultimo_acceso` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `fk_usuario_rol` (`rol_id`),
  CONSTRAINT `fk_usuario_rol` FOREIGN KEY (`rol_id`)
    REFERENCES `rol` (`id`)
    ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `registroemocion` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) NOT NULL,
  `tipoemocion_id` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `hora` time DEFAULT NULL,
  `intensidad` tinyint(4) NOT NULL CHECK (`intensidad` BETWEEN 1 AND 5),
  `duracion` varchar(50) DEFAULT NULL,
  `situacion` varchar(500) DEFAULT NULL,
  `notas` text DEFAULT NULL,
  `lugar` varchar(100) DEFAULT NULL,
  `creado_en` datetime DEFAULT CURRENT_TIMESTAMP,
  `actualizado_en` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `estado` enum('ACTIVO','EDITADO','ELIMINADO') DEFAULT 'ACTIVO',
  PRIMARY KEY (`id`),
  KEY `fk_reg_user` (`usuario_id`),
  KEY `fk_reg_tipo` (`tipoemocion_id`),
  CONSTRAINT `fk_reg_user` FOREIGN KEY (`usuario_id`)
    REFERENCES `usuario` (`id`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_reg_tipo` FOREIGN KEY (`tipoemocion_id`)
    REFERENCES `tipoemocion` (`id`)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `rol` (`id`, `nombre`) VALUES
(1, 'ADMINISTRADOR'),
(2, 'PSICOLOGO'),
(3, 'USUARIO');

INSERT INTO `usuario` (`id`, `nombre`, `email`, `password_hash`, `rol_id`, `estado`, `creado_en`, `actualizado_en`, `ultimo_acceso`) VALUES
(1, 'Daniel Reyes', 'daniel@example.com', '123', 1, 'ACTIVO', '2025-10-18 04:52:22', '2025-10-18 04:52:22', NULL),
(2, 'Ana Perez',   'ana@example.com',   '123', 2, 'ACTIVO', '2025-10-18 21:23:17', '2025-10-18 21:23:17', NULL),
(3, 'rocio',       'chio@gmail.com',    '123', 3, 'ACTIVO', '2025-11-19 11:17:18', '2025-11-19 11:17:18', NULL),
(4, 'ana',         'ana1@example.com',  '123', 3, 'ACTIVO', '2025-11-20 21:22:36', '2025-11-20 21:22:51', NULL);

INSERT INTO `tipoemocion` (`id`, `codigo`, `nombre`, `descripcion`, `clasificacion`) VALUES
(1, 'ALE', 'Alegria', 'Sensacion de felicidad', 'Positiva'),
(2, 'TRS', 'Tristeza', 'Sensacion de decaimiento', 'Negativa'),
(3, 'CLM', 'Calma', 'Sensacion de tranquilidad', 'Neutra');

INSERT INTO `registroemocion`
(`usuario_id`, `tipoemocion_id`, `fecha`, `hora`, `intensidad`,
 `duracion`, `situacion`, `notas`, `lugar`, `creado_en`, `actualizado_en`, `estado`) VALUES
(3, 1, '2025-11-19', '10:00:00', 5, 'Horas', 'Reunion con amigos', 'Me senti muy contento', 'Escuela', NOW(), NOW(), 'ACTIVO'),
(3, 2, '2025-11-19', '16:00:00', 3, 'Minutos', 'Problemas leves', 'Un poco de estres', 'Casa', NOW(), NOW(), 'ACTIVO'),
(3, 3, '2025-11-20', '08:30:00', 4, 'Minutos', 'Meditacion corta', 'Me senti calmado', 'Casa', NOW(), NOW(), 'ACTIVO'),
(4, 1, '2025-11-20', '09:15:00', 4, 'Horas', 'Actividad en clase', 'Buen desempeño', 'Escuela', NOW(), NOW(), 'ACTIVO'),
(4, 3, '2025-11-21', '14:20:00', 2, 'Minutos', 'Descanso', 'Momento tranquilo', 'Parque', NOW(), NOW(), 'ACTIVO');

ALTER TABLE tipoemocion
ADD COLUMN estado ENUM('ACTIVO', 'INACTIVO', 'ELIMINADO') NOT NULL DEFAULT 'ACTIVO';


COMMIT;
