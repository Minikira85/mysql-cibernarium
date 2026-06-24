-- ============================================================
-- DÍA 2 — JOINs, Subqueries y UNION
-- Tablas: municipis + centres_docents + consums_electrics
-- ============================================================

-- ── INNER JOIN ──────────────────────────────────────────────
-- Solo devuelve municipios que tienen al menos un centro docente

SELECT m.nommuni, c.`denominació completa`
FROM municipis AS m
INNER JOIN centres_docents AS c
  ON m.codimuni = c.`Codi municipi_6`
GROUP BY m.nommuni, c.`denominació completa`
ORDER BY m.nommuni;

-- ── LEFT JOIN ───────────────────────────────────────────────
-- Devuelve todos los municipios; NULL si no tienen centro docente

SELECT m.nommuni, c.`denominació completa`
FROM municipis AS m
LEFT JOIN centres_docents AS c
  ON m.codimuni = c.`Codi municipi_6`
GROUP BY m.nommuni, c.`denominació completa`
ORDER BY m.nommuni;

-- Bachilleratos (BATX) por municipio ordenados por cantidad
SELECT m.nommuni, COUNT(*) AS num_batx
FROM municipis AS m
INNER JOIN centres_docents AS c
  ON m.codimuni = c.`Codi municipi_6`
WHERE c.BATX = 'BATX'
GROUP BY m.nommuni
ORDER BY num_batx DESC;

-- Institutos con ESO por provincia
SELECT m.nomprov, COUNT(*) AS num_eso
FROM municipis AS m
INNER JOIN centres_docents AS c
  ON m.codimuni = c.`Codi municipi_6`
WHERE c.ESO = 'ESO'
GROUP BY m.nomprov
ORDER BY num_eso DESC;

-- ── Subqueries ──────────────────────────────────────────────
-- Municipio con más centros de bachillerato en Cataluña
-- La subquery NO termina en punto y coma (;)

SELECT m.nommuni
FROM municipis AS m
WHERE m.codimuni = (
  SELECT `Codi municipi_6`
  FROM centres_docents
  WHERE BATX = 'BATX'
  GROUP BY `Codi municipi_6`
  ORDER BY COUNT(*) DESC
  LIMIT 1
);

-- ── Exercicis consums_electrics ─────────────────────────────

-- Q1: Consum eléctrico del municipio Prat de Llobregat en 2022
SELECT municipi, SUM(consum_kwh) AS total_kwh
FROM consums_electrics
WHERE municipi = 'PRAT DE LLOBREGAT, EL'
  AND anyo = 2022;

-- Q2: Municipio con más consumo industrial en 2019
SELECT municipi, SUM(consum_kwh) AS consum_industrial
FROM consums_electrics
WHERE anyo = 2019
  AND descripcio_sector = 'INDUSTRIAL'
GROUP BY municipi
ORDER BY consum_industrial DESC
LIMIT 1;

-- Q3: Consumo industrial en el Baix Llobregat en 2019
SELECT SUM(consum_kwh) AS consum_industrial_kwh
FROM consums_electrics
WHERE comarca = 'BAIX LLOBREGAT'
  AND anyo = 2019
  AND descripcio_sector = 'INDUSTRIAL';

-- Q4: Consumo eléctrico de Cataluña agrupado por sectores
SELECT descripcio_sector, SUM(consum_kwh) AS total_kwh
FROM consums_electrics
GROUP BY descripcio_sector
ORDER BY total_kwh DESC;

-- Q5: Consumo eléctrico del Barcelonès por municipio
SELECT municipi, SUM(consum_kwh) AS total_kwh
FROM consums_electrics
WHERE comarca = 'BARCELONES'
GROUP BY municipi
ORDER BY total_kwh DESC;

-- Q6: Consumo del Barcelonès por municipio y sector
SELECT municipi, descripcio_sector, SUM(consum_kwh) AS total_kwh
FROM consums_electrics
WHERE comarca = 'BARCELONES'
GROUP BY municipi, descripcio_sector
ORDER BY municipi, codi_sector;

-- Q7: Consumos domésticos por provincia en 2022
-- JOIN por nombre de municipio (cdmun y codimuni usan codificaciones distintas)
SELECT m.codiprov,
       SUM(c.consum_kwh) AS consum_domestic_kwh
FROM consums_electrics c
JOIN municipis m ON UPPER(c.municipi) = UPPER(m.nommuni)
WHERE c.anyo = 2022
  AND c.descripcio_sector = 'USOS DOMESTICS'
GROUP BY m.codiprov
ORDER BY consum_domestic_kwh DESC;

-- Q8: Consumo doméstico por municipio y habitante en 2022
SELECT c.municipi,
       SUM(c.consum_kwh) AS consum_kwh,
       m.habitants,
       ROUND(SUM(c.consum_kwh) * 1.0 / m.habitants, 0) AS kwh_per_habitant
FROM consums_electrics c
JOIN municipis m ON UPPER(c.municipi) = UPPER(m.nommuni)
WHERE c.anyo = 2022
  AND c.descripcio_sector = 'USOS DOMESTICS'
  AND m.habitants > 0
GROUP BY c.municipi, m.habitants
ORDER BY kwh_per_habitant DESC;

-- ── UNION ───────────────────────────────────────────────────
-- Combina resultados de dos SELECT (mismas columnas y tipos de datos)

SELECT codimuni AS codigo, nommuni AS nombre, 'municipio' AS tipus
FROM municipis
UNION
SELECT `Codi municipi_6`, `denominació completa`, 'centre docent'
FROM centres_docents
ORDER BY nombre;
