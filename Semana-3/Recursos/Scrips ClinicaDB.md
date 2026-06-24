CREATE DATABASE clinica_db;
USE clinica_db;
-- crear tablas

CREATE TABLE especialidades (
    id_especialidad INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50)
);

CREATE TABLE medicos (
    id_medico INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    id_especialidad INT,
    FOREIGN KEY (id_especialidad) REFERENCES especialidades(id_especialidad)
);

CREATE TABLE pacientes (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    edad INT
);

CREATE TABLE citas (
    id_cita INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT,
    id_medico INT,
    fecha DATE,
    FOREIGN KEY (id_paciente) REFERENCES pacientes(id_paciente),
    FOREIGN KEY (id_medico) REFERENCES medicos(id_medico)
);

-- insertar datos
INSERT INTO especialidades (nombre) VALUES
('Cardiología'),
('Pediatría'),
('Dermatología'),
('Neurología');

INSERT INTO medicos (nombre, id_especialidad) VALUES
('Dr. López', 1),
('Dra. Martínez', 2),
('Dr. Gómez', 3),
('Dra. Sánchez', 4);

INSERT INTO pacientes (nombre, edad) VALUES
('Juan Pérez', 30),
('Ana Torres', 25),
('Luis Castillo', 40),
('María López', 35),
('Carlos Ruiz', 28);

INSERT INTO citas (id_paciente, id_medico, fecha) VALUES
(1,1,'2026-02-01'),
(2,2,'2026-02-02'),
(3,3,'2026-02-03'),
(4,4,'2026-02-04'),
(5,1,'2026-02-05'),
(1,2,'2026-02-06'),
(2,3,'2026-02-07'),
(3,4,'2026-02-08');


