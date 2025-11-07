CREATE DATABASE IF NOT EXISTS tienda_dml CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE tienda_dml;

DROP TABLE IF EXISTS pedido_detalle;
DROP TABLE IF EXISTS pedidos;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS categorias;
DROP TABLE IF EXISTS clientes;

CREATE TABLE categorias (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE productos (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(150) NOT NULL,
  precio DECIMAL(10,2) NOT NULL,
  categoria_id INT,
  sku VARCHAR(30) UNIQUE,
  CONSTRAINT fk_prod_categoria FOREIGN KEY (categoria_id) REFERENCES categorias(id)
) ENGINE=InnoDB;

-- Tabla de práctica sin restricciones únicas ni foráneas para operaciones
CREATE TABLE IF NOT EXISTS productos_prueba (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(150) NOT NULL,
  precio DECIMAL(10,2) NOT NULL,
  categoria_id INT,
  sku VARCHAR(30)
) ENGINE=InnoDB;

CREATE TABLE clientes (
  id INT PRIMARY KEY AUTO_INCREMENT,
  email VARCHAR(150) NOT NULL UNIQUE,
  nombre VARCHAR(120) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE pedidos (
  id INT PRIMARY KEY AUTO_INCREMENT,
  cliente_id INT NOT NULL,
  creado_en DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_ped_cliente FOREIGN KEY (cliente_id) REFERENCES clientes(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE pedido_detalle (
  pedido_id INT NOT NULL,
  linea INT NOT NULL,
  producto_id INT NOT NULL,
  cantidad INT NOT NULL,
  precio_unitario DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (pedido_id, linea),
  CONSTRAINT fk_det_pedido   FOREIGN KEY (pedido_id)  REFERENCES pedidos(id)   ON DELETE CASCADE,
  CONSTRAINT fk_det_producto FOREIGN KEY (producto_id) REFERENCES productos(id) ON DELETE RESTRICT
) ENGINE=InnoDB;

INSERT INTO categorias (nombre) VALUES ('Electrónica'), ('Hogar'), ('Jardín');

INSERT INTO productos (nombre, precio, categoria_id, sku) VALUES
  ('Auriculares', 29.90, 1, 'SKU-AUR-001'),
  ('Televisor', 499.00, 1, 'SKU-TEL-001'),
  ('Silla', 85.50, 2, 'SKU-SIL-001'),
  ('Mesa', 129.00, 2, 'SKU-MES-001'),
  ('Manguera', 24.99, 3, 'SKU-MAN-001');

-- Datos iniciales en la tabla de práctica
INSERT INTO productos_prueba (nombre, precio, categoria_id, sku) VALUES
  ('Producto A', 10.00, 1, 'A-001'),
  ('Producto B', 20.00, 2, 'B-001');

INSERT INTO clientes (email, nombre) VALUES
  ('ana@example.com', 'Ana'),
  ('luis@example.com', 'Luis');

INSERT INTO pedidos (cliente_id) VALUES (1), (2);

INSERT INTO pedido_detalle (pedido_id, linea, producto_id, cantidad, precio_unitario) VALUES
  (1, 1, 1, 1, 29.90),
  (1, 2, 3, 2, 85.50),
  (2, 1, 2, 1, 499.00);
  
-- Nivel 1 — INSERT y SELECT básicos
INSERT INTO productos (nombre, precio, categoria_id, sku) VALUES
('teclado', 19.99, 1, 'SKU-TEC-001');

SELECT LAST_INSERT_ID() AS nuevo_id; -- nuevo_id me dio el 6

INSERT INTO productos (nombre, precio, categoria_id, sku) VALUES 
('mouse', 5.99, 1, 'SKU-MOU-001'),
('cargador', 4.50, 1, 'SKU-CARG-001');

SELECT * FROM productos; 

SELECT id, nombre, precio FROM productos;

-- Nivel 2 — UPDATE sin WHERE (tabla de práctica)


UPDATE productos_prueba
SET precio = precio + 5.00;

SELECT * FROM productos_prueba; -- se verifico que se haya actualizado el precio

UPDATE productos_prueba
SET sku = CONCAT('TEMP-', id); -- se usa el CONCAT para unir el texto con valor del campo del id

UPDATE productos_prueba
SET nombre = upper(nombre); -- se usa el UPPER para convertir el contenido de la columna nombre en mayusculas 

-- Nivel 3 — DELETE sin WHERE y más INSERT/SELECT

DELETE FROM productos_prueba;

SELECT * FROM productos_prueba; -- se confirmo que se elimino todo

INSERT INTO productos_prueba (nombre, precio, categoria_id, sku) values
('PRODUCTO C', 10.00, 1, 'C-001'),
('PRODUCTO D', 15.00, 2, 'D-001');

SELECT * FROM productos_prueba; -- efectivamente se agregaron los productos 

TRUNCATE TABLE productos_prueba;

SELECT * FROM  productos_prueba; -- se eliminaron los productos 

INSERT INTO productos_prueba (nombre, precio, categoria_id, sku) values
('PRODUCTO E', 40.00, 1, 'E-001'),
('PRODUCTO F', 25.00, 2, 'F-001');

SELECT * FROM productos_prueba; -- se agregaron nuevamente 

-- Nivel 4 — Extras opcionales (sin WHERE)

INSERT INTO productos_prueba (nombre, precio, categoria_id, sku) values
('PRODUCTO E', 40.50, 1, 'SKU-001'),
('PRODUCTO F', 25.70, 2, 'SKU-001'),
('PRODUCTO G', 30.90, 3, 'SKU-001');
-- se establecio el mismo sku y dejo insertar los datos normal, pero dice que 3 duplicados 

UPDATE productos_prueba
SET precio = round(precio, 0);

SELECT * FROM productos_prueba; 











