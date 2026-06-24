# Asignación MongoDB — HospitalDB

**Sistema de Gestión para un Hospital Privado** · Universidad Tecnológica de Panamá, Centro Regional de Coclé · Bases de Datos.
**Estudiante:** Miguel Sánchez (2-754-2355) · Penonomé, Coclé — 21 de junio de 2026.



## 1. Implementación de la base de datos

### 1.1 Base de datos y colecciones

Se creó `HospitalDB` con cuatro colecciones desde la interfaz gráfica de Compass: `pacientes`, `medicos`, `citas` y `auditoria`.

### 1.2 Inserción de pacientes

20 documentos en `pacientes` mediante importación (Add Data → Insert Document) en JSON. Campos: `nombre`, `edad`, `telefono`, `especialidad`.

### 1.3 Inserción de médicos

10 documentos en `medicos`. Campos: `nombre`, `especialidad`, `cedula`.

### 1.4 Inserción de citas

La colección `citas` relaciona pacientes y médicos por especialidad; es la base para la agregación de la sección 2.4.

## 2. Objetos avanzados de MongoDB

### 2.1 Creación de la vista

Vista `vista_pacientes` que proyecta solo `nombre` y `telefono` de `pacientes` (consola mongosh).

```javascript
db.createView('vista_pacientes', 'pacientes', [
    { $project: { nombre: 1, telefono: 1 } }
])

// Verificación: solo devuelve los campos definidos en la proyección
db.vista_pacientes.find()
```

### 2.2 Función JavaScript

Función `calcularCostoConsulta()`: aplica un recargo del 7 % (ITBMS) sobre el valor de la consulta.

```javascript
function calcularCostoConsulta(valor) {
    return valor * 1.07;
}
calcularCostoConsulta(100)
```

### 2.3 Uso de cursores

Recorre los documentos de `pacientes` uno a uno. En la versión actual de mongosh se usa `print(JSON.stringify(...))` en lugar de la función legada `printjson()`.

```javascript
var c = db.pacientes.find();
while (c.hasNext()) {
    print(JSON.stringify(c.next()));
}
```

### 2.4 Agregación

Pipeline que agrupa las citas por especialidad y cuenta la cantidad en cada una (pestaña Aggregations).

```javascript
[
    { $group: { _id: "$especialidad", cantidad: { $sum: 1 } } }
]
```

## 3. Seguridad y auditoría

### 3.1 Creación de usuario

Usuario `recepcionista` con permisos `readWrite` sobre `HospitalDB` (instancia local, sin autenticación adicional).

```javascript
db.createUser({
    user: 'recepcionista',
    pwd: 'hospital2026',
    roles: [{ role: 'readWrite', db: 'HospitalDB' }]
})
```

### 3.2 Verificación de usuarios

```javascript
db.getUsers()
```

### 3.3 Registro de auditoría

Eventos relevantes en la colección `auditoria`. Por el uso de `new Date()`, se ejecutó en mongosh (no por importación JSON).

```javascript
db.auditoria.insertOne({ usuario: 'admin', accion: 'CREAR_BASE_DATOS',
    coleccion: 'HospitalDB', fecha: new Date() })

db.auditoria.insertOne({ usuario: 'admin', accion: 'INSERTAR_PACIENTES',
    cantidad: 20, fecha: new Date() })

db.auditoria.insertOne({ usuario: 'admin', accion: 'CREAR_USUARIO',
    usuario_creado: 'recepcionista', fecha: new Date() })

db.auditoria.find()
```

