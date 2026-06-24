use clinica_db;

-- # 10. Eliminar la tabla especialidades:
SHOW TABLES;

-- Intento inicial (genera error por FK en medicos):
-- DROP TABLE especialidades;
-- ERROR: Error Code: 1451. Cannot delete or update a parent row: a foreign key constraint fails

-- Inspeccion: ver cual FK referencia a especialidades
SHOW CREATE TABLE medicos;

-- Eliminar la FK de medicos para desvincular la tabla
ALTER TABLE medicos DROP FOREIGN KEY medicos_ibfk_1;

-- /*10. Eliminar la tabla especialidades:
--   ahora sin la FK quitar el atributo*/
DROP TABLE especialidades;

show tables;
