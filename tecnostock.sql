DROP DATABASE IF EXISTS tecnostock;
CREATE DATABASE tecnostock CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE tecnostock;

CREATE TABLE usuario (
    idUsuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre    VARCHAR(100) NOT NULL,
    correo    VARCHAR(100) NOT NULL UNIQUE,
    clave     VARCHAR(255) NOT NULL,
    estado    TINYINT NOT NULL DEFAULT 1
) ENGINE=InnoDB;

CREATE TABLE categoria (
    idCategoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre      VARCHAR(100) NOT NULL UNIQUE,
    descripcion VARCHAR(255),
    estado      TINYINT NOT NULL DEFAULT 1
) ENGINE=InnoDB;

CREATE TABLE producto (
    idProducto  INT AUTO_INCREMENT PRIMARY KEY,
    codigo      VARCHAR(30)  NOT NULL UNIQUE,
    nombre      VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255),
    precio      DECIMAL(10,2) NOT NULL,
    stockActual INT NOT NULL DEFAULT 0,
    stockMinimo INT NOT NULL DEFAULT 0,
    estado      TINYINT NOT NULL DEFAULT 1,
    idCategoria INT NOT NULL,
    CONSTRAINT chkPrecio      CHECK (precio >= 0),
    CONSTRAINT chkStockActual CHECK (stockActual >= 0),
    CONSTRAINT chkStockMinimo CHECK (stockMinimo >= 0),
    CONSTRAINT fkProductoCategoria FOREIGN KEY (idCategoria)
        REFERENCES categoria(idCategoria)
) ENGINE=InnoDB;

CREATE TABLE movimiento (
    idMovimiento INT AUTO_INCREMENT PRIMARY KEY,
    fechaHora    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tipo         ENUM('entrada','salida') NOT NULL,
    cantidad     INT NOT NULL,
    observacion  VARCHAR(255),
    idProducto   INT NOT NULL,
    idUsuario    INT NOT NULL,
    CONSTRAINT chkCantidad CHECK (cantidad > 0),
    CONSTRAINT fkMovimientoProducto FOREIGN KEY (idProducto)
        REFERENCES producto(idProducto),
    CONSTRAINT fkMovimientoUsuario FOREIGN KEY (idUsuario)
        REFERENCES usuario(idUsuario)
) ENGINE=InnoDB;

INSERT INTO usuario (nombre, correo, clave) VALUES
('Encargado de Inventario', 'admin@tecnostock.cl',
 '$2y$10$NgBFmW/DfDFJlINiH4FrguU2K4QaewK8uQnZZslRO7HtNxaZIg38O');

INSERT INTO categoria (nombre, descripcion) VALUES
('Audio',      'Audífonos, parlantes y micrófonos'),
('Cables',     'Cables y cargadores'),
('Periféricos','Mouse, teclados y accesorios de escritorio');

INSERT INTO producto (codigo, nombre, descripcion, precio, stockActual, stockMinimo, idCategoria) VALUES
('AUD-001', 'Audífonos Bluetooth',   'Audífonos inalámbricos con estuche', 19990, 25, 5,  1),
('CAB-001', 'Cable USB-C 1m',        'Cable de carga rápida',               4990, 3,  10, 2),
('PER-001', 'Mouse inalámbrico',     'Mouse óptico 1600 DPI',               8990, 12, 4,  3);

INSERT INTO movimiento (tipo, cantidad, observacion, idProducto, idUsuario) VALUES
('entrada', 25, 'Stock inicial', 1, 1),
('entrada', 13, 'Stock inicial', 2, 1),
('salida',  10, 'Venta',         2, 1),
('entrada', 12, 'Stock inicial', 3, 1);
