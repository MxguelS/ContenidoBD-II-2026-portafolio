# Script BD — Comercio_electronico

## Fase 1 · Creación de la base de datos y tablas

```sql
CREATE DATABASE Comercio_electronico;
USE Comercio_electronico;

-- 1. TABLA CATEGORIAS (se crea primero porque productos depende de ella)
CREATE TABLE categorias(
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nombre_categoria VARCHAR(100)
);

-- 2. TABLA CLIENTES
CREATE TABLE clientes(
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    correo VARCHAR(100),
    telefono VARCHAR(20)
);

-- 3. TABLA PRODUCTOS
CREATE TABLE productos(
    id_producto INT PRIMARY KEY AUTO_INCREMENT,
    nombre_producto VARCHAR(100),
    precio DECIMAL(10,2),
    stock INT,
    id_categoria INT,
    FOREIGN KEY(id_categoria) REFERENCES categorias(id_categoria)
);

-- 4. TABLA PEDIDOS
CREATE TABLE pedidos(
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT,
    id_producto INT,
    cantidad INT,
    FOREIGN KEY(id_cliente) REFERENCES clientes(id_cliente),
    FOREIGN KEY(id_producto) REFERENCES productos(id_producto)
);

-- 5. TABLA PAGOS
CREATE TABLE pagos(
    id_pago INT PRIMARY KEY AUTO_INCREMENT,
    id_pedido INT,
    metodo_pago VARCHAR(50),
    total DECIMAL(10,2),
    FOREIGN KEY(id_pedido) REFERENCES pedidos(id_pedido)
);
```

## Inserción de datos de prueba

```sql
-- CATEGORIAS
INSERT INTO categorias (nombre_categoria)
VALUES
('Tecnología'),
('Ropa'),
('Hogar'),
('Gaming'),
('Deportes');

-- CLIENTES (30 registros)
INSERT INTO clientes (nombre, telefono)
VALUES
('Juan Pérez', '6001-2233'),
('María Gómez', '6123-4455'),
('Carlos Rodríguez', '6789-1122'),
('Ana López', '6555-7788'),
('Luis Martínez', '6900-3344'),
('Sofía Herrera', '6120-3344'),
('Pedro Sánchez', '6550-9988'),
('Valeria Rojas', '6780-1122'),
('Miguel Torres', '6002-8899'),
('Fernanda Díaz', '6221-4455'),
('Diego Morales', '6333-2211'),
('Camila Vega', '6555-1234'),
('José Ramírez', '6111-7788'),
('Andrea Castillo', '6222-3344'),
('Daniela Pineda', '6009-8877'),
('Javier Castillo', '6777-4455'),
('Paula Mendoza', '6888-1122'),
('Ricardo Flores', '6999-2233'),
('Gabriela Castro', '6100-4455'),
('Manuel Ortega', '6200-5566'),
('Natalia Jiménez', '6300-7788'),
('Fernando Reyes', '6400-8899'),
('Lucía Navarro', '6500-9900'),
('Sergio Herrera', '6600-1122'),
('Elena Vargas', '6700-2233'),
('Adrián López', '6800-3344'),
('Marcos Silva', '6900-4455'),
('Carolina Suárez', '6101-5566'),
('Héctor Medina', '6202-6677'),
('Isabel Romero', '6303-7788');

-- PRODUCTOS (20 registros)
INSERT INTO productos (nombre_producto, precio, stock, id_categoria)
VALUES
('Laptop HP Pavilion', 750.00, 10, 1),
('iPhone 14', 950.00, 15, 1),
('Samsung Galaxy S22', 850.00, 12, 1),
('Audífonos JBL', 45.00, 40, 1),
('Camiseta Nike', 25.00, 60, 2),
('Pantalón Jeans', 35.00, 50, 2),
('Chaqueta Adidas', 80.00, 20, 2),
('Zapatillas Puma', 70.00, 25, 2),
('Olla eléctrica', 60.00, 18, 3),
('Sartén antiadherente', 30.00, 30, 3),
('Juego de cuchillos', 25.00, 35, 3),
('Microondas LG', 120.00, 10, 3),
('PlayStation 5', 500.00, 8, 4),
('Xbox Series X', 480.00, 6, 4),
('Nintendo Switch', 320.00, 12, 4),
('Control PS5', 70.00, 25, 4),
('Balón de fútbol', 20.00, 40, 5),
('Raqueta de tenis', 55.00, 15, 5),
('Guantes de boxeo', 35.00, 20, 5),
('Bicicleta MTB', 250.00, 5, 5);

-- PEDIDOS (vincula productos del id 1 al 20)
INSERT INTO pedidos (id_cliente, id_producto, cantidad)
VALUES
(1, 1, 1), (2, 2, 2), (3, 3, 1), (4, 4, 3), (5, 5, 1),
(6, 6, 2), (7, 7, 1), (8, 8, 2), (9, 9, 1), (10, 10, 1),
(11, 11, 1), (12, 12, 2), (13, 13, 1), (14, 14, 1), (15, 15, 3),
(16, 16, 1), (17, 17, 2), (18, 18, 1), (19, 19, 1), (20, 20, 2);

-- PAGOS
INSERT INTO pagos (id_pedido, metodo_pago, total)
VALUES
(1, 'Tarjeta', 750.00),
(2, 'Efectivo', 1900.00),
(3, 'Tarjeta', 850.00),
(4, 'Transferencia', 135.00),
(5, 'PayPal', 25.00),
(6, 'Tarjeta', 70.00),
(7, 'Efectivo', 80.00),
(8, 'Tarjeta', 140.00),
(9, 'Transferencia', 60.00),
(10, 'PayPal', 30.00),
(11, 'Tarjeta', 25.00),
(12, 'Efectivo', 240.00),
(13, 'Tarjeta', 500.00),
(14, 'Transferencia', 480.00),
(15, 'PayPal', 960.00),
(16, 'Tarjeta', 70.00),
(17, 'Efectivo', 40.00),
(18, 'Tarjeta', 55.00),
(19, 'Transferencia', 35.00),
(20, 'PayPal', 500.00);
```

## Fase 2 · Vistas

```sql
-- VISTA 1: Detalles de ventas completas
CREATE VIEW vista_ventas_completas AS
SELECT
    c.nombre AS cliente,
    p.nombre_producto AS producto,
    pe.cantidad
FROM pedidos pe
INNER JOIN clientes c ON pe.id_cliente = c.id_cliente
INNER JOIN productos p ON pe.id_producto = p.id_producto;

-- VISTA 2: Reporte de pagos con detalles financieros
CREATE VIEW vista_detalle_pagos AS
SELECT
    c.nombre AS cliente,
    p.nombre_producto AS producto,
    pe.cantidad,
    pa.metodo_pago,
    pa.total
FROM pagos pa
INNER JOIN pedidos pe ON pa.id_pedido = pe.id_pedido
INNER JOIN clientes c ON pe.id_cliente = c.id_cliente
INNER JOIN productos p ON pe.id_producto = p.id_producto;

-- Verificar la creación de vistas
SHOW FULL TABLES WHERE TABLE_TYPE = 'VIEW';
```

## Consultas complementarias (reportes de control)

```sql
-- A: Total de productos vendidos (de mayor a menor)
SELECT
    p.nombre_producto,
    SUM(pe.cantidad) AS total_vendido
FROM pedidos pe
INNER JOIN productos p ON pe.id_producto = p.id_producto
GROUP BY p.nombre_producto
ORDER BY total_vendido DESC;

-- B: Dinero total generado en la plataforma
SELECT SUM(total) AS dinero_total
FROM pagos;

-- C: Cantidad de compras por cada cliente
SELECT
    c.nombre,
    COUNT(pe.id_pedido) AS total_compras
FROM clientes c
INNER JOIN pedidos pe ON c.id_cliente = pe.id_cliente
GROUP BY c.nombre
ORDER BY total_compras DESC;
```

## Fase 2 · Auditoría y procedimientos almacenados

```sql
-- 1. Tabla de auditoría
CREATE TABLE auditoria_eventos (
    id_evento INT AUTO_INCREMENT PRIMARY KEY,
    usuario VARCHAR(100),
    accion VARCHAR(100),
    tabla_afectada VARCHAR(100),
    fecha_evento DATETIME
);

-- 2. Store procedure: registrar auditoría
DELIMITER $$
CREATE PROCEDURE registrar_auditoria(
    IN p_usuario VARCHAR(100),
    IN p_accion VARCHAR(100),
    IN p_tabla VARCHAR(100)
)
BEGIN
    INSERT INTO auditoria_eventos (usuario, accion, tabla_afectada, fecha_evento)
    VALUES (p_usuario, p_accion, p_tabla, NOW());
END $$
DELIMITER ;
-- Ejemplo: CALL registrar_auditoria('admin_sistema', 'INSERT', 'productos');

-- 3. Store procedure: consultar productos por categoría
DELIMITER $$
CREATE PROCEDURE productos_por_categoria(IN cat_id INT)
BEGIN
    SELECT id_producto, nombre_producto, precio, stock
    FROM productos
    WHERE id_categoria = cat_id;
END $$
DELIMITER ;
-- Ejemplo: CALL productos_por_categoria(1);
```

## Fase 2 · Triggers (trazabilidad automática)

```sql
-- Registrar automáticamente en auditoría al crear un nuevo cliente
DELIMITER $$
CREATE TRIGGER trg_insert_clientes
AFTER INSERT ON clientes
FOR EACH ROW
BEGIN
    INSERT INTO auditoria_eventos (usuario, accion, tabla_afectada, fecha_evento)
    VALUES (CURRENT_USER(), 'INSERT', 'clientes', NOW());
END $$
DELIMITER ;
```

## Fase 4 · Seguridad (usuarios y roles)

```sql
-- 1. Administrador (DBA)
CREATE USER 'admin_comercio'@'localhost' IDENTIFIED BY 'AdminComercio123*';
GRANT ALL PRIVILEGES ON Comercio_electronico.* TO 'admin_comercio'@'localhost';

-- 2. Supervisor
CREATE USER 'supervisor_tienda'@'localhost' IDENTIFIED BY 'SuperTienda123*';
GRANT SELECT, INSERT, UPDATE ON Comercio_electronico.* TO 'supervisor_tienda'@'localhost';

-- 3. Analista de datos
CREATE USER 'analista_datos'@'localhost' IDENTIFIED BY 'Analista123*';
GRANT SELECT ON Comercio_electronico.* TO 'analista_datos'@'localhost';

-- 4. Usuario de consulta
CREATE USER 'consulta_app'@'localhost' IDENTIFIED BY 'ConsultaApp123*';
GRANT SELECT ON Comercio_electronico.vista_ventas_completas TO 'consulta_app'@'localhost';

-- Aplicar cambios y verificar
FLUSH PRIVILEGES;
SELECT user, host FROM mysql.user;
```

## Fase 4 · Diagnóstico y monitoreo

```sql
-- Procesos y conexiones en tiempo real
SHOW PROCESSLIST;

-- Verificar archivo de logs del sistema
SHOW VARIABLES LIKE 'general_log_file';
```