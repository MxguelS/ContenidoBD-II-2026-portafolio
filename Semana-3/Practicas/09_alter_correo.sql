use clinica_db;

-- # 9. Agregar columna correo a la tabla pacientes
ALTER TABLE pacientes
ADD correo VARCHAR(50);

SELECT * FROM pacientes;
