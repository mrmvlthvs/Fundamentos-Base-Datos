USE sma_control;

-- =========================================================================
-- 1. CICLO ESCOLAR Y TRIMESTRES (Basado en la boleta 2023-2024)
-- =========================================================================
INSERT INTO ciclo_escolar (nombre_ciclo, anio_inicio, anio_fin, fecha_inicio, fecha_fin)
VALUES ('2023-2024', 2023, 2024, '2023-08-28', '2024-07-16');

INSERT INTO trimestre (id_ciclo, nombre, fecha_inicio, fecha_fin) VALUES
(1, 'Trimestre I',   '2023-08-28', '2023-11-24'),
(1, 'Trimestre II',  '2023-11-27', '2024-03-15'),
(1, 'Trimestre III', '2024-03-18', '2024-07-16');

-- =========================================================================
-- 2. DOCENTES (24 registros ficticios; el #1 es la maestra de la boleta)
-- =========================================================================
INSERT INTO docente (num_empleado, nombre, apellido_paterno, apellido_materno, fecha_nacimiento, telefono, email) VALUES
('EMP-1001', 'Erika Ma. del Carmen', 'Andrade', 'Oliva', '1985-04-12', '4771002001', 'erika.andrade@sma.edu.mx'),
('EMP-1002', 'Carlos Alberto', 'Mendoza', 'Ríos', '1982-09-23', '4771002002', 'carlos.mendoza@sma.edu.mx'),
('EMP-1003', 'María Fernanda', 'Salazar', 'Vega', '1990-01-15', '4771002003', 'fernanda.salazar@sma.edu.mx'),
('EMP-1004', 'Jorge Luis', 'Castillo', 'Herrera', '1979-11-04', '4771002004', 'jorge.castillo@sma.edu.mx'),
('EMP-1005', 'Laura Patricia', 'Gómez', 'Sánchez', '1988-06-30', '4771002005', 'laura.gomez@sma.edu.mx'),
('EMP-1006', 'Roberto', 'Navarro', 'Ortega', '1984-03-19', '4771002006', 'roberto.navarro@sma.edu.mx'),
('EMP-1007', 'Ana Sofía', 'Delgado', 'Paredes', '1992-08-11', '4771002007', 'ana.delgado@sma.edu.mx'),
('EMP-1008', 'Miguel Ángel', 'Rojas', 'Cervantes', '1981-12-02', '4771002008', 'miguel.rojas@sma.edu.mx'),
('EMP-1009', 'Gabriela', 'Morales', 'Tovar', '1987-05-25', '4771002009', 'gabriela.morales@sma.edu.mx'),
('EMP-1010', 'Héctor Manuel', 'Silva', 'Aguirre', '1983-07-14', '4771002010', 'hector.silva@sma.edu.mx'),
('EMP-1011', 'Claudia Ivette', 'Reyes', 'Fuentes', '1989-10-09', '4771002011', 'claudia.reyes@sma.edu.mx'),
('EMP-1012', 'Fernando', 'Ortiz', 'Campos', '1986-02-28', '4771002012', 'fernando.ortiz@sma.edu.mx'),
('EMP-1013', 'Verónica', 'Guerrero', 'Molina', '1991-04-17', '4771002013', 'veronica.guerrero@sma.edu.mx'),
('EMP-1014', 'Alejandro', 'Vargas', 'Ibarra', '1980-08-21', '4771002014', 'alejandro.vargas@sma.edu.mx'),
('EMP-1015', 'Daniela', 'Cruz', 'Escobar', '1993-11-30', '4771002015', 'daniela.cruz@sma.edu.mx'),
('EMP-1016', 'Ricardo', 'Peña', 'Miranda', '1985-01-08', '4771002016', 'ricardo.pena@sma.edu.mx'),
('EMP-1017', 'Mónica', 'Serrano', 'Valdez', '1988-09-12', '4771002017', 'monica.serrano@sma.edu.mx'),
('EMP-1018', 'Eduardo', 'Ramos', 'Cortés', '1984-06-05', '4771002018', 'eduardo.ramos@sma.edu.mx'),
('EMP-1019', 'Silvia', 'Cárdenas', 'Luna', '1982-03-27', '4771002019', 'silvia.cardenas@sma.edu.mx'),
('EMP-1020', 'Oscar', 'Núñez', 'Galván', '1989-12-19', '4771002020', 'oscar.nunez@sma.edu.mx'),
('EMP-1021', 'Patricia', 'Mejía', 'Solís', '1990-07-03', '4771002021', 'patricia.mejia@sma.edu.mx'),
('EMP-1022', 'Arturo', 'Domínguez', 'Cano', '1983-10-16', '4771002022', 'arturo.dominguez@sma.edu.mx'),
('EMP-1023', 'Beatriz', 'Chávez', 'Ponce', '1987-02-11', '4771002023', 'beatriz.chavez@sma.edu.mx'),
('EMP-1024', 'Guillermo', 'Padilla', 'Trejo', '1981-05-29', '4771002024', 'guillermo.padilla@sma.edu.mx');

-- =========================================================================
-- 3. GRUPOS (24 grupos: 1° a 6°, Grupos A y B, Matutino y Vespertino)
-- =========================================================================
INSERT INTO grupo (id_ciclo, id_docente_titular, fase, grado, letra, turno) VALUES
(1,  1, 3, 1, 'A', 'Matutino'), (1,  2, 3, 1, 'B', 'Matutino'),
(1,  3, 3, 2, 'A', 'Matutino'), (1,  4, 3, 2, 'B', 'Matutino'),
(1,  5, 4, 3, 'A', 'Matutino'), (1,  6, 4, 3, 'B', 'Matutino'),
(1,  7, 4, 4, 'A', 'Matutino'), (1,  8, 4, 4, 'B', 'Matutino'),
(1,  9, 5, 5, 'A', 'Matutino'), (1, 10, 5, 5, 'B', 'Matutino'),
(1, 11, 5, 6, 'A', 'Matutino'), (1, 12, 5, 6, 'B', 'Matutino'),
(1, 13, 3, 1, 'A', 'Vespertino'), (1, 14, 3, 1, 'B', 'Vespertino'),
(1, 15, 3, 2, 'A', 'Vespertino'), (1, 16, 3, 2, 'B', 'Vespertino'),
(1, 17, 4, 3, 'A', 'Vespertino'), (1, 18, 4, 3, 'B', 'Vespertino'),
(1, 19, 4, 4, 'A', 'Vespertino'), (1, 20, 4, 4, 'B', 'Vespertino'),
(1, 21, 5, 5, 'A', 'Vespertino'), (1, 22, 5, 5, 'B', 'Vespertino'),
(1, 23, 5, 6, 'A', 'Vespertino'), (1, 24, 5, 6, 'B', 'Vespertino');

-- =========================================================================
-- 4. MATERIAS (4 Campos Formativos de la SEP x 6 grados = 24 materias)
-- =========================================================================
INSERT INTO materia (nombre, grado) VALUES
('Lenguajes', 1), ('Saberes y Pensamiento Científico', 1), ('Ética, Naturaleza y Sociedad', 1), ('De lo Humano a lo Comunitario', 1),
('Lenguajes', 2), ('Saberes y Pensamiento Científico', 2), ('Ética, Naturaleza y Sociedad', 2), ('De lo Humano a lo Comunitario', 2),
('Lenguajes', 3), ('Saberes y Pensamiento Científico', 3), ('Ética, Naturaleza y Sociedad', 3), ('De lo Humano a lo Comunitario', 3),
('Lenguajes', 4), ('Saberes y Pensamiento Científico', 4), ('Ética, Naturaleza y Sociedad', 4), ('De lo Humano a lo Comunitario', 4),
('Lenguajes', 5), ('Saberes y Pensamiento Científico', 5), ('Ética, Naturaleza y Sociedad', 5), ('De lo Humano a lo Comunitario', 5),
('Lenguajes', 6), ('Saberes y Pensamiento Científico', 6), ('Ética, Naturaleza y Sociedad', 6), ('De lo Humano a lo Comunitario', 6);

-- =========================================================================
-- 5. ASIGNACIONES (Vincula cada grupo con las 4 materias de su grado y su titular)
-- =========================================================================
INSERT INTO asignacion (id_grupo, id_materia, id_docente)
SELECT g.id_grupo, m.id_materia, g.id_docente_titular
FROM grupo g
JOIN materia m ON g.grado = m.grado;

-- =========================================================================
-- 6. CRITERIOS DE EVALUACIÓN (Exactos a la boleta, sumando 100% por materia)
-- =========================================================================
-- Se insertan para los 6 grados basándose en la estructura de la boleta
INSERT INTO criterio (id_materia, nombre, ponderacion)
SELECT id_materia, 'Examen', 25.00 FROM materia WHERE nombre = 'Lenguajes'
UNION ALL SELECT id_materia, 'Dictado', 25.00 FROM materia WHERE nombre = 'Lenguajes'
UNION ALL SELECT id_materia, 'Lectura', 25.00 FROM materia WHERE nombre = 'Lenguajes'
UNION ALL SELECT id_materia, 'Tareas', 25.00 FROM materia WHERE nombre = 'Lenguajes'

UNION ALL SELECT id_materia, 'Examen', 25.00 FROM materia WHERE nombre = 'Saberes y Pensamiento Científico'
UNION ALL SELECT id_materia, 'Sumas', 25.00 FROM materia WHERE nombre = 'Saberes y Pensamiento Científico'
UNION ALL SELECT id_materia, 'Serie numérica', 25.00 FROM materia WHERE nombre = 'Saberes y Pensamiento Científico'
UNION ALL SELECT id_materia, 'Identifica fig. geométricas', 25.00 FROM materia WHERE nombre = 'Saberes y Pensamiento Científico'

UNION ALL SELECT id_materia, 'Asistencia', 25.00 FROM materia WHERE nombre = 'Ética, Naturaleza y Sociedad'
UNION ALL SELECT id_materia, 'Desempeño', 25.00 FROM materia WHERE nombre = 'Ética, Naturaleza y Sociedad'
UNION ALL SELECT id_materia, 'Tareas', 25.00 FROM materia WHERE nombre = 'Ética, Naturaleza y Sociedad'
UNION ALL SELECT id_materia, 'Trabajos', 25.00 FROM materia WHERE nombre = 'Ética, Naturaleza y Sociedad'

UNION ALL SELECT id_materia, 'Educación física', 35.00 FROM materia WHERE nombre = 'De lo Humano a lo Comunitario'
UNION ALL SELECT id_materia, 'Desempeño', 35.00 FROM materia WHERE nombre = 'De lo Humano a lo Comunitario'
UNION ALL SELECT id_materia, 'Educación artística', 30.00 FROM materia WHERE nombre = 'De lo Humano a lo Comunitario';

-- =========================================================================
-- 7. PROCEDIMIENTO TEMPORAL PARA GENERAR 100 ALUMNOS, TUTORES Y CALIFICACIONES
-- =========================================================================
DELIMITER $$

CREATE PROCEDURE sp_poblar_sma()
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE v_nombre VARCHAR(50);
    DECLARE v_ap_pat VARCHAR(50);
    DECLARE v_ap_mat VARCHAR(50);
    DECLARE v_sexo CHAR(1);
    DECLARE v_grupo INT;
    DECLARE v_grado INT;
    DECLARE v_anio_nac INT;
    DECLARE v_fecha_nac DATE;
    DECLARE v_curp VARCHAR(18);
    DECLARE v_mat VARCHAR(20);
    DECLARE v_dom VARCHAR(200);
    DECLARE v_id_alumno INT;
    DECLARE v_id_tutor INT;
    DECLARE v_id_inscripcion INT;

    -- Alumno #1: El alumno real de la boleta de ejemplo (1° A)
    INSERT INTO alumno (curp, matricula, nombre, apellido_paterno, apellido_materno, fecha_nacimiento, sexo, domicilio, fecha_ingreso)
    VALUES ('MARL170515HGTNDR01', '20230001', 'Leonel Mateo', 'Martínez', 'Rodríguez', '2017-05-15', 'M', 'Calle María Conesa #121, Col. Los Olivos, León, Gto.', '2023-08-28');
    
    INSERT INTO tutor (nombre, apellido_paterno, apellido_materno, correo, domicilio)
    VALUES ('Mariana', 'Rodríguez', 'Pérez', 'mariana.rodriguez@ejemplo.com', 'Calle María Conesa #121, Col. Los Olivos, León, Gto.');
    
    INSERT INTO tutela (id_alumno, id_tutor, parentesco, contacto_emergencia) VALUES (1, 1, 'Madre', TRUE);
    INSERT INTO telefono_tutor (id_tutor, numero, tipo) VALUES (1, '4771234501', 'Celular'), (1, '4777112201', 'Casa');
    INSERT INTO inscripcion (id_alumno, id_grupo, fecha_inscripcion, estatus) VALUES (1, 1, '2023-08-28', 'Activo');

    -- Calificaciones exactas de Leonel Mateo (Trimestre II = id_trimestre 2)
    INSERT INTO calificacion (id_inscripcion, id_criterio, id_trimestre, id_docente, calificacion, fecha_captura) VALUES
    (1,  1, 2, 1, 5.00, '2024-03-14'), (1,  2, 2, 1, 8.00, '2024-03-14'), (1,  3, 2, 1, 8.00, '2024-03-14'), (1,  4, 2, 1, 8.00, '2024-03-14'),
    (1,  5, 2, 1, 5.00, '2024-03-14'), (1,  6, 2, 1, 8.00, '2024-03-14'), (1,  7, 2, 1, 8.00, '2024-03-14'), (1,  8, 2, 1, 8.00, '2024-03-14'),
    (1,  9, 2, 1, 9.00, '2024-03-14'), (1, 10, 2, 1, 9.00, '2024-03-14'), (1, 11, 2, 1, 8.00, '2024-03-14'), (1, 12, 2, 1, 8.00, '2024-03-14'),
    (1, 13, 2, 1, 9.00, '2024-03-14'), (1, 14, 2, 1, 9.00, '2024-03-14'), (1, 15, 2, 1, 8.00, '2024-03-14');

    INSERT INTO observacion_trimestre (id_inscripcion, id_materia, id_trimestre, comentario, inasistencias) VALUES
    (1, 1, 2, 'Establecer correspondencias entre la oralidad y la escritura y luego interpretar textos con seres imaginarios.', 2),
    (1, 2, 2, 'Identificar y representar secuencias numéricas hasta 100 y registrar cambios temporales en características físicas o actividades.', 2),
    (1, 3, 2, 'Participar en actividades que promuevan la convivencia pacífica y el trabajo en equipo.', 2),
    (1, 4, 2, 'Realizar juegos y actividades para explorar la orientación espacial y el tiempo.', 2);

    -- Ciclo para generar alumnos del 2 al 100
    SET i = 2;
    WHILE i <= 100 DO
        SET v_sexo = IF(i % 2 = 0, 'F', 'M');
        SET v_nombre = IF(v_sexo = 'F',
            ELT(1 + (i % 15), 'Sofía', 'Valentina', 'Regina', 'Camila', 'Valeria', 'Ximena', 'María José', 'Victoria', 'Renata', 'Natalia', 'Isabella', 'Romina', 'Mariana', 'Daniela', 'Lucía'),
            ELT(1 + (i % 15), 'Santiago', 'Mateo', 'Sebastián', 'Leonardo', 'Matías', 'Emiliano', 'Diego', 'Daniel', 'Gael', 'Alejandro', 'Nicolás', 'Samuel', 'Iker', 'Ángel', 'Adrián')
        );
        SET v_ap_pat = ELT(1 + (i % 15), 'Hernández', 'García', 'Martínez', 'López', 'González', 'Pérez', 'Rodríguez', 'Sánchez', 'Ramírez', 'Cruz', 'Flores', 'Gómez', 'Morales', 'Vázquez', 'Reyes');
        SET v_ap_mat = ELT(1 + ((i * 3) % 15), 'Jiménez', 'Torres', 'Díaz', 'Gutiérrez', 'Ruiz', 'Mendoza', 'Aguilar', 'Ortiz', 'Moreno', 'Castillo', 'Romero', 'Álvarez', 'Méndez', 'Chávez', 'Rivera');
        
        SET v_grupo = 1 + ((i - 1) % 24);
        SELECT grado INTO v_grado FROM grupo WHERE id_grupo = v_grupo;
        
        SET v_anio_nac = 2018 - v_grado;
        SET v_fecha_nac = DATE_ADD(CONCAT(v_anio_nac, '-01-01'), INTERVAL (i * 3) % 360 DAY);
        SET v_curp = CONCAT(UPPER(LEFT(v_ap_pat, 2)), UPPER(LEFT(v_ap_mat, 1)), UPPER(LEFT(v_nombre, 1)), DATE_FORMAT(v_fecha_nac, '%y%m%d'), IF(v_sexo='M','H','M'), 'GT', UPPER(SUBSTRING(v_ap_pat, 3, 1)), UPPER(SUBSTRING(v_ap_mat, 2, 1)), UPPER(SUBSTRING(v_nombre, 2, 1)), LPAD(i, 2, '0'));
        SET v_mat = CONCAT('2023', LPAD(i, 4, '0'));
        SET v_dom = CONCAT('Calle ', ELT(1 + (i % 10), 'Hidalgo', 'Morelos', 'Juárez', 'Allende', 'Madero', 'Zaragoza', 'Reforma', 'Independencia', 'Pino Suárez', 'Guerrero'), ' #', (100 + i), ', Col. Centro, León, Gto.');

        INSERT INTO alumno (curp, matricula, nombre, apellido_paterno, apellido_materno, fecha_nacimiento, sexo, domicilio, fecha_ingreso)
        VALUES (v_curp, v_mat, v_nombre, v_ap_pat, v_ap_mat, v_fecha_nac, v_sexo, v_dom, '2023-08-28');
        SET v_id_alumno = LAST_INSERT_ID();

        -- Crear 1 Tutor por alumno (100 tutores en total)
        INSERT INTO tutor (nombre, apellido_paterno, apellido_materno, correo, domicilio)
        VALUES (
            ELT(1 + (i % 12), 'Carmen', 'José', 'Patricia', 'Luis', 'Rosa', 'Antonio', 'Teresa', 'Francisco', 'Guadalupe', 'Manuel', 'Alicia', 'Pedro'),
            v_ap_pat,
            ELT(1 + (i % 10), 'Solís', 'Nava', 'Cano', 'Vega', 'Luna', 'Ríos', 'Ponce', 'Tovar', 'Lara', 'Soto'),
            CONCAT('tutor', i, '@correo.com'),
            v_dom
        );
        SET v_id_tutor = LAST_INSERT_ID();

        INSERT INTO tutela (id_alumno, id_tutor, parentesco, contacto_emergencia)
        VALUES (v_id_alumno, v_id_tutor, IF(i % 3 = 0, 'Padre', 'Madre'), TRUE);

        INSERT INTO telefono_tutor (id_tutor, numero, tipo)
        VALUES (v_id_tutor, CONCAT('477', LPAD(2000000 + i, 7, '0')), 'Celular');

        INSERT INTO inscripcion (id_alumno, id_grupo, fecha_inscripcion, estatus)
        VALUES (v_id_alumno, v_grupo, '2023-08-28', 'Activo');
        SET v_id_inscripcion = LAST_INSERT_ID();

        -- Calificaciones aleatorias (entre 6.0 y 10.0) para Trimestre II
        INSERT INTO calificacion (id_inscripcion, id_criterio, id_trimestre, id_docente, calificacion, fecha_captura)
        SELECT v_id_inscripcion, c.id_criterio, 2, g.id_docente_titular, ROUND(6 + (RAND() * 4), 1), '2024-03-14'
        FROM criterio c
        JOIN materia m ON c.id_materia = m.id_materia
        JOIN grupo g ON g.id_grupo = v_grupo
        WHERE m.grado = g.grado;

        -- Observaciones e inasistencias por campo formativo
        INSERT INTO observacion_trimestre (id_inscripcion, id_materia, id_trimestre, comentario, inasistencias)
        SELECT v_id_inscripcion, m.id_materia, 2, 'Desempeño satisfactorio acorde a los aprendizajes esperados del periodo.', FLOOR(RAND() * 5)
        FROM materia m
        WHERE m.grado = v_grado;

        SET i = i + 1;
    END WHILE;
END$$

DELIMITER ;

-- Ejecutar y eliminar el procedimiento temporal
CALL sp_poblar_sma();
DROP PROCEDURE sp_poblar_sma;

-- =========================================================================
-- 8. CUENTAS DE ACCESO (1 Admin, 24 Docentes, 100 Tutores = 125 cuentas)
-- =========================================================================
INSERT INTO cuenta_acceso (usuario, contrasena, perfil, id_docente, id_tutor, estado)
VALUES ('admin.sma', SHA2('Admin2026*', 256), 'ADMIN', NULL, NULL, 'Activo');

INSERT INTO cuenta_acceso (usuario, contrasena, perfil, id_docente, id_tutor, estado)
SELECT LOWER(num_empleado), SHA2(CONCAT('Doc_', num_empleado), 256), 'DOCENTE', id_docente, NULL, 'Activo'
FROM docente;

INSERT INTO cuenta_acceso (usuario, contrasena, perfil, id_docente, id_tutor, estado)
SELECT CONCAT('tutor_', id_tutor), SHA2(CONCAT('Tut_', id_tutor), 256), 'TUTOR', NULL, id_tutor, 'Activo'
FROM tutor;