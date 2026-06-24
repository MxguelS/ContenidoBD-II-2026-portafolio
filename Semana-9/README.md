# Semana 9: Integración de MySQL con Python y Java

## Objetivo
Conectar y manipular MySQL desde Python y Java para crear aplicaciones robustas.

## Integración

**Python**: Instalación
```bash
pip install mysql-connector-python
```

**Python**: Conexión básica
```python
import mysql.connector

conexion = mysql.connector.connect(
    host="localhost",
    user="usuario",
    password="password123",
    database="empresa"
)

cursor = conexion.cursor()
cursor.execute("SELECT id, nombre, cargo FROM empleados")
resultados = cursor.fetchall()

cursor.close()
conexion.close()
```

**Python**: CRUD
```python
# INSERT
cursor.execute("INSERT INTO empleados (nombre, cargo) VALUES (%s, %s)", 
               ("Carlos", "Ingeniero"))

# SELECT
cursor.execute("SELECT * FROM empleados WHERE cargo = %s", ("Ingeniero",))

# UPDATE
cursor.execute("UPDATE empleados SET salario = %s WHERE id = %s", (6000, 1))

# DELETE
cursor.execute("DELETE FROM empleados WHERE id = %s", (1,))
```

**Java**: Conexión
```java
String url = "jdbc:mysql://localhost:3306/empresa";
String usuario = "usuario";
String password = "password123";

Connection conexion = DriverManager.getConnection(url, usuario, password);
```

## Beneficios
✓ Seguridad: validación server-side  
✓ Rendimiento: procesamiento eficiente  
✓ Escalabilidad: múltiples aplicaciones  
✓ Confiabilidad: integridad garantizada

## Puntos Clave
✓ Usar Prepared Statements (evita SQL injection)  
✓ Cerrar conexiones siempre  
✓ Validar datos antes de enviar  
✓ Try/catch para errores  
✓ Connection pooling en producción

## Entregables
- Aplicación Python o Java funcional
- CRUD completo
- Manejo de errores
- Documentación
