-- ============================================================
-- DÍA 3 — Mantenimiento, copias de seguridad, permisos y roles
-- ============================================================

-- ── MANTENIMIENTO DE TABLAS ─────────────────────────────────

-- Actualiza estadísticas de índices para mejorar el rendimiento
ANALYZE TABLE municipis;

-- Verifica la integridad de la tabla
CHECK TABLE municipis;

-- Genera un checksum para comparar versiones de la tabla
CHECKSUM TABLE municipis;

-- Desfragmenta y reorganiza el almacenamiento (útil tras muchos DELETE/UPDATE)
OPTIMIZE TABLE municipis;

-- Limpia caches internas de MySQL
FLUSH TABLES;
FLUSH PRIVILEGES;

-- ── COPIAS DE SEGURIDAD ─────────────────────────────────────
-- Estos comandos se ejecutan desde la terminal, no desde SQL

-- Exportar toda la base de datos
-- mysqldump -u root -p cibernarium_cursos > backup_cibernarium.sql

-- Restaurar desde fichero
-- mysql -u root -p cibernarium_cursos < backup_cibernarium.sql

-- Exportar solo una tabla
-- mysqldump -u root -p cibernarium_cursos municipis > backup_municipis.sql

-- ── GESTIÓN DE USUARIOS ─────────────────────────────────────

-- Crear usuario
CREATE USER 'lourdes'@'localhost' IDENTIFIED BY 'contrasenya_segura';

-- Ver usuarios existentes
SELECT user, host FROM mysql.user;

-- Eliminar usuario
DROP USER IF EXISTS 'lourdes'@'localhost';

-- ── PERMISOS (GRANT / REVOKE) ────────────────────────────────

-- Todos los permisos sobre una base de datos
GRANT ALL PRIVILEGES ON cibernarium_cursos.* TO 'lourdes'@'localhost';

-- Solo lectura sobre una tabla
GRANT SELECT ON cibernarium_cursos.municipis TO 'lourdes'@'localhost';

-- Lectura y escritura
GRANT SELECT, INSERT, UPDATE ON cibernarium_cursos.* TO 'lourdes'@'localhost';

-- Aplicar cambios
FLUSH PRIVILEGES;

-- Ver permisos de un usuario
SHOW GRANTS FOR 'lourdes'@'localhost';

-- Revocar permisos
REVOKE INSERT, UPDATE ON cibernarium_cursos.* FROM 'lourdes'@'localhost';

-- ── ROLES ───────────────────────────────────────────────────

-- Crear rol de solo lectura
CREATE ROLE 'rol_lectura';
GRANT SELECT ON cibernarium_cursos.* TO 'rol_lectura';

-- Crear rol de analista
CREATE ROLE 'rol_analista';
GRANT SELECT, INSERT, UPDATE ON cibernarium_cursos.* TO 'rol_analista';

-- Asignar rol a usuario
GRANT 'rol_lectura' TO 'lourdes'@'localhost';

-- Activar rol por defecto al conectarse
SET DEFAULT ROLE 'rol_lectura' TO 'lourdes'@'localhost';

-- Eliminar rol
DROP ROLE IF EXISTS 'rol_lectura';
