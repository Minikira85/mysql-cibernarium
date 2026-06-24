-- ============================================================
-- DÍA 3 — Triggers y Eventos programados
-- ============================================================

-- ── TRIGGERS ────────────────────────────────────────────────
-- Se ejecutan automáticamente ANTES o DESPUÉS de INSERT, UPDATE o DELETE

-- BEFORE INSERT: valor por defecto si telefono es NULL
DELIMITER $$
CREATE TRIGGER before_insert_participante
BEFORE INSERT ON participantes
FOR EACH ROW
BEGIN
  IF NEW.telefono IS NULL THEN
    SET NEW.telefono = 'No especificado';
  END IF;
END$$
DELIMITER ;

-- AFTER INSERT: registra en tabla de auditoría
DELIMITER $$
CREATE TRIGGER after_insert_participante
AFTER INSERT ON participantes
FOR EACH ROW
BEGIN
  INSERT INTO auditoria_participantes (participante_id, accion, fecha)
  VALUES (NEW.participante_id, 'INSERT', NOW());
END$$
DELIMITER ;

-- BEFORE DELETE: impide borrar participantes en cursos activos
DELIMITER $$
CREATE TRIGGER before_delete_participante
BEFORE DELETE ON participantes
FOR EACH ROW
BEGIN
  DECLARE curso_activo INT;
  SELECT COUNT(*) INTO curso_activo
  FROM cursos
  WHERE curso_id = OLD.curso_id AND fecha_comienzo >= CURDATE();
  IF curso_activo > 0 THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'No se puede eliminar: participante en curso activo.';
  END IF;
END$$
DELIMITER ;

-- Ver todos los triggers
SHOW TRIGGERS;

-- Eliminar un trigger
DROP TRIGGER IF EXISTS before_insert_participante;

-- ── EVENTOS PROGRAMADOS ─────────────────────────────────────

-- Activar el scheduler (requiere permisos de administrador)
SET GLOBAL event_scheduler = ON;

-- Evento puntual: limpiar registros antiguos una sola vez
CREATE EVENT limpiar_auditoria_2024
ON SCHEDULE AT '2025-01-01 00:00:00'
DO
  DELETE FROM auditoria_participantes WHERE fecha < '2024-01-01';

-- Evento recurrente: archivar logs cada día a medianoche
CREATE EVENT archivar_logs_diario
ON SCHEDULE EVERY 1 DAY
STARTS '2025-01-01 00:00:00'
DO
  INSERT INTO logs_archivo SELECT * FROM logs WHERE fecha < NOW() - INTERVAL 30 DAY;

-- Ver eventos definidos
SHOW EVENTS;

-- Eliminar un evento
DROP EVENT IF EXISTS limpiar_auditoria_2024;
