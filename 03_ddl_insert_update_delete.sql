-- ============================================================
-- DÍA 2 — DDL y DML: CREATE, ALTER, INSERT, UPDATE, DELETE, DROP
-- ============================================================

-- Crear tabla cursos con constraints
CREATE TABLE cursos (
  curso_id       INT          NOT NULL AUTO_INCREMENT,
  titulo         VARCHAR(200) NOT NULL,
  tutor          VARCHAR(100) NOT NULL,
  fecha_comienzo DATE         NOT NULL,
  PRIMARY KEY (curso_id)
);

-- Crear tabla participantes con clave foránea
CREATE TABLE participantes (
  participante_id INT          NOT NULL AUTO_INCREMENT,
  nombre          VARCHAR(100) NOT NULL,
  direccion       VARCHAR(100) DEFAULT NULL,
  curso_id        INT          NOT NULL,
  PRIMARY KEY (participante_id),
  FOREIGN KEY (curso_id) REFERENCES cursos(curso_id)
);

-- ── ALTER TABLE ─────────────────────────────────────────────

-- Añadir columna telefono
ALTER TABLE participantes
ADD COLUMN telefono VARCHAR(20);

-- Eliminar columna telefono
ALTER TABLE participantes
DROP COLUMN telefono;

-- Definir auto_increment en una columna existente
ALTER TABLE participantes
MODIFY COLUMN participante_id INT NOT NULL AUTO_INCREMENT;

-- Valor por defecto en direccion
ALTER TABLE participantes
MODIFY COLUMN direccion VARCHAR(250) DEFAULT NULL;

-- Añadir clave foránea
ALTER TABLE participantes
ADD CONSTRAINT fk_curso_id FOREIGN KEY (curso_id) REFERENCES cursos(curso_id);

-- Ejercicio: añadir columna nomprov a municipis
ALTER TABLE municipis
ADD COLUMN nomprov VARCHAR(50);

-- ── INSERT ──────────────────────────────────────────────────

-- Insertar con todas las columnas
INSERT INTO participantes
VALUES (4, 'Ana', 'Tarragona', 2);

-- Insertar solo algunas columnas (en cualquier orden)
INSERT INTO participantes (curso_id, nombre)
VALUES (2, 'Joan');

-- Añadir un nuevo curso completo
INSERT INTO cursos (titulo, tutor, fecha_comienzo)
VALUES ('Introducció a Python', 'Maria López', '2025-03-10');

-- ── UPDATE ──────────────────────────────────────────────────

-- ATENCIÓN: siempre usar WHERE en UPDATE o se sobreescriben todos los registros
UPDATE participantes
SET direccion = 'Tarragona'
WHERE participante_id = 5;

-- Ejercicio: actualizar nombres de provincia en municipis (códigos idescat.cat)
UPDATE municipis SET nomprov = 'Barcelona' WHERE codiprov = 8;
UPDATE municipis SET nomprov = 'Girona'    WHERE codiprov = 17;
UPDATE municipis SET nomprov = 'Lleida'    WHERE codiprov = 25;
UPDATE municipis SET nomprov = 'Tarragona' WHERE codiprov = 43;

-- ── DELETE ──────────────────────────────────────────────────

-- Eliminar un registro concreto
DELETE FROM participantes
WHERE participante_id = 6;

-- ── DROP / TRUNCATE ─────────────────────────────────────────

-- Vaciar tabla (mantiene la estructura)
TRUNCATE TABLE participantes;

-- Eliminar tabla completa (estructura + datos)
DROP TABLE participantes;

-- Eliminar base de datos completa (usar con precaución)
-- DROP DATABASE cibernarium_cursos;
