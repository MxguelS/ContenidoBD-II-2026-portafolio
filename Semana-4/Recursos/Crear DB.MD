CREATE DATABASE ventas_db;
USE ventas_db;

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    correo VARCHAR(100),
    ciudad VARCHAR(50),
    fecha_registro DATE
);

CREATE TABLE productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre_producto VARCHAR(100),
    categoria VARCHAR(50),
    precio DECIMAL(10,2),
    stock INT
);

CREATE TABLE ventas (
    id_venta INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    fecha_venta DATE,
    total DECIMAL(10,2),
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

CREATE TABLE detalle_ventas (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_venta INT,
    id_producto INT,
    cantidad INT,
    subtotal DECIMAL(10,2),
    FOREIGN KEY (id_venta) REFERENCES ventas(id_venta),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

-- vistas
-- 1. Vista de ventas por cliente
CREATE VIEW vista_ventas_por_cliente AS
SELECT c.nombre, COUNT(v.id_venta) AS total_ventas, SUM(v.total) AS monto_total
FROM clientes c
JOIN ventas v ON c.id_cliente = v.id_cliente
GROUP BY c.id_cliente;

-- 2. Vista de stock de productos por categoría
CREATE VIEW vista_stock_categoria AS
SELECT categoria, SUM(stock) AS total_stock
FROM productos
GROUP BY categoria;

-- 3. Vista de productos más vendidos
CREATE VIEW vista_productos_mas_vendidos AS
SELECT p.nombre_producto, SUM(dv.cantidad) AS cantidad_vendida
FROM detalle_ventas dv
JOIN productos p ON dv.id_producto = p.id_producto
GROUP BY p.id_producto
ORDER BY cantidad_vendida DESC;

-- 4. Vista de ingresos por fecha
CREATE VIEW vista_ingresos_diarios AS
SELECT fecha_venta, SUM(total) AS ingresos_dia
FROM ventas
GROUP BY fecha_venta;

--procedimientos
-- 1. Insertar nuevo cliente
DELIMITER //
CREATE PROCEDURE insertar_cliente(IN p_nombre VARCHAR(100), IN p_correo VARCHAR(100), IN p_ciudad VARCHAR(50))
BEGIN
  INSERT INTO clientes(nombre, correo, ciudad, fecha_registro) VALUES (p_nombre, p_correo, p_ciudad, CURDATE());
END;
//
DELIMITER ;

-- 2. Actualizar stock producto
DELIMITER //
CREATE PROCEDURE actualizar_stock(IN p_id_producto INT, IN p_nuevo_stock INT)
BEGIN
  UPDATE productos SET stock = p_nuevo_stock WHERE id_producto = p_id_producto;
END;
//
DELIMITER ;

-- 3. Obtener ventas por ciudad
DELIMITER //
CREATE PROCEDURE ventas_por_ciudad(IN p_ciudad VARCHAR(50))
BEGIN
  SELECT c.ciudad, SUM(v.total) AS total_ventas
  FROM clientes c
  JOIN ventas v ON c.id_cliente = v.id_cliente
  WHERE c.ciudad = p_ciudad
  GROUP BY c.ciudad;
END;
//
DELIMITER ;

-- 4. Eliminar cliente y sus ventas
DELIMITER //
CREATE PROCEDURE eliminar_cliente_y_ventas(IN p_id_cliente INT)
BEGIN
  DELETE FROM detalle_ventas WHERE id_venta IN (SELECT id_venta FROM ventas WHERE id_cliente = p_id_cliente);
  DELETE FROM ventas WHERE id_cliente = p_id_cliente;
  DELETE FROM clientes WHERE id_cliente = p_id_cliente;
END;
//
DELIMITER ;
