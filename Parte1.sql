/*/Crear Tablas/*/
CREATE TABLE Estudiantes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Cursos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(100) NOT NULL UNIQUE,
    descripcion TEXT,
    creditos INT
);

CREATE TABLE Inscripciones (
    id INT PRIMARY KEY AUTO_INCREMENT,
    estudiante_id INT NOT NULL,
    curso_id INT NOT NULL,
    fecha_inscripcion DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (estudiante_id) REFERENCES Estudiantes(id) ON DELETE CASCADE,
    FOREIGN KEY (curso_id) REFERENCES Cursos(id) ON DELETE CASCADE,
    UNIQUE (estudiante_id, curso_id)
);

DESCRIBE Estudiantes;
DESCRIBE Cursos;
DESCRIBE Inscripciones;

/*/Inserts de ejemplos/*/
INSERT INTO Estudiantes (nombre, apellido, email) VALUES
('Juan', 'Pérez', 'juan.perez@email.com'),
('María', 'González', 'maria.gonzalez@email.com'),
('Carlos', 'Mendoza', 'carlos.mendoza@email.com');


INSERT INTO Cursos (titulo, descripcion, creditos) VALUES
('Bases de Datos', 'Introducción a bases de datos relacionales', 5),
('Programación I', 'Fundamentos de programación', 4),
('Matemáticas', 'Álgebra básica', 3);


INSERT INTO Inscripciones (estudiante_id, curso_id) VALUES
(1, 1),
(1, 2),
(2, 1),
(3, 3);

/*/Consultas de los inserts/*/
SELECT * FROM ESTUDIANTES;
SELECT * FROM Cursos;
SELECT * FROM Inscripciones;




/*/Parte 3/*/

/*/Insertar en Tablas/*/
INSERT INTO Estudiantes (nombre, apellido, email) VALUES
('Ana', 'López', 'ana.lopez@dominio.org'), -- Caso para LIKE '%@dominio.org'
('David', 'Martínez', 'david.m@dominio.org'),
('Eva', 'Sánchez', 'eva.sanchez@test.com'),
('Felipe', 'Torres', NULL), 
('Jorge', 'Jiménez', 'jorge.j@academia.edu'); 

INSERT INTO Cursos (titulo, descripcion, creditos) VALUES
('SQL Avanzado', 'Tópicos avanzados de optimización de consultas SQL', 3), 
('Introducción a Python', 'Fundamentos de programación en Python', 7), 
('Diseño Gráfico', 'Principios básicos de diseño digital', 2), 
('Estadística Aplicada', 'Análisis de datos y modelos estadísticos', 4); 

INSERT INTO Inscripciones (estudiante_id, curso_id) VALUES
(4, 1), 
(4, 4), 
(5, 5), 
(5, 6), 
(6, 4), 
(6, 7), 
(7, 3), 
(8, 2); 


/*/ Consultas /*/

SELECT * FROM Estudiantes WHERE apellido LIKE 'M%';

SELECT * FROM Estudiantes WHERE nombre LIKE '%an%';

SELECT * FROM Estudiantes WHERE email LIKE '%@dominio.org';

SELECT * FROM Cursos WHERE titulo LIKE '%SQL%';


SELECT * FROM Estudiantes WHERE id IN (1, 3, 5);

SELECT * FROM Cursos WHERE creditos IN (4, 5, 7);

SELECT * FROM Cursos WHERE creditos BETWEEN 3 AND 5;

SELECT * FROM Inscripciones WHERE fecha_inscripcion
BETWEEN '2025-10-21 00:00:00' AND '2025-12-18 23:59:59';

/*/Valores Null/*/

SELECT * FROM Estudiantes WHERE email IS NULL;

SELECT * FROM Estudiantes WHERE email IS NOT NULL;


/*/Order By/*/

SELECT * FROM Estudiantes ORDER BY apellido ASC;

SELECT * FROM Cursos ORDER BY creditos DESC;

SELECT * FROM Estudiantes ORDER BY nombre ASC, apellido ASC;


/*/Update/*/
SET SQL_SAFE_UPDATES = 0;
UPDATE Estudiantes SET email = 'juan.perez.nuevo@email.com' 
WHERE nombre = 'Juan' AND apellido = 'Pérez';
select * from Estudiantes where nombre = "Juan" and apellido = "Pérez";


UPDATE Cursos SET creditos = creditos + 1 WHERE titulo = 'SQL Avanzado';
SELECT * FROM Cursos WHERE titulo = 'SQL Avanzado';


/*/Delete/*/

DELETE FROM Estudiantes WHERE nombre = 'Felipe' AND apellido = 'Torres';
SELECT * FROM Estudiantes WHERE nombre = 'Felipe' AND apellido = 'Torres';



select * from Cursos;
DELETE FROM Inscripciones WHERE curso_id = 6 ;
select * from Inscripciones where curso_id = 6;

/*/Limites /*/
SELECT * FROM Estudiantes ORDER BY id ASC LIMIT 3;

SELECT * FROM Cursos ORDER BY creditos DESC LIMIT 2;