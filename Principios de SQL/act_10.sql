-- Marlene Ines Moreno Velazquez
-- Fundamentos de Base de Datos
USE escuela;

-- 1. Mostrar todos los alumnos registrados.
SELECT * FROM alumno; -- Selecciona todos los campos de alumno

-- 2. Mostrar unicamente el nombre de los alumnos
SELECT Nombre FROM alumno; -- Selecciona solo el nombre de alumno

-- 3. Buscar al alumno con matricula 102
SELECT * FROM alumno -- Selecciona todos los campos de alumno
WHERE matricula = 102; -- Filtra los resultados para mostrar solo el alumno con matricula 102

SELECT Nombre FROM alumno -- version alternativa 
WHERE matricula = 102;

-- 4. Mostrar las calificaciones mayores o iguales a 90
SELECT * FROM inscripcion -- Selecciona todos los campos de inscripcion
WHERE calificacion >= 90; -- Filtra los resultados para mostrar solo las calificaciones mayores o iguales a 90

-- 5. Buscar las calificaciones que esten entre 80 y 95
SELECT * FROM inscripcion -- Selecciona todos los campos de inscripcion
WHERE calificacion BETWEEN 80 AND 95; -- Filtra los resultados para mostrar solo las calificaciones entre 80 y 95

-- 6. Mostrar los alumnos cuyo nombre comience con la letra P
SELECT * FROM alumno -- Selecciona todos los campos de alumno
WHERE Nombre LIKE 'P%'; -- Filtra los resultados para mostrar solo los alumnos cuyo nombre comience con la letra P

-- 7. Ordenar los alumnos alfabeticamente por nombre
SELECT * FROM alumno -- Selecciona todos los campos de alumno
ORDER BY Nombre; -- Ordena los resultados alfabeticamente por nombre

-- 8. Cambiar el nombre del alumno con matriula 103 a Pedro Ramirez
UPDATE alumno 
SET Nombre = 'Pedro Ramirez' -- Cambia el nombre del alumno a Pedro Ramirez
WHERE Matricula = 103; -- Filtra los resultados para cambiar el nombre del alumno con matricula 103

-- 9. Mostrar el nombre de cada alumno junto con la materia que cursa
SELECT alumno.Nombre, materia.Nombre_Materia FROM inscripcion -- Selecciona el nombre del alumno y el nombre de la materia de inscripcion
INNER JOIN alumno ON inscripcion.matricula = alumno.matricula -- Une la tabla inscripcion con la tabla alumno usando la matricula como clave foranea    
INNER JOIN materia ON inscripcion.ID_Materia = materia.ID_Materia; -- Une la tabla inscripcion con la tabla materia usando el ID_Materia como clave foranea

-- 10. Mostrar el nombre del alumno, la materia, el profesor y la calificacion obtenida
SELECT alumno.Nombre, materia.Nombre_Materia, profesor.Nombre_Profesor -- Selecciona el nombre del alumno, el nombre de la materia, el nombre del profesor y la calificacion de inscripcion
FROM inscripcion
INNER JOIN alumno ON inscripcion.matricula = alumno.matricula -- Une la tabla inscripcion con la tabla alumno usando la matricula como clave foranea
INNER JOIN materia ON inscripcion.ID_Materia = materia.ID_Materia -- Une la tabla inscripcion con la tabla materia usando el ID_Materia como clave foranea
INNER JOIN profesor ON materia.ID_Profesor = profesor.ID_Profesor; -- Une la tabla materia con la tabla profesor usando el ID_Profesor como clave foranea

-- 11. Calcular el promedio general de las calificaciones
SELECT AVG(calificacion) AS Promedio_General_Calificacion -- Calcula el promedio de las calificaciones de inscripcion
FROM inscripcion;

-- 12. Mostrar la calificacion mas alta y la mas baja
SELECT MAX(calificacion) AS Calificacion_Max, MIN(calificacion) AS Calificacion_Min -- Muestra la calificacion mas alta y la mas baja de inscripcion
FROM inscripcion;

-- 13. Contar cuantos alumnos estan registrados
SELECT COUNT(*) AS Total_Alumnos FROM alumno; -- Cuenta el total de alumnos registrados en la tabla alumno

-- 14. Mostrar el promedio de calificaciones por materia
SELECT ID_Materia, AVG(calificacion) AS Promedio -- Calcula el promedio de calificaciones por materia de inscripcion
FROM inscripcion GROUP BY ID_Materia;

SELECT materia.Nombre_Materia, AVG(inscripcion.calificacion) AS Promedio -- Calcula el promedio de calificaciones por materia de inscripcion y muestra el nombre de la materia
FROM inscripcion
INNER JOIN materia ON inscripcion.ID_Materia = materia.ID_Materia -- Une la tabla inscripcion con la tabla materia usando el ID_Materia como clave foranea
GROUP BY materia.Nombre_Materia;

-- 15. Mostrar unicamente las materias cuyo promedio sea mayor o igual a 90
SELECT ID_Materia, AVG(calificacion) AS Promedio -- Calcula el promedio de calificaciones por materia de inscripcion y muestra solo las materias cuyo promedio sea mayor o igual a 90
FROM inscripcion
GROUP BY ID_Materia
HAVING AVG(calificacion) >= 90; -- Filtra los resultados para mostrar solo las materias cuyo promedio sea mayor o igual a 90
