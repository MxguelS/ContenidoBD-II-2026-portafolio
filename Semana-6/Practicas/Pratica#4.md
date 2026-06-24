# Práctica 4 — Base de datos `eventos_db`

## 1. Creación de la base de datos

```sql
-- Creación de la BD
CREATE DATABASE eventos_db;
USE eventos_db;
```

## 2. Tablas y datos

### 2.1 Creación de las 5 tablas

```sql
USE eventos_db;

CREATE TABLE organizadores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE eventos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    fecha DATE,
    id_organizador INT,
    FOREIGN KEY (id_organizador) REFERENCES organizadores(id)
);

CREATE TABLE asistentes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    correo VARCHAR(100)
);

CREATE TABLE entradas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_evento INT,
    id_asistente INT,
    tipo VARCHAR(50),
    FOREIGN KEY (id_evento) REFERENCES eventos(id),
    FOREIGN KEY (id_asistente) REFERENCES asistentes(id)
);

CREATE TABLE pagos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_entrada INT,
    monto DECIMAL(10,2),
    metodo VARCHAR(50),
    FOREIGN KEY (id_entrada) REFERENCES entradas(id)
);
```

### 2.2 Verificación de tablas creadas

```sql
USE eventos_db;
SHOW TABLES;
```

Tablas resultantes: `asistentes`, `auditoria_pagos`, `entradas`, `eventos`, `organizadores`, `pagos`, `vista_asistentes_evento`, `vista_eventos_detalle`, `vista_ingresos_evento`.

## 3. Vistas y procedimientos

### 3.1 Creación de vistas

```sql
USE eventos_db;

CREATE VIEW vista_eventos_detalle AS
SELECT e.nombre, e.fecha, o.nombre AS organizador
FROM eventos e
JOIN organizadores o ON e.id_organizador = o.id;

CREATE VIEW vista_ingresos_evento AS
SELECT e.nombre, SUM(p.monto) total
FROM eventos e
JOIN entradas en ON e.id = en.id_evento
JOIN pagos p ON en.id = p.id_entrada
GROUP BY e.nombre;

CREATE VIEW vista_asistentes_evento AS
SELECT a.nombre, e.nombre evento
FROM asistentes a
JOIN entradas en ON a.id = en.id_asistente
JOIN eventos e ON en.id_evento = e.id;
```

### 3.2 Creación de procedimientos almacenados

```sql
USE eventos_db;
DELIMITER //

CREATE PROCEDURE total_ingresos_evento(IN evento_id INT)
BEGIN
    SELECT SUM(p.monto) AS total
    FROM pagos p
    JOIN entradas en ON p.id_entrada = en.id
    WHERE en.id_evento = evento_id;
END //

CREATE PROCEDURE listar_eventos()
BEGIN
    SELECT * FROM eventos;
END //

CREATE PROCEDURE asistentes_por_evento(IN evento_id INT)
BEGIN
    SELECT a.nombre
    FROM asistentes a
    JOIN entradas en ON a.id = en.id_asistente
    WHERE en.id_evento = evento_id;
END //

DELIMITER ;
```

## 5. Seguridad, auditoría (triggers), usuarios y permisos

```sql
USE eventos_db;

-- Usuario y permisos
CREATE USER 'reportes'@'%' IDENTIFIED BY '12345';
GRANT SELECT ON eventos_db.* TO 'reportes'@'%';

-- Tabla de auditoría
CREATE TABLE auditoria_pagos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    accion VARCHAR(50),
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Trigger de auditoría
CREATE TRIGGER log_pago
AFTER INSERT ON pagos
FOR EACH ROW
INSERT INTO auditoria_pagos (accion)
VALUES ('Pago registrado');
```

## 6. Dashboard en Metabase

### 7.1 Conexión de Metabase a MySQL

| Campo | Valor |
|---|---|
| Tipo de base de datos | MySQL |
| Nombre para mostrar | eventos_db |
| Host | 127.0.0.1 |
| Puerto | 3306 |
| Nombre de la base de datos | eventos_db |
| Usuario | reportes |

### 7.2 Lista de preguntas creadas

| # | Pregunta | Tipo de gráfico |
|---|---|---|
| 1 | Ingresos por Evento | Barra |
| 2 | Asistentes por Evento | Barra / Pastel |
| 3 | Métodos de Pago | Pastel |
| 4 | Total General | Número (KPI) |
| 5 | Eventos por Fecha | Línea |
| 6 | Top Asistentes | Tabla |

### 7.4 Dashboard final — datos clave

- **Ingresos por evento:** AI Summit, Rock Night, Startup Pitch (barras).
- **Asistentes por evento:** AI Summit = 4; Rock Night y Startup Pitch ≈ 3.
- **Ingresos Totales (KPI):** 900.
- **Métodos de pago:** Tarjeta 50 %, Efectivo 30 %, Yappy 20 % (total 10 pagos).
- **Eventos por fecha:** tendencia entre junio 2026 y julio 2026.
- **Top asistentes:** Carlos Ruiz, David Cruz, Sofía Vega, Luis Pérez, Lucía Mora (1 evento cada uno, 100 %).

**Descripción:** el dashboard visualiza los ingresos por evento, la cantidad de asistentes, los métodos de pago más usados, el total general de ventas, la tendencia de eventos por fecha y el top de asistentes más activos.

![alt text](image.png)