# mysql-cibernarium

Ejercicios y consultas SQL del curso **"Gestiona bases de datos con MySQL"** impartido por [Gerald Kogler](https://geraldo.github.io) en el [Cibernarium de Barcelona](https://cibernarium.barcelonactiva.cat/).

---

## Estructura del repositorio

```
mysql-cibernarium/
├── dia1/
│   └── queries/
│       ├── 01_countries_select_basico.sql
│       └── 02_municipis_group_by.sql
├── dia2/
│   └── queries/
│       ├── 03_ddl_insert_update_delete.sql
│       ├── 04_funciones_vistas.sql
│       └── 05_joins_subqueries_unions.sql
├── dia3/
│   └── queries/
│       ├── 06_triggers_eventos.sql
│       └── 07_administracion_permisos.sql
└── README.md
```

---

## Temario

### Día 1 — Fundamentos SQL
Comandos: `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`, `GROUP BY`, `HAVING`, funciones de agregación

| # | Tema |
|---|---|
| 1 | Introducción a MySQL: historia, instalación, phpMyAdmin y DBeaver |
| 2 | Arquitectura de bases de datos, tipos de datos, creación de tablas |
| 3 | Consultas básicas: `SELECT`, `FROM`, `WHERE`, `ORDER BY`, `LIMIT` |
| 4 | Agregación: `COUNT()`, `SUM()`, `AVG()`, `MIN()`, `MAX()`, `GROUP BY`, `HAVING` |

### Día 2 — Manipulación de datos y relaciones
Comandos: `INSERT`, `UPDATE`, `DELETE`, `ALTER TABLE`, funciones, vistas, `JOIN`, subqueries, `UNION`

| # | Tema |
|---|---|
| 4 | DDL y DML: `INSERT`, `UPDATE`, `DELETE`, `CREATE`, `DROP`, `ALTER TABLE` |
| 5 | Funciones de texto, número y fecha. Vistas con `CREATE VIEW` |
| 6 | `UNION`, subqueries y tipos de `JOIN`: `INNER`, `LEFT`, `RIGHT`, `CROSS` |

### Día 3 — Administración avanzada
Comandos: triggers, eventos, mantenimiento, permisos, roles

| # | Tema |
|---|---|
| 7 | Triggers y eventos programados |
| 8 | Mantenimiento: `ANALYZE`, `CHECK`, `OPTIMIZE`, `FLUSH` |
| 9 | Copias de seguridad, permisos y roles |
| 10 | Conexión de la base de datos con PHP |

---

## Datasets utilizados

| Dataset | Descripción |
|---|---|
| `countries.csv` | Países del mundo con población, PIB, área y continente |
| `municipis.sql` | Municipios de Cataluña con comarca, provincia, altitud y habitantes |
| `centres_docents.sql` | Centros educativos de Cataluña vinculados por código de municipio |
| `consums_electrics.sql` | Consumos eléctricos por municipio, sector y año |
| `cibernarium_cursos.sql` | Base de datos de ejemplo con tablas `cursos` y `participantes` |

---

## Orden de ejecución en MySQL

```
FROM → JOIN → WHERE → GROUP BY → HAVING → SELECT → ORDER BY → LIMIT
```

| Cláusula | Cuándo actúa | Sobre qué |
|---|---|---|
| `WHERE` | Antes de agrupar | Filas individuales |
| `HAVING` | Después de `GROUP BY` | Resultados agregados |

---

## Herramientas utilizadas

- **MySQL / MariaDB** via XAMPP
- **phpMyAdmin** — administración visual
- **DBeaver** — cliente SQL multiplataforma

---

## Autora

**Lourdes** — Técnica de Laboratorio Clínico en transición hacia Health Data Science.
Máster en Behavioural Data Science (IL3-UB) · Microcredencial en IA & Big Data en Salud (UAB).

[![GitHub](https://img.shields.io/badge/GitHub-Minikira85-181717?logo=github)](https://github.com/Minikira85)
