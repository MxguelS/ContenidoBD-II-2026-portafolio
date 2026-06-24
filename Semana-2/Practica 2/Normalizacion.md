# Práctica N° 2: Normalización del Modelo Relacional

## Tabla Original

| IDCLIENTE | PRODUCTO      | PRECIO | CIUDAD  |
|-----------|---------------|--------|---------|
| 1          | Juan          | Laptop, Mouse | 800,20 | Panama? |


## Primera Forma Normal (1FN)

Se separan los valores multivaluados en filas distintas.

| IDCLIENTE | PRODUCTO | PRECIO | CIUDAD  |
|-----------|----------|--------|---------|
| 1         | Juan     | Laptop, Mouse | 800,20 | Panama? |
| 1         | Juan     | Mouse   | 20      | Panama  |

> En esta versión se aprecian dos filas para el mismo cliente, aunque la columna `PRECIO` aún contiene datos compuestos ("800,20") en la primera fila.

## Segunda Forma Normal (2FN)

Se eliminan dependencias parciales, creando tablas separadas para Cliente y Producto.

### Tabla Cliente

| IDCliente | Ciudad |
|-----------|--------|
| 1         | Juan   |
|           | Panama |

### Tabla Producto

| IDProducto | Precio |
|------------|--------|
| 1          | Laptop |
| 1          | Mouse  |
| 1          | 800    |
| 1          | 20     |



## Tercera Forma Normal (3FN)

Se eliminan dependencias transitivas y se definen claves adecuadas.

### Tabla Cliente

| IDCliente | Ciudad |
|-----------|--------|
| 1         | Juan   |
|           | Panama |

### Tabla Producto

| Producto  | Precio |
|-----------|--------|
| Laptop    | 800    |
| Mouse     | 20     |

### Tabla Compra

| IDProducto |
|------------|
| 1          |
| Laptop     |
