use clinica_db;

-- #Mostrar el nombre del paciente, medico y fecha de la cita
SELECT p.nombre AS paciente,
       m.nombre AS medico,
       c.fecha
FROM citas c
JOIN pacientes p ON c.id_paciente = p.id_paciente
JOIN medicos m ON c.id_medico = m.id_medico;
