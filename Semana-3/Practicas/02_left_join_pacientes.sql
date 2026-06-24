use clinica_db;

-- # 2. Mostrar todos los pacientes, aunque no tengan citas
SELECT p.nombre, c.id_cita,
       c.fecha
FROM pacientes p
LEFT JOIN citas c ON
  c.id_paciente = p.id_paciente;
