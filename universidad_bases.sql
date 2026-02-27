create table profesores(
id int auto_increment primary key,
nombre varchar(100) not null,
email varchar(100),
especialidad varchar(100)
);


CREATE TABLE materias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    creditos INT,
    profesor_id INT,
    FOREIGN KEY (profesor_id) REFERENCES profesores(id)
);


INSERT INTO profesores (nombre, email, especialidad) VALUES
('Carlos Ramírez', 'carlos@uni.edu', 'Matemáticas'),
('Laura Gómez', 'laura@uni.edu', 'Programación'),
('Andrés Torres', 'andres@uni.edu', 'Bases de Datos'),
('María López', 'maria@uni.edu', 'Redes'),
('Juan Herrera', 'juan@uni.edu', 'Ingeniería de Software');


INSERT INTO materias (nombre, creditos, profesor_id) VALUES
('Cálculo I', 4, 1),
('Programación Básica', 3, 2),
('MySQL Avanzado', 3, 3),
('Redes de Computadores', 4, 4),
('Ingeniería de Requisitos', 3, 5);
