use clinica_db;

-- # 7. Eliminar un paciente con id 2 :

-- Intento inicial (genera error por FK):
-- DELETE FROM pacientes WHERE id_paciente = 2;
-- ERROR: Error Code: 1451. Cannot delete or update a parent row:
-- a foreign key constraint fails ('clinica_db'.'citas',
-- CONSTRAINT 'fk_id_paciente' FOREIGN KEY ('id_paciente')
-- REFERENCES 'pacientes' ('id_paciente'))

-- Correccion: eliminar primero la cita relacionada
-- #Eliminar un paciente con id 2 + correccion de error :
DELETE FROM citas
WHERE id_paciente = 2;

DELETE FROM pacientes
WHERE id_paciente = 2;

select * from pacientes;
