# Práctica 8 — Dashboard para Metabase


## 1. Total de Empleados por Departamento

![alt text](image.png)

**Gráfico:** barras verticales. Muestra el conteo de empleados por departamento (Tecnología 7, Marketing 4, Recursos Humanos 4, Finanzas 4, Gerencia 2).

```sql
SELECT d.nombre AS departamento, COUNT(e.id_empleado) AS total_empleados
FROM empleados e
JOIN departamentos d ON e.id_departamento = d.id_departamento
GROUP BY d.nombre
ORDER BY total_empleados DESC;
```

## 2. Salario Promedio por Departamento

![alt text](image-1.png)

**Gráfico:** barras horizontales. Promedio salarial por departamento (Gerencia ≈ 4,100 el más alto; RRHH ≈ 1,200 el más bajo).

```sql
SELECT d.nombre AS departamento, AVG(e.salario) AS salario_promedio
FROM empleados e
JOIN departamentos d ON e.id_departamento = d.id_departamento
GROUP BY d.nombre
ORDER BY salario_promedio DESC;
```

## 3. Empleados con Mayor Salario

![alt text](image-2.png)

**Gráfico:** barras verticales (top 10). Empleados ordenados por salario de mayor a menor (Fernando Gil ≈ 4,500 el más alto; Ana Torres el menor del top).

```sql
SELECT nombre, salario
FROM empleados
ORDER BY salario DESC
LIMIT 10;
```

## 4. Cantidad de Eventos de Auditoría

![alt text](image-3.png)

**Gráfico:** medidor (gauge / KPI). Total de eventos de auditoría registrados = 4 (rango 0–8).

```sql
SELECT COUNT(*) AS total_eventos
FROM auditoria;
```

## 5. Eventos de Auditoría por Usuario

![alt text](image-4.png)
**Gráfico:** barra de progreso / comparativa. `admin_dba` = 3 eventos; `root@localhost` = 33.33 % (1 evento).

```sql
SELECT usuario, COUNT(*) AS total_eventos
FROM auditoria
GROUP BY usuario
ORDER BY total_eventos DESC;
```

## 6. Últimos Eventos Registrados

![alt text](image-5.png)

**Gráfico:** tabla (usuario, acción, fecha_evento). Últimos INSERT de `root@localhost` y `admin_dba` el 12 de mayo de 2026.

```sql
SELECT usuario, accion, fecha_evento
FROM auditoria
ORDER BY fecha_evento DESC
LIMIT 10;
```

## 7. Distribución de Cargos

![alt text](image-6.png)

**Gráfico:** dona (donut/pastel). Total 21 empleados. Programador 14.29 %; Contador, Gerente, Asistente, Diseñadora, Técnico y Marketing 9.52 % c/u; Auditor, DBA, Supervisor, RRHH, Analista y Soporte 4.76 % c/u.

```sql
SELECT cargo, COUNT(*) AS total
FROM empleados
GROUP BY cargo
ORDER BY total DESC;
```

## 8. Total de Salarios por Departamento

![alt text](image-7.png)

**Gráfico:** línea. Suma de salarios por departamento (Tecnología ≈ 16,000 el más alto; Recursos Humanos el más bajo).

```sql
SELECT d.nombre AS departamento, SUM(e.salario) AS total_salarios
FROM empleados e
JOIN departamentos d ON e.id_departamento = d.id_departamento
GROUP BY d.nombre
ORDER BY total_salarios ASC;
```

## 9. Dashboard Ejecutivo General

![alt text](image-8.png)

**Vista combinada:** integra todas las preguntas anteriores (total y promedio de empleados/salarios por departamento, top de salarios, medidor de eventos de auditoría, eventos por usuario, últimos eventos, distribución de cargos y total de salarios) en un solo tablero ejecutivo en Metabase.