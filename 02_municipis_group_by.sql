-- ============================================================
-- DÍA 1 — Consultas sobre municipis.sql (municipios de Cataluña)
-- Comandos: SELECT, WHERE, GROUP BY, HAVING, ORDER BY, LIMIT
-- ============================================================

-- ID de la comarca del Bages
SELECT DISTINCT codicomar, nomcomar
FROM municipis
WHERE nomcomar = 'Bages';

-- Número de municipios en el Baix Llobregat
SELECT COUNT(*) AS num_municipios
FROM municipis
WHERE nomcomar = 'Baix Llobregat';

-- Municipios con altitud > 1000m Y más de 1000 habitantes
SELECT COUNT(*) AS num_municipios
FROM municipis
WHERE altitud > 1000 AND habitants > 1000;

-- Municipios con más de 200 km²
SELECT COUNT(*) AS num_municipios
FROM municipis
WHERE areapol > 200;

-- Top 10 municipios más poblados de Cataluña
SELECT nommuni, habitants
FROM municipis
ORDER BY habitants DESC
LIMIT 10;

-- Top 5 comarcas por área total (km²)
SELECT nomcomar, ROUND(SUM(areapol), 2) AS area_total_km2
FROM municipis
GROUP BY nomcomar
ORDER BY area_total_km2 DESC
LIMIT 5;

-- Número de municipios por comarca
SELECT nomcomar, COUNT(*) AS num_municipios
FROM municipis
GROUP BY nomcomar
ORDER BY num_municipios DESC;

-- Habitantes totales por provincia
SELECT codiprov, SUM(habitants) AS total_habitants
FROM municipis
GROUP BY codiprov
ORDER BY total_habitants DESC;

-- ── Análisis adicional ──────────────────────────────────────

-- Densidad de población por comarca (hab/km²)
SELECT nomcomar,
       SUM(habitants) AS total_habitants,
       ROUND(SUM(areapol), 2) AS area_km2,
       ROUND(SUM(habitants) * 1.0 / SUM(areapol), 1) AS densitat_hab_km2
FROM municipis
GROUP BY nomcomar
ORDER BY densitat_hab_km2 DESC
LIMIT 10;

-- Porcentaje de población por provincia sobre el total de Cataluña
SELECT codiprov,
       SUM(habitants) AS total_habitants,
       ROUND(SUM(habitants) * 100.0 / (SELECT SUM(habitants) FROM municipis), 2) AS pct_total
FROM municipis
GROUP BY codiprov
ORDER BY total_habitants DESC;

-- Distribución de municipios por tramo de altitud
SELECT
  CASE
    WHEN altitud < 200  THEN '0-199 m'
    WHEN altitud < 500  THEN '200-499 m'
    WHEN altitud < 1000 THEN '500-999 m'
    ELSE '1000 m o mas'
  END AS tram_altitud,
  COUNT(*) AS num_municipis,
  ROUND(AVG(habitants), 0) AS mitjana_habitants
FROM municipis
GROUP BY tram_altitud
ORDER BY MIN(altitud);
