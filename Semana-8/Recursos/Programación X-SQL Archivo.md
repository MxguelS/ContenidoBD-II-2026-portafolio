# Programación en X-SQL

Fundamentos del Lenguaje X-SQL · Módulo II – Programación de Base de Datos.

## 1. ¿Qué es X-SQL?

Extensión del lenguaje SQL con capacidades de programación. Permite automatizar procesos, utiliza variables y estructuras lógicas, integra procedimientos y scripts, y facilita la administración y la seguridad.

## 2. Características

- Programación estructurada.
- Uso de variables y constantes.
- Automatización de tareas.
- Integración con aplicaciones externas.
- Mayor seguridad y control.

## 3. Estructura básica X-SQL

```sql
BEGIN
    DECLARE nombre VARCHAR(50);
    SET nombre = 'Carlos';
    SELECT nombre;
END;
```

## 4. Variables y asignaciones

```sql
DECLARE edad INT;
SET edad = 25;
SELECT nombre INTO variable;
```

## 5. Stored Procedures

Permiten encapsular lógica SQL reutilizable.

```sql
CREATE PROCEDURE ...
CALL procedimiento();
```

Aportan automatización y seguridad.

## 6. Integración con Python

- Python puede conectarse con MySQL.
- Ejecución de stored procedures.
- Automatización de usuarios y permisos.
- Aplicaciones cliente-servidor.

### Ejemplo MySQL + Python

```python
cursor.execute('CALL listar_empleados()')
```

## 7. Conclusión

X-SQL fortalece la programación en bases de datos: automatiza procesos, incrementa la seguridad, integra aplicaciones externas y facilita el desarrollo empresarial.