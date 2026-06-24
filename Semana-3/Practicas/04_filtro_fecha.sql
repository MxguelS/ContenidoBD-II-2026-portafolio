use clinica_db;

-- # 4. Mostrar pacientes que tienen citas despues del 5 de Febrero de 2026:
SELECT DISTINCT p.id_paciente, p.nombre, p.edad, c.fecha
FROM citas c
JOIN pacientes p ON p.id_paciente = c.id_paciente
WHERE c.fecha > '2026-02-05';
