-- ============================================================
-- DÍA 2 — Funciones de MySQL y Vistas (CREATE VIEW)
-- ============================================================

-- ── Funciones de texto ──────────────────────────────────────

-- UPPER: convierte a mayúsculas
SELECT UPPER('Aprendemos SQL y más!');
SELECT UPPER(titulo) FROM cursos;

-- LENGTH: número de caracteres
SELECT LENGTH('SQL');
SELECT nombre, LENGTH(nombre) AS caracteres FROM participantes;

-- CONCAT: concatenar cadenas
SELECT CONCAT('Aprendemos ', 'SQL ', 'y ', 'más!');
SELECT CONCAT(tutor, ' imparte el curso ', titulo) FROM cursos;

-- ── Funciones numéricas ─────────────────────────────────────

-- FLOOR: parte entera
SELECT FLOOR(25.75);

-- ROUND: redondeo con decimales
SELECT ROUND(135.375, 2);

-- ── Funciones de fecha ──────────────────────────────────────

-- NOW: fecha y hora actual
SELECT NOW();

-- DATE_FORMAT: formatear fechas
SELECT DATE_FORMAT('2024-12-31', '%Y');
SELECT DATE_FORMAT(fecha_comienzo, '%W %M %e %Y') FROM cursos;

-- ── Funciones avanzadas ─────────────────────────────────────

-- IF: condicional simple
SELECT IF(500 > 1000, 'YES', 'NO');
SELECT titulo,
       IF(NOT STRCMP(tutor, 'Gerald Kogler'), 'soy yo', 'NO soy yo')
FROM cursos;

-- CASE: múltiples condiciones
SELECT COUNT(*),
  CASE
    WHEN continent = 'South America' OR continent = 'North America' THEN 'America'
    ELSE continent
  END AS continent_group
FROM countries
GROUP BY continent_group;

-- ISNULL: comprobar valores nulos
SELECT ISNULL(NULL);
SELECT nommuni FROM municipis WHERE ISNULL(areaofi);

-- ── Vistas (CREATE VIEW) ────────────────────────────────────

-- Vista de municipios con más de 10.000 habitantes en Girona
CREATE OR REPLACE VIEW municipios_grandes_girona AS
SELECT codimuni, nommuni, habitants
FROM municipis
WHERE codiprov = 17 AND habitants > 10000;

-- Ejercicio: vista de todos los municipios del Alt Penedès
CREATE OR REPLACE VIEW municipios_alt_penedes AS
SELECT codimuni, nommuni, habitants, areapol
FROM municipis
WHERE nomcomar = 'Alt Penedès';

-- Ejercicio: vista de municipios a más de 1000 metros de altitud
CREATE OR REPLACE VIEW municipios_alta_montanya AS
SELECT codimuni, nommuni, altitud, habitants, nomcomar
FROM municipis
WHERE altitud > 1000
ORDER BY altitud DESC;

-- Consultar una vista como si fuera una tabla
SELECT * FROM municipios_alta_montanya;

-- Eliminar una vista
DROP VIEW IF EXISTS municipios_grandes_girona;
