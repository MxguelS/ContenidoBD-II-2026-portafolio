use clinica_db;

-- # 6. Actualizar la edad del paciente con id 1 a 32 anos:

-- Antes del cambio:
select * from pacientes WHERE id_paciente = 1;

UPDATE pacientes
SET edad = 32
WHERE id_paciente = 1;

-- Despues de actualizar:
select * from pacientes WHERE id_paciente = 1;
