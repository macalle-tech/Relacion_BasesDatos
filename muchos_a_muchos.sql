CREATE TABLE estudiantes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    semestre INT
);

CREATE TABLE estudiante_materia (
    estudiante_id INT,
    materia_id INT,
    PRIMARY KEY (estudiante_id, materia_id),
    FOREIGN KEY (estudiante_id) REFERENCES estudiantes(id),
    FOREIGN KEY (materia_id) REFERENCES materias(id)
);


INSERT INTO estudiantes (nombre, email, semestre) VALUES
('Ana Martínez', 'ana@uni.edu', 2),
('Pedro Sánchez', 'pedro@uni.edu', 3),
('Sofía Reyes', 'sofia@uni.edu', 1),
('Luis Vargas', 'luis@uni.edu', 4),
('Camila Díaz', 'camila@uni.edu', 2);

INSERT INTO estudiante_materia (estudiante_id, materia_id) VALUES
(1, 1), (1, 2),
(2, 3), (2, 4),
(3, 1), (3, 5),
(4, 2), (4, 3),
(5, 4), (5, 5);
