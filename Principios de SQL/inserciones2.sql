-- INSERCIONES

--  PROFESORES  (7)

INSERT INTO PROFESOR (ID_Profesor, Nombre_Profesor, Departamento) VALUES
    (4, 'Hernández', 'Sistemas'),
    (5, 'Ramírez',   'Matemáticas'),
    (6, 'Torres',    'Informática'),
    (7, 'Sandoval',  'Industrial');

--  MATERIAS  (8)

INSERT INTO MATERIA (ID_Materia, Nombre_Materia, ID_Profesor) VALUES
    (10, 'Bases de Datos',          1),
    (20, 'Programación',            2),
    (30, 'Redes',                   3),
    (40, 'Sistemas Operativos',     4),
    (50, 'Matemáticas Discretas',   5),
    (60, 'Estructura de Datos',     1),
    (70, 'Ingeniería de Software',  6),
    (80, 'Taller de Investigación', NULL);

--  ALUMNOS  (15)

INSERT INTO ALUMNO (Matricula, Nombre, FechaNacimiento) VALUES

    (108, 'Sofía',     '2004-09-07'),
    (109, 'Diego',     '2003-06-25'),
    (110, 'Paola',     '2005-01-14'),
    (111, 'Ricardo',   '2004-10-30'),
    (112, 'Fernanda',  '2005-04-22'),
    (113, 'Alejandro', '2003-11-05'),
    (114, 'Mónica',    '2006-03-08'),
    (115, 'Javier',    '2004-08-16');


--  INSCRIPCIONES  (41)

INSERT INTO INSCRIPCION (Matricula, ID_Materia, Calificacion) VALUES
    
    (105, 10, 98), (105, 50, 91), (105, 70, 85),
    (106, 20, 72), (106, 30, 90), (106, 40, 80),
    (107, 10, 94), (107, 50, 89), (107, 60, 95),
    (108, 20, 86), (108, 30, 99), (108, 70, 88),
    (109, 10, 82), (109, 40, 68), (109, 50, 77),
    (110, 20, 81), (110, 30, 94), (110, 60, 91),
    (111, 10, 90), (111, 40, 85), (111, 70, 76),
    (112, 30, 92), (112, 50, 93), (112, 60, 87),
    (113, 20, 89), (113, 40, 79), (113, 70, 83),
    (114, 10, 98),
    (114, 50, 96);