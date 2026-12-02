DROP DATABASE IF EXISTS sma_control;
CREATE DATABASE sma_control
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE sma_control;

-- 1. CICLO ESCOLAR
CREATE TABLE ciclo_escolar (
    id_ciclo INT PRIMARY KEY AUTO_INCREMENT,
    nombre_ciclo VARCHAR(50) NOT NULL UNIQUE,
    anio_inicio INT NOT NULL,
    anio_fin INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL
);

-- 2. TRIMESTRE
CREATE TABLE trimestre (
    id_trimestre INT PRIMARY KEY AUTO_INCREMENT,
    id_ciclo INT NOT NULL,
    nombre VARCHAR(30) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    UNIQUE (id_ciclo, nombre),
    FOREIGN KEY (id_ciclo) REFERENCES ciclo_escolar(id_ciclo)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 3. DOCENTE
CREATE TABLE docente (
    id_docente INT PRIMARY KEY AUTO_INCREMENT,
    num_empleado VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(50) NOT NULL,
    apellido_paterno VARCHAR(50) NOT NULL,
    apellido_materno VARCHAR(50),
    fecha_nacimiento DATE NOT NULL,
    telefono VARCHAR(15),
    email VARCHAR(100) UNIQUE
);

-- 4. GRUPO
CREATE TABLE grupo (
    id_grupo INT PRIMARY KEY AUTO_INCREMENT,
    id_ciclo INT NOT NULL,
    id_docente_titular INT NOT NULL,
    fase INT NOT NULL,
    grado INT NOT NULL,
    letra CHAR(1) NOT NULL,
    turno ENUM('Matutino', 'Vespertino') NOT NULL,
    UNIQUE (id_ciclo, grado, letra, turno),
    FOREIGN KEY (id_ciclo) REFERENCES ciclo_escolar(id_ciclo)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_docente_titular) REFERENCES docente(id_docente)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 5. MATERIA (Campos Formativos)
CREATE TABLE materia (
    id_materia INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    grado INT NOT NULL,
    UNIQUE (nombre, grado)
);

-- 6. ASIGNACION (Docente - Grupo - Campo Formativo)
CREATE TABLE asignacion (
    id_asignacion INT PRIMARY KEY AUTO_INCREMENT,
    id_grupo INT NOT NULL,
    id_materia INT NOT NULL,
    id_docente INT NOT NULL,
    UNIQUE (id_grupo, id_materia),
    FOREIGN KEY (id_grupo) REFERENCES grupo(id_grupo)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_materia) REFERENCES materia(id_materia)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_docente) REFERENCES docente(id_docente)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 7. CRITERIO DE EVALUACION
CREATE TABLE criterio (
    id_criterio INT PRIMARY KEY AUTO_INCREMENT,
    id_materia INT NOT NULL,
    nombre VARCHAR(80) NOT NULL,
    ponderacion DECIMAL(5,2) NOT NULL,
    UNIQUE (id_materia, nombre),
    CONSTRAINT chk_ponderacion CHECK (ponderacion > 0 AND ponderacion <= 100.00),
    FOREIGN KEY (id_materia) REFERENCES materia(id_materia)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 8. ALUMNO
CREATE TABLE alumno (
    id_alumno INT PRIMARY KEY AUTO_INCREMENT,
    curp VARCHAR(18) NOT NULL UNIQUE,
    matricula VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(50) NOT NULL,
    apellido_paterno VARCHAR(50) NOT NULL,
    apellido_materno VARCHAR(50),
    fecha_nacimiento DATE NOT NULL,
    sexo ENUM('M', 'F') NOT NULL,
    domicilio VARCHAR(200),
    fecha_ingreso DATE NOT NULL
);

-- 9. INSCRIPCION (Historial alumno-grupo por ciclo)
CREATE TABLE inscripcion (
    id_inscripcion INT PRIMARY KEY AUTO_INCREMENT,
    id_alumno INT NOT NULL,
    id_grupo INT NOT NULL,
    fecha_inscripcion DATE NOT NULL,
    estatus ENUM('Activo', 'Baja', 'Concluido') NOT NULL DEFAULT 'Activo',
    UNIQUE (id_alumno, id_grupo),
    FOREIGN KEY (id_alumno) REFERENCES alumno(id_alumno)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_grupo) REFERENCES grupo(id_grupo)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 10. CALIFICACION (4NF/BCNF: sin id_alumno redundante)
CREATE TABLE calificacion (
    id_calificacion INT PRIMARY KEY AUTO_INCREMENT,
    id_inscripcion INT NOT NULL,
    id_criterio INT NOT NULL,
    id_trimestre INT NOT NULL,
    id_docente INT NOT NULL,
    calificacion DECIMAL(4,2) NOT NULL,
    fecha_captura DATE NOT NULL,
    UNIQUE (id_inscripcion, id_criterio, id_trimestre),
    CONSTRAINT chk_calificacion CHECK (calificacion >= 0.00 AND calificacion <= 10.00),
    FOREIGN KEY (id_inscripcion) REFERENCES inscripcion(id_inscripcion)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_criterio) REFERENCES criterio(id_criterio)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_trimestre) REFERENCES trimestre(id_trimestre)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_docente) REFERENCES docente(id_docente)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 11. TUTOR
CREATE TABLE tutor (
    id_tutor INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    apellido_paterno VARCHAR(50) NOT NULL,
    apellido_materno VARCHAR(50),
    correo VARCHAR(100),
    domicilio VARCHAR(200)
);

-- 12. TUTELA (Relación N:M Alumno-Tutor)
CREATE TABLE tutela (
    id_tutela INT PRIMARY KEY AUTO_INCREMENT,
    id_alumno INT NOT NULL,
    id_tutor INT NOT NULL,
    parentesco VARCHAR(30) NOT NULL,
    contacto_emergencia BOOLEAN NOT NULL DEFAULT FALSE,
    UNIQUE (id_alumno, id_tutor),
    FOREIGN KEY (id_alumno) REFERENCES alumno(id_alumno)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_tutor) REFERENCES tutor(id_tutor)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 13. TELEFONO_TUTOR (Elimina dependencia multivaluada en 4NF)
CREATE TABLE telefono_tutor (
    id_telefono INT PRIMARY KEY AUTO_INCREMENT,
    id_tutor INT NOT NULL,
    numero VARCHAR(15) NOT NULL,
    tipo ENUM('Celular', 'Casa', 'Trabajo') NOT NULL,
    FOREIGN KEY (id_tutor) REFERENCES tutor(id_tutor)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- 14. CUENTA_ACCESO (Control de roles privilegiado vs consulta)
CREATE TABLE cuenta_acceso (
    id_cuenta INT PRIMARY KEY AUTO_INCREMENT,
    usuario VARCHAR(40) NOT NULL UNIQUE,
    contrasena VARCHAR(255) NOT NULL,
    perfil ENUM('ADMIN', 'DOCENTE', 'TUTOR') NOT NULL,
    id_docente INT NULL,
    id_tutor INT NULL,
    estado ENUM('Activo', 'Inactivo') NOT NULL DEFAULT 'Activo',
    FOREIGN KEY (id_docente) REFERENCES docente(id_docente)
        ON UPDATE CASCADE ON DELETE SET NULL,
    FOREIGN KEY (id_tutor) REFERENCES tutor(id_tutor)
        ON UPDATE CASCADE ON DELETE SET NULL
);

-- 15. OBSERVACION_TRIMESTRE (Comentarios e inasistencias de la boleta)
CREATE TABLE observacion_trimestre (
    id_observacion INT PRIMARY KEY AUTO_INCREMENT,
    id_inscripcion INT NOT NULL,
    id_materia INT NOT NULL,
    id_trimestre INT NOT NULL,
    comentario TEXT,
    inasistencias INT NOT NULL DEFAULT 0,
    UNIQUE (id_inscripcion, id_materia, id_trimestre),
    FOREIGN KEY (id_inscripcion) REFERENCES inscripcion(id_inscripcion),
    FOREIGN KEY (id_materia) REFERENCES materia(id_materia),
    FOREIGN KEY (id_trimestre) REFERENCES trimestre(id_trimestre)
);

-- VISTA PARA CALCULAR CALIFICACION PONDERADA POR CAMPO FORMATIVO (2NF)
CREATE VIEW vw_boleta_trimestral AS
SELECT
    i.id_inscripcion,
    a.matricula,
    CONCAT(a.apellido_paterno, ' ', IFNULL(a.apellido_materno, ''), ' ', a.nombre) AS alumno,
    g.fase,
    g.grado,
    g.letra AS grupo,
    t.id_trimestre,
    t.nombre AS trimestre,
    m.id_materia,
    m.nombre AS campo_formativo,
    ROUND(SUM(c.calificacion * (cr.ponderacion / 100)), 1) AS calificacion_final,
    obs.comentario
FROM inscripcion i
JOIN alumno a ON i.id_alumno = a.id_alumno
JOIN grupo g ON i.id_grupo = g.id_grupo
JOIN calificacion c ON c.id_inscripcion = i.id_inscripcion
JOIN criterio cr ON c.id_criterio = cr.id_criterio
JOIN materia m ON cr.id_materia = m.id_materia
JOIN trimestre t ON c.id_trimestre = t.id_trimestre
LEFT JOIN observacion_trimestre obs
    ON obs.id_inscripcion = i.id_inscripcion
    AND obs.id_materia = m.id_materia
    AND obs.id_trimestre = t.id_trimestre
GROUP BY i.id_inscripcion, a.matricula, alumno, g.fase, g.grado, g.letra,
         t.id_trimestre, t.nombre, m.id_materia, m.nombre, obs.comentario;

