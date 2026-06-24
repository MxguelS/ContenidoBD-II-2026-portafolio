CREATE DATABASE tienda_db; 
USE tienda_db;

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    ciudad VARCHAR(50)
);

CREATE TABLE productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    precio DECIMAL(10,2)
);

CREATE TABLE ventas (
    id_venta INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    fecha DATE,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

CREATE TABLE detalle_venta (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_venta INT,
    id_producto INT,
    cantidad INT,
    FOREIGN KEY (id_venta) REFERENCES ventas(id_venta),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

INSERT INTO clientes (nombre, ciudad) VALUES
('Juan', 'Panamá'),
('Ana', 'Colón'),
('Luis', 'David'),
('Maria', 'Panamá'),
('Carlos', 'Chitré'),
('Sofia', 'Santiago'),
('Pedro', 'Panamá'),
('Lucia', 'Colón');

INSERT INTO productos (nombre, precio) VALUES
('Laptop', 800),
('Mouse', 20),
('Teclado', 50),
('Monitor', 200),
('Impresora', 150);

INSERT INTO ventas (id_cliente, fecha) VALUES
(1, '2026-01-10'),
(2, '2026-01-11'),
(3, '2026-01-12'),
(4, '2026-01-13'),
(5, '2026-01-14'),
(6, '2026-01-15'),
(7, '2026-01-16'),
(8, '2026-01-17');

INSERT INTO detalle_venta (id_venta, id_producto, cantidad) VALUES
(1,1,1),
(1,2,2),
(2,3,1),
(2,2,1),
(3,4,1),
(4,5,1),
(5,1,1),
(6,2,3),
(7,3,2),
(8,4,1);

-- aqui inicamos con lenguage DML

-- usando join

SELECT c.nombre, p.nombre AS producto, dv.cantidad
FROM clientes c
JOIN ventas v ON c.id_cliente = v.id_cliente
JOIN detalle_venta dv ON v.id_venta = dv.id_venta
JOIN productos p ON dv.id_producto = p.id_producto;

-- usamos update
UPDATE productos
SET precio = 900
WHERE id_producto = 1;

-- usamos delete
DELETE FROM clientes
WHERE id_cliente = 8;

-- usamos alter
ALTER TABLE clientes
ADD telefono VARCHAR(15);

-- Reparamos el error de delete 1451

-- 1. Eliminar detalles
DELETE FROM detalle_venta
WHERE id_venta IN (
    SELECT id_venta FROM ventas WHERE id_cliente = 8
);

-- 2. Eliminar ventas
DELETE FROM ventas
WHERE id_cliente = 8;

-- 3. Ahora sí eliminar cliente
DELETE FROM clientes
WHERE id_cliente = 8;
