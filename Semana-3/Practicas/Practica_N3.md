# Ejercicio Evaluado: SQL JOIN + DML + DDL

**Base de datos:** `clinica_db`

---

## PARTE 1: CONSULTAS (JOIN) — 10 pts

### 1. Mostrar el nombre del paciente, médico y fecha de la cita

Script: [`scripts/01_join_basico.sql`](scripts/01_join_basico.sql)

**Resultado:**

| paciente | medico | fecha |
|---|---|---|
| Juan Pérez | Dr. López | 2026-02-01 |
| Ana Torres | Dra. Martínez | 2026-02-02 |
| Luis Castillo | Dr. Gómez | 2026-02-03 |
| María López | Dra. Sánchez | 2026-02-04 |
| Carlos Ruiz | Dr. López | 2026-02-05 |
| Juan Pérez | Dra. Martínez | 2026-02-06 |
| Ana Torres | Dr. Gómez | 2026-02-07 |
| Luis Castillo | Dra. Sánchez | 2026-02-08 |

---

### 2. Mostrar todos los pacientes, aunque no tengan citas

Script: [`scripts/02_left_join_pacientes.sql`](scripts/02_left_join_pacientes.sql)

> En este caso todos los pacientes tienen cita. Se agregó un paciente N° 9 sin asignación de cita para mostrar el comportamiento del LEFT JOIN.

**Resultado (con paciente sin cita):**

| nombre | id_cita | fecha |
|---|---|---|
| Juan Pérez | 1 | 2026-02-01 |
| Juan Pérez | 6 | 2026-02-06 |
| Ana Torres | 2 | 2026-02-02 |
| Ana Torres | 7 | 2026-02-07 |
| Luis Castillo | 3 | 2026-02-03 |
| Luis Castillo | 8 | 2026-02-08 |
| María López | 4 | 2026-02-04 |
| Carlos Ruiz | 5 | 2026-02-05 |
| Miguel Sánchez | NULL | NULL |

---

### 3. Mostrar todos los médicos y la cantidad de citas que tienen

Script: [`scripts/03_medicos_citas.sql`](scripts/03_medicos_citas.sql)

**Resultado:**

| nombre | id_cita | fecha |
|---|---|---|
| Dr. López | 1 | 2026-02-01 |
| Dra. Martínez | 2 | 2026-02-02 |
| Dr. Gómez | 3 | 2026-02-03 |
| Dra. Sánchez | 4 | 2026-02-04 |
| Dr. López | 5 | 2026-02-05 |
| Dra. Martínez | 6 | 2026-02-06 |
| Dr. Gómez | 7 | 2026-02-07 |
| Dra. Sánchez | 8 | 2026-02-08 |

---

### 4. Mostrar pacientes que tienen citas después del 5 de febrero de 2026

Script: [`scripts/04_filtro_fecha.sql`](scripts/04_filtro_fecha.sql)

**Resultado:**

| id_paciente | nombre | edad | fecha |
|---|---|---|---|
| 1 | Juan Pérez | 30 | 2026-02-06 |
| 2 | Ana Torres | 25 | 2026-02-07 |
| 3 | Luis Castillo | 40 | 2026-02-08 |

---

## PARTE 2: MANIPULACIÓN DE DATOS (DML) — 10 pts

### 5. Insertar un nuevo paciente llamado "Roberto Díaz", 45 años

Script: [`scripts/05_insert_paciente.sql`](scripts/05_insert_paciente.sql)

**Resultado (`SELECT * FROM pacientes`):**

| id_paciente | nombre | edad |
|---|---|---|
| 1 | Juan Pérez | 30 |
| 2 | Ana Torres | 25 |
| 3 | Luis Castillo | 40 |
| 4 | María López | 35 |
| 5 | Carlos Ruiz | 28 |
| 6 | Miguel Sánchez | 21 |
| 7 | Roberto Díaz | 45 |

---

### 6. Actualizar la edad del paciente con id 1 a 32 años

Script: [`scripts/06_update_edad.sql`](scripts/06_update_edad.sql)

**Antes del cambio:**

| id_paciente | nombre | edad |
|---|---|---|
| 1 | Juan Pérez | 30 |

**Después de actualizar:**

| id_paciente | nombre | edad |
|---|---|---|
| 1 | Juan Pérez | 32 |

---

### 7. Eliminar un paciente con id 2

Script: [`scripts/07_delete_paciente.sql`](scripts/07_delete_paciente.sql)

> **Nota — error:** El error se debe a que este paciente tiene una cita relacionada. Es necesario eliminar primero la cita y luego el paciente.

**Error original:**
```
Error Code: 1451. Cannot delete or update a parent row: a foreign key constraint fails
('clinica_db'.'citas', CONSTRAINT 'fk_id_paciente' FOREIGN KEY ('id_paciente')
REFERENCES 'pacientes' ('id_paciente'))
```

**Resultado tras corrección (`SELECT * FROM pacientes`):**

| id_paciente | nombre | edad |
|---|---|---|
| 1 | Juan Pérez | 32 |
| 3 | Luis Castillo | 40 |
| 4 | María López | 35 |
| 5 | Carlos Ruiz | 28 |
| 6 | Miguel Sánchez | 21 |
| 7 | Roberto Díaz | 45 |

---

### 8. Insertar una nueva cita para el paciente 1 con el médico 2

Script: [`scripts/08_insert_cita.sql`](scripts/08_insert_cita.sql)

---

## PARTE 3: ESTRUCTURA (DDL) — 5 pts

### 9. Agregar columna correo a la tabla pacientes

Script: [`scripts/09_alter_correo.sql`](scripts/09_alter_correo.sql)

**Resultado (`SELECT * FROM pacientes`):**

| id_paciente | nombre | edad | correo |
|---|---|---|---|
| 1 | Juan Pérez | 32 | NULL |
| 3 | Luis Castillo | 40 | NULL |
| 4 | María López | 35 | NULL |
| 5 | Carlos Ruiz | 28 | NULL |
| 6 | Miguel Sánchez | 21 | NULL |
| 7 | Roberto Díaz | 45 | NULL |

---

### 10. Eliminar la tabla especialidades

Script: [`scripts/10_drop_especialidades.sql`](scripts/10_drop_especialidades.sql)

**Tablas antes:**
- citas
- especialidades
- medicos
- pacientes

**Error original:**
```
Error Code: 1451. Cannot delete or update a parent row: a foreign key constraint fails
```

La tabla `medicos` tenía una FK referenciando a `especialidades`. Se inspeccionó con `SHOW CREATE TABLE medicos` para identificar el nombre de la restricción y se eliminó con `ALTER TABLE medicos DROP FOREIGN KEY`.

**Tablas después:**
- citas
- medicos
- pacientes
