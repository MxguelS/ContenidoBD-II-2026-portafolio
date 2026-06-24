# Proyecto #1 — Integración de MySQL con Python

**Universidad Tecnológica de Panamá** · Facultad de Ingeniería de Sistemas Computacionales · Departamento de Programación de Computadoras · Licenciatura en Desarrollo y Gestión de Software
**Integrantes:** Miguel Sánchez, Marlon Dixon · **Facilitador:** Prof. Antonio · Panamá 2026

## Introducción

Gestionar una tienda en línea a mano o en hojas de cálculo provoca errores humanos, pérdida de datos y descontrol del inventario. Este proyecto desarrolla un sistema automatizado conectando una aplicación en Python con la base de datos relacional `Comercio_Electronico` en MySQL. El objetivo principal es demostrar el funcionamiento de la arquitectura cliente-servidor en el mundo real, logrando que los procesos comerciales sean automáticos, eficientes y protegidos mediante control estricto de ciberseguridad y permisos de usuario.

## Creación de la base de datos

### 1. Descripción del esquema relacional

Base de datos relacional normalizada bajo el nombre `Comercio_Electronico`, estructurada con llaves primarias (PRIMARY KEY) y foráneas (FOREIGN KEY). Cuenta con 5 tablas interconectadas que cubren el ciclo comercial completo:

- **Categorias:** clasificación lógica de los productos.
- **Productos:** catálogo central con control de existencias (stock) y precios.
- **Clientes:** registro e identificación única de los compradores.
- **Pedidos:** cabecera de la transacción que vincula cliente, fecha y estado de la compra.
- **Pagos:** registro del método de pago y confirmación financiera de la venta.

```sql
-- Creación de la Base de Datos
CREATE DATABASE Comercio_electronico;
USE Comercio_electronico;
```

### 2. Creación de las 5 tablas

```sql
-- 1. CATEGORIAS
CREATE TABLE categorias(
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nombre_categoria VARCHAR(100)
);

-- 2. CLIENTES
CREATE TABLE clientes(
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    correo VARCHAR(100),
    telefono VARCHAR(20)
);

-- 3. PRODUCTOS
CREATE TABLE productos(
    id_producto INT PRIMARY KEY AUTO_INCREMENT,
    nombre_producto VARCHAR(100),
    precio DECIMAL(10,2),
    stock INT,
    id_categoria INT,
    FOREIGN KEY(id_categoria) REFERENCES categorias(id_categoria)
);

-- 4. PEDIDOS
CREATE TABLE pedidos(
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT,
    id_producto INT,
    cantidad INT,
    FOREIGN KEY(id_cliente) REFERENCES clientes(id_cliente),
    FOREIGN KEY(id_producto) REFERENCES productos(id_producto)
);

-- 5. PAGOS
CREATE TABLE pagos(
    id_pago INT PRIMARY KEY AUTO_INCREMENT,
    id_pedido INT,
    metodo_pago VARCHAR(50),
    total DECIMAL(10,2),
    FOREIGN KEY(id_pedido) REFERENCES pedidos(id_pedido)
);

SHOW TABLES;
```

### Datos de prueba insertados

- **Categorias:** "Tecnología", "Ropa", "Hogar", "Gaming", "Deportes".
- **Productos:** 20 registros con precios realistas (Laptop $750, iPhone 14 $950, etc.) y stock variado (5–60 unidades).
- **Clientes:** 30 cuentas ficticias con nombre y teléfono.
- **Pedidos y Pagos:** 20 órdenes vinculadas a clientes, con métodos de pago "Tarjeta", "Efectivo", "Transferencia" y "PayPal".

> El script completo de inserción de datos está en `Scrip_BD_Proyecto.md`.

## Fase 2 — Programación SQL

### 1. Vistas (Views)

Simplifican el acceso a reportes financieros y comerciales sin que Python ejecute JOINs constantes.

- **vista_ventas_completas:** consolida nombre del cliente, producto comprado y cantidad.
- **vista_detalle_pagos:** agrega método de pago y total pagado al reporte de ventas.

```sql
CREATE VIEW vista_ventas_completas AS
SELECT c.nombre AS cliente, p.nombre_producto AS producto, pe.cantidad
FROM pedidos pe
INNER JOIN clientes c ON pe.id_cliente = c.id_cliente
INNER JOIN productos p ON pe.id_producto = p.id_producto;

CREATE VIEW vista_detalle_pagos AS
SELECT c.nombre AS cliente, p.nombre_producto AS producto,
       pe.cantidad, pa.metodo_pago, pa.total
FROM pagos pa
INNER JOIN pedidos pe ON pa.id_pedido = pe.id_pedido
INNER JOIN clientes c ON pe.id_cliente = c.id_cliente
INNER JOIN productos p ON pe.id_producto = p.id_producto;
```

### 2. Procedimientos almacenados (Stored Procedures)

Rutinas parametrizadas que delegan el procesamiento al servidor MySQL y blindan contra inyección SQL.

- **registrar_auditoria:** inserta un evento en la tabla de auditoría.
- **productos_por_categoria:** recibe el ID de una categoría y devuelve sus productos.

```sql
-- Tabla de auditoría (base para los procesos)
CREATE TABLE auditoria_eventos (
    id_evento INT AUTO_INCREMENT PRIMARY KEY,
    usuario VARCHAR(100),
    accion VARCHAR(100),
    tabla_afectada VARCHAR(100),
    fecha_evento DATETIME
);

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

DELIMITER $$
CREATE PROCEDURE productos_por_categoria(IN cat_id INT)
BEGIN
    SELECT id_producto, nombre_producto, precio, stock
    FROM productos
    WHERE id_categoria = cat_id;
END $$
DELIMITER ;
```

### 3. Trazabilidad: trigger de auditoría

Disparador automático que genera un rastro digital de las acciones de los usuarios.

```sql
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

## Modelo relacional SQL

Tablas: `categorias`, `clientes`, `productos`, `pedidos`, `pagos` y `auditoria_eventos`, más la vista `vista_detalle_pagos`. Relaciones: `productos.id_categoria → categorias`, `pedidos.id_cliente → clientes`, `pedidos.id_producto → productos`, `pagos.id_pedido → pedidos`. Cada tabla incluye triggers de auditoría (INSERT/UPDATE/DELETE).

## Integración con Python

Aplicación **C.B.D.R-Q.A** (Consultas Basadas en Datos con Respuestas Automáticas). Stack: Python · Streamlit · MySQL · LM Studio. Modelo IA: OneSQL-v0.1-Qwen-1.5B / Qwen2.5-Coder (Text-to-SQL). Arquitectura modular por responsabilidades:

| Módulo | Función |
|---|---|
| `config.py` | Configuración global: logs, URL de LM Studio, modelo IA, timeout y capa básica de seguridad SQL (solo `SELECT`; bloquea `DROP`, `TRUNCATE`, `EXEC`, `EXECUTE`). |
| `database.py` | Operaciones MySQL: conexión, validación, ejecución de queries y listado de tablas. Usa pandas para convertir `SELECT` en DataFrame; soporta SELECT/INSERT/UPDATE/DELETE con manejo de errores. |
| `esquema_extraccion.py` | Extrae el esquema completo (CREATE TABLE + relaciones + sample rows) para alimentar al modelo Text-to-SQL. Excluye columnas sensibles (`password`, `token`, `hash`, `image`, `avatar`). |
| `lm_estudio.py` | Integración con LM Studio: genera SQL desde lenguaje natural, limpia/valida el SQL y aplica un sistema *fallback* si la generación principal falla. |
| `roles.py` | Sistema de roles dinámico: detecta privilegios reales vía `SHOW GRANTS` y mapea a roles (admin, supervisor, analista, usuario_consulta). |
| `sql_validator.py` | Validación de seguridad: bloquea múltiples consultas, comentarios maliciosos, `UNION SELECT`, `SLEEP()`/`BENCHMARK()` y traduce errores técnicos a mensajes amigables. |
| `session_state.py` | Manejo del estado de sesión en Streamlit (historial de chat, conexiones, rol del usuario). |
| `barra_lateral.py` (UI) | Panel lateral: conexiones MySQL/LM Studio, roles, permisos, tablas e historial. |
| `main_panel.py` (UI) | Panel principal: chat, pipeline de consulta y renderizado de resultados. |
| `app.py` | Punto de entrada: configura Streamlit, inicializa sesión y renderiza los paneles. |

### Pipeline de consulta

1. Obtención del esquema SQL → 2. Generación de SQL mediante IA → 3. Validación de permisos por rol → 4. Validación de seguridad → 5. Ejecución → 6. Renderizado de resultados.

### Sistema de roles

| Rol | Permisos |
|---|---|
| admin | SELECT, INSERT, UPDATE, DELETE, ALTER, CREATE, DROP |
| supervisor | SELECT, INSERT, UPDATE |
| analista | SELECT (análisis avanzado) |
| usuario_consulta | SELECT únicamente |

## Capturas de ejecución (resumen)

- **Encendido de la IA local:** LM Studio corriendo en `http://127.0.0.1:1234`, cargando el modelo `qwen2.5-coder-7b-instruct` (4.46 GB).
- **Pantalla inicial:** interfaz C.B.D.R-Q.A con MySQL y LM Studio desconectados (indicadores en rojo).
- **Ejecución exitosa:** conectado como Administrador; consulta en lenguaje natural "muéstrame la tabla clientes" → genera `SELECT * FROM clientes;` → devuelve 32 filas, 4 columnas.

## Dashboard de la BD (auditoría) — datos clave

- **Total de eventos de auditoría:** 9 (6 añadidos recientemente).
- **Eventos por usuario:** `root@localhost` ≈ 3, `admin_comercio@localhost` ≈ 2, `supervisor_tienda@localhost` ≈ 1.
- **Eventos por acción:** INSERT ≈ 5 (mayoría), UPDATE ≈ 1.
- **Eventos por tabla afectada:** `clientes` ≈ 6 (mayoría).
- **Distribución temporal:** concentrados en mayo 2026 (Q2), días martes a jueves.

## Conclusiones

C.B.D.R-Q.A es una solución para consultar bases de datos en lenguaje natural integrando Python, Streamlit, MySQL y LM Studio, con arquitectura modular para mejor organización, mantenimiento y escalabilidad. Implementa generación automática de SQL mediante IA, validación de seguridad multicapa, control dinámico de roles, manejo de sesiones e interfaz interactiva, además de mecanismos de protección contra operaciones peligrosas o no autorizadas.