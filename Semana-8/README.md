# Semana 8: Programación en Bases de Datos (X-SQL)

## Objetivo
Extender SQL mediante programación: procedimientos almacenados, funciones, variables y control de flujo.

## ¿Qué es X-SQL?
Extensión de SQL que añade:
- Variables
- Estructuras lógicas (IF/ELSE, bucles)
- Procedimientos almacenados
- Funciones
- Transacciones

## Conceptos Clave

**Variables**
```sql
DECLARE @nombre VARCHAR(100);
SET @nombre = 'Juan';
```

**Procedimientos Almacenados**
```sql
CREATE PROCEDURE sp_InsertarEstudiante
    @nombre VARCHAR(100),
    @edad INT
AS
BEGIN
    INSERT INTO Estudiantes (nombre, edad)
    VALUES (@nombre, @edad);
END;
```

**Funciones**
```sql
CREATE FUNCTION fn_CalcularEdad(@fecha_nac DATE)
RETURNS INT
AS
BEGIN
    RETURN YEAR(GETDATE()) - YEAR(@fecha_nac);
END;
```

**Transacciones**
```sql
BEGIN TRANSACTION
    UPDATE Cuentas SET saldo = saldo - 100 WHERE id = 1;
    UPDATE Cuentas SET saldo = saldo + 100 WHERE id = 2;
COMMIT;
```

## Beneficios
✓ Automatización de procesos  
✓ Validación en servidor  
✓ Menor tráfico de datos  
✓ Reutilización de código  
✓ Integridad garantizada

## Entregables
- Procedimientos almacenados funcionales
- Funciones personalizadas
- Scripts de automatización
- Documentación de propósito

