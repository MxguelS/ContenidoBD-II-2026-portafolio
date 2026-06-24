-- Tabla Estudiantes
CREATE TABLE Estudiantes (
    idEstudiantes INT PRIMARY KEY,
    nombre VARCHAR(45),
    apellido VARCHAR(45),
    correo VARCHAR(45)
);

-- Tabla Curso
CREATE TABLE Curso (
    idCurso INT PRIMARY KEY,
    nombre_curso VARCHAR(45),
    duracion INT
);

-- Tabla Inscripción
CREATE TABLE Inscripcion (
    idInscripcion INT PRIMARY KEY,
    idEstudiantes INT,
    idCurso INT,
    fecha_inscripcion DATE,
    FOREIGN KEY (idEstudiantes) REFERENCES Estudiantes(idEstudiantes),
    FOREIGN KEY (idCurso) REFERENCES Curso(idCurso)
);

-- Índices para mejorar el rendimiento de las joins y búsquedas
CREATE INDEX idx_inscripcion_estudiante ON Inscripcion(idEstudiantes);
CREATE INDEX idx_inscripcion_curso ON Inscripcion(idCurso);