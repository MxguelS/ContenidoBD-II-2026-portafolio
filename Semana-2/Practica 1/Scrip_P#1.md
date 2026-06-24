-- Tabla Paciente
CREATE TABLE Paciente (
    idPaciente INT PRIMARY KEY,
    nombre VARCHAR(45),
    edad INT,
    Apellido VARCHAR(45)
);

-- Tabla Médicos
CREATE TABLE Médicos (
    idMedicos INT PRIMARY KEY,
    nombre VARCHAR(45),
    Especialidad VARCHAR(45)
);

-- Tabla Consulta
CREATE TABLE Consulta (
    idConsulta INT PRIMARY KEY,
    Fecha DATETIME,
    Diagnóstico TEXT,
    idMedicos INT,
    idPaciente INT,
    FOREIGN KEY (idMedicos) REFERENCES Médicos(idMedicos),
    FOREIGN KEY (idPaciente) REFERENCES Paciente(idPaciente)
);

-- Índices para optimizar las búsquedas por las claves foráneas
CREATE INDEX idx_consulta_idMedicos ON Consulta(idMedicos);
CREATE INDEX idx_consulta_idPaciente ON Consulta(idPaciente);