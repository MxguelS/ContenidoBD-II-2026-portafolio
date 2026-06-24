use clinica_db;
show tables;
-- 1. inner join
SELECT p.nombre AS paciente, m.nombre AS medico, c.fecha
FROM citas c
INNER JOIN pacientes p ON c.id_paciente = p.id_paciente
INNER JOIN medicos m ON c.id_medico = m.id_medico;
-- join con 3 tablas
SELECT p.nombre AS paciente,
 m.nombre AS medico,
 e.nombre AS especialidad,
 c.fecha
FROM citas c
INNER JOIN pacientes p ON c.id_paciente = p.id_paciente
INNER JOIN medicos m ON c.id_medico = m.id_medico
INNER JOIN especialidades e ON m.id_especialidad = e.id_especialidad;
-- leJ join
SELECT p.nombre AS paciente, c.fecha
FROM pacientes p
LEFT JOIN citas c ON p.id_paciente = c.id_paciente;
-- right join
SELECT m.nombre AS medico, c.fecha
FROM citas c
RIGHT JOIN medicos m ON c.id_medico = m.id_medico;
-- join con condición
SELECT p.nombre, c.fecha
FROM citas c
INNER JOIN pacientes p ON c.id_paciente = p.id_paciente
WHERE p.nombre = 'Juan Pérez';
-- join con agregación
SELECT m.nombre AS medico, COUNT(c.id_cita) AS total_citas
FROM medicos m
LEFT JOIN citas c ON m.id_medico = c.id_medico
GROUP BY m.nombre;
-- join con mulYples condiciones
SELECT p.nombre, m.nombre, c.fecha
FROM citas c
INNER JOIN pacientes p ON c.id_paciente = p.id_paciente
INNER JOIN medicos m ON c.id_medico = m.id_medico
WHERE c.fecha >= '2026-02-05';
-- self join
SELECT m1.nombre AS medico1, m2.nombre AS medico2
FROM medicos m1
JOIN medicos m2 ON m1.id_especialidad = m2.id_especialidad
WHERE m1.id_medico <> m2.id_medico;