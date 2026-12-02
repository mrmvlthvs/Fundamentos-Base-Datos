USE SMA_Control;
SHOW DATABASES;
-- DATOS INICIALES DE PRUEBA (Caso Boleta Primaria Valentín Gómez Farías)
INSERT INTO ciclo_escolar VALUES (1, '2023-2024', 2023, 2024, '2023-08-28', '2024-07-16');
INSERT INTO trimestre VALUES (2, 1, 'Trimestre II', '2023-12-01', '2024-03-22');
INSERT INTO docente VALUES (1, 'EMP-1541', 'Erika Ma. del Carmen', 'Andrade', 'Oliva', '1985-04-12', '4771234567', 'erika.andrade@seg.gob.mx');
INSERT INTO grupo VALUES (1, 1, 1, 3, 1, 'A', 'Matutino');
INSERT INTO materia VALUES (1, 'Lenguajes', 1), (2, 'Saberes y Pensamiento Científico', 1);
INSERT INTO criterio VALUES
    (1, 1, 'Examen', 40.00), (2, 1, 'Dictado', 20.00),
    (3, 1, 'Lectura', 20.00), (4, 1, 'Tareas', 20.00);
INSERT INTO alumno VALUES
    (1, 'MARL170510HGTNN01', '2023-001', 'Leonel Mateo', 'Martínez', 'Rodríguez', '2017-05-10', 'M', 'Colonia Los Olivos, León, Gto.', '2023-08-28');
INSERT INTO inscripcion VALUES (1, 1, 1, '2023-08-28', 'Activo');
INSERT INTO tutor VALUES (1, 'Laura', 'Rodríguez', 'Pérez', 'laura.tutor@correo.com', 'Colonia Los Olivos, León, Gto.');
INSERT INTO tutela VALUES (1, 1, 1, 'Madre', TRUE);

-- Contraseñas con SHA-256 de "1234" para pruebas iniciales
INSERT INTO cuenta_acceso (usuario, contrasena, perfil, id_docente, id_tutor, estado) VALUES
    ('erika.docente', SHA2('1234', 256), 'DOCENTE', 1, NULL, 'Activo'),
    ('laura.tutor',   SHA2('1234', 256), 'TUTOR',   NULL, 1, 'Activo');