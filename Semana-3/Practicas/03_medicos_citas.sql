use clinica_db;

-- # 3. Mostrar todos los medicos y la cantidad de citas que tienen
SELECT p.nombre, c.id_cita,
       c.fecha
FROM medicos p
JOIN citas c ON
  c.id_medico = p.id_medico;
