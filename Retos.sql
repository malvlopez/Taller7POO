
SELECT * FROM Estudiantes WHERE apellido LIKE 'P%';

SELECT * FROM Cursos WHERE creditos BETWEEN 3 AND 5;

SELECT * FROM Estudiantes WHERE nombre = 'Juan' OR apellido = 'González';

SELECT * FROM Estudiantes WHERE email IS NULL;

SELECT * FROM Cursos ORDER BY creditos DESC;

UPDATE Cursos SET descripcion = 'Fundamentos de cálculo y álgebra lineal para la tecnología'
WHERE titulo = 'Matemáticas';

SELECT * FROM Cursos where titulo = 'Matemáticas';


DELETE FROM Inscripciones WHERE estudiante_id =
 (SELECT id FROM Estudiantes WHERE nombre = 'María' AND apellido = 'González')
AND curso_id = 
( SELECT id FROM Cursos WHERE titulo = 'Bases de Datos');

SELECT *
FROM Inscripciones
WHERE estudiante_id = (
    SELECT id FROM Estudiantes
    WHERE nombre = 'María' AND apellido = 'González'
)
AND curso_id = (
    SELECT id FROM Cursos
    WHERE titulo = 'Bases de Datos'
);

SELECT * FROM Cursos ORDER BY id DESC LIMIT 3;


SELECT * FROM Estudiantes WHERE nombre = 'Juan' AND apellido = 'Pérez';