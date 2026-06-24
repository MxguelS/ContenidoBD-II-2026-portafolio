use clinica_db;

-- # 8. Insertar una nueva cita para el paciente 1 con el medico 2
INSERT INTO citas (id_paciente, id_medico, fecha)
VALUES (1, 2, '2026-02-21');

SELECT * FROM citas;
