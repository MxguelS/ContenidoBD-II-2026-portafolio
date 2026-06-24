# Semana 10: Desarrollo de Aplicaciones Python + MySQL

## Objetivo
Crear aplicaciones Python que se conecten a MySQL para almacenar, consultar y analizar datos.

## Integración MySQL + Python

**Conectores disponibles:**
- mysql-connector-python (oficial)
- PyMySQL (alternativa ligera)

```bash
pip install mysql-connector-python
```

## Ejemplo Básico

**Conexión**
```python
import mysql.connector

conexion = mysql.connector.connect(
    host="localhost",
    user="root",
    password="contraseña",
    database="mi_bd"
)
```

**CRUD completo**
```python
cursor = conexion.cursor()

# INSERT
cursor.execute("INSERT INTO usuarios (nombre, email) VALUES (%s, %s)", 
               ("Juan", "juan@email.com"))

# SELECT
cursor.execute("SELECT * FROM usuarios")
resultados = cursor.fetchall()

# UPDATE
cursor.execute("UPDATE usuarios SET email = %s WHERE id = %s", 
               ("nuevo@email.com", 1))

# DELETE
cursor.execute("DELETE FROM usuarios WHERE id = %s", (1,))

conexion.commit()
cursor.close()
conexion.close()
```

## Aplicaciones Reales
- Sistemas web (Flask, Django)
- Plataformas académicas
- ERP, CRM
- Análisis de datos
- Automatización

## Mejores Prácticas
✓ Prepared Statements (SQL injection prevention)  
✓ Validar inputs  
✓ Cerrar conexiones  
✓ Try/except para errores  
✓ .env para credenciales  
✓ Logging para debug  
✓ Transacciones para operaciones críticas

## Entregables
- App Python funcional
- CRUD completo
- Manejo de errores
- Documentación
