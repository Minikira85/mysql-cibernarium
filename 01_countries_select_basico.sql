-- ============================================================
-- DÍA 1 — Consultas básicas sobre countries.csv
-- Comandos: SELECT, WHERE, ORDER BY, LIMIT, IN, DISTINCT
-- ============================================================

-- Top 5 países más poblados del mundo
SELECT NAME_ES, POP_EST
FROM countries
ORDER BY POP_EST DESC
LIMIT 5;

-- 10 países de Europa con menos habitantes
SELECT NAME_ES, POP_EST
FROM countries
WHERE CONTINENT = 'Europe'
ORDER BY POP_EST ASC
LIMIT 10;

-- Suma total de habitantes de Europa
SELECT SUM(POP_EST) AS poblacion_total_europa
FROM countries
WHERE CONTINENT = 'Europe';

-- Países con más de 1.000 millones de habitantes
SELECT NAME_ES, POP_EST
FROM countries
WHERE POP_EST > 1000000000
ORDER BY POP_EST DESC;

-- Población media mundial por país
SELECT ROUND(AVG(POP_EST), 2) AS poblacion_media
FROM countries;

-- Continentes disponibles (valores únicos)
SELECT DISTINCT CONTINENT
FROM countries
ORDER BY CONTINENT;

-- España y Portugal usando IN
SELECT NAME_ES, POP_EST, CONTINENT
FROM countries
WHERE NAME_ES IN ('España', 'Portugal');

-- Número de países por continente
SELECT CONTINENT, COUNT(*) AS num_paises
FROM countries
GROUP BY CONTINENT
ORDER BY num_paises DESC;

-- Población media por continente (solo con más de 1 país)
-- HAVING filtra sobre grupos, WHERE filtra sobre filas individuales
SELECT CONTINENT,
       COUNT(*) AS num_paises,
       ROUND(AVG(POP_EST), 0) AS media_habitantes
FROM countries
GROUP BY CONTINENT
HAVING COUNT(*) > 1
ORDER BY media_habitantes DESC;

-- Continentes con población total superior a 1.000 millones
SELECT CONTINENT, SUM(POP_EST) AS poblacion_total
FROM countries
GROUP BY CONTINENT
HAVING SUM(POP_EST) > 1000000000
ORDER BY poblacion_total DESC;
