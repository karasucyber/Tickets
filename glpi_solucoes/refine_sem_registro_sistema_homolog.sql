USE glpidb_homolog;

SET @ts = DATE_FORMAT(NOW(), '%Y%m%d_%H%i%s');
SET @backup_sql = CONCAT(
  'CREATE TABLE glpi_itilsol_refsys_bkp_', @ts,
  ' AS
   SELECT s.*
   FROM glpi_itilsolutions s
   JOIN glpi_solutiontypes st ON st.id = s.solutiontypes_id
   WHERE st.name = ''Sem registro de solucao - Sistema'';'
);
PREPARE stmt_backup FROM @backup_sql;
EXECUTE stmt_backup;
DEALLOCATE PREPARE stmt_backup;

SET @id_acordo = (SELECT id FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Acordo / Proposta' LIMIT 1);
SET @id_negociacao = (SELECT id FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Negociacao' LIMIT 1);
SET @id_cadastro = (SELECT id FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Cadastro / Base' LIMIT 1);
SET @id_whatsapp = (SELECT id FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - WhatsApp / SVV' LIMIT 1);
SET @id_recupera = (SELECT id FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Recupera' LIMIT 1);
SET @id_aplicativo = (SELECT id FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Aplicativo / Software' LIMIT 1);
SET @id_regra = (SELECT id FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Regra' LIMIT 1);
SET @id_api = (SELECT id FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - API' LIMIT 1);
SET @id_hardware = (SELECT id FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Hardware' LIMIT 1);

UPDATE glpi_itilsolutions s
JOIN glpi_solutiontypes st ON st.id = s.solutiontypes_id
JOIN glpi_tickets t ON t.id = s.items_id AND s.itemtype = 'Ticket'
SET s.solutiontypes_id = @id_hardware,
    s.solutiontype_name = 'Sem registro de solucao - Hardware'
WHERE st.name = 'Sem registro de solucao - Sistema'
  AND (
    LOWER(t.name) LIKE '%redfone%'
    OR LOWER(t.name) LIKE '%red fone%'
    OR LOWER(t.name) LIKE '%head%'
    OR LOWER(t.name) LIKE '%fone%'
    OR LOWER(t.name) LIKE '%som%'
    OR LOWER(t.name) LIKE '%escuta%'
    OR LOWER(t.name) LIKE '%linha ruim%'
    OR LOWER(t.name) LIKE '%chiad%'
    OR LOWER(t.name) LIKE '%eco%'
  );

UPDATE glpi_itilsolutions s
JOIN glpi_solutiontypes st ON st.id = s.solutiontypes_id
JOIN glpi_tickets t ON t.id = s.items_id AND s.itemtype = 'Ticket'
SET s.solutiontypes_id = @id_negociacao,
    s.solutiontype_name = 'Sem registro de solucao - Negociacao'
WHERE st.name = 'Sem registro de solucao - Sistema'
  AND (
    LOWER(t.name) LIKE '%calcul%'
    OR LOWER(t.name) LIKE '%simula%'
    OR LOWER(t.name) LIKE '%inexisten%'
    OR LOWER(t.name) LIKE '%pagamento imediato%'
    OR LOWER(t.name) LIKE '%honor%'
  );

UPDATE glpi_itilsolutions s
JOIN glpi_solutiontypes st ON st.id = s.solutiontypes_id
JOIN glpi_tickets t ON t.id = s.items_id AND s.itemtype = 'Ticket'
SET s.solutiontypes_id = @id_cadastro,
    s.solutiontype_name = 'Sem registro de solucao - Cadastro / Base'
WHERE st.name = 'Sem registro de solucao - Sistema'
  AND (
    LOWER(t.name) LIKE '%verificar se esta%'
    OR LOWER(t.name) LIKE '%verificar se está%'
    OR LOWER(t.name) LIKE '%fora da base%'
    OR LOWER(t.name) LIKE '%solidari%'
    OR LOWER(t.name) LIKE '%desvincular%'
    OR LOWER(t.name) LIKE '%cobran%'
  );

UPDATE glpi_itilsolutions s
JOIN glpi_solutiontypes st ON st.id = s.solutiontypes_id
JOIN glpi_tickets t ON t.id = s.items_id AND s.itemtype = 'Ticket'
SET s.solutiontypes_id = @id_whatsapp,
    s.solutiontype_name = 'Sem registro de solucao - WhatsApp / SVV'
WHERE st.name = 'Sem registro de solucao - Sistema'
  AND (
    LOWER(t.name) LIKE '%whatsapp%'
    OR LOWER(t.name) LIKE '%svv%'
    OR LOWER(t.name) LIKE '%mensagem%'
    OR LOWER(t.name) LIKE '%hosana%'
    OR LOWER(t.name) LIKE '%hossana%'
    OR LOWER(t.name) LIKE '%template%'
    OR LOWER(t.name) LIKE '%campanha%'
  );

UPDATE glpi_itilsolutions s
JOIN glpi_solutiontypes st ON st.id = s.solutiontypes_id
JOIN glpi_tickets t ON t.id = s.items_id AND s.itemtype = 'Ticket'
SET s.solutiontypes_id = @id_recupera,
    s.solutiontype_name = 'Sem registro de solucao - Recupera'
WHERE st.name = 'Sem registro de solucao - Sistema'
  AND LOWER(t.name) LIKE '%recupera%';

UPDATE glpi_itilsolutions s
JOIN glpi_solutiontypes st ON st.id = s.solutiontypes_id
JOIN glpi_tickets t ON t.id = s.items_id AND s.itemtype = 'Ticket'
SET s.solutiontypes_id = @id_aplicativo,
    s.solutiontype_name = 'Sem registro de solucao - Aplicativo / Software'
WHERE st.name = 'Sem registro de solucao - Sistema'
  AND (
    LOWER(t.name) LIKE '%grove%'
    OR LOWER(t.name) LIKE '%ponto%'
    OR LOWER(t.name) LIKE '%web agente%'
    OR LOWER(t.name) LIKE '%notifica%'
    OR LOWER(t.name) LIKE '%alterar %'
  );

UPDATE glpi_itilsolutions s
JOIN glpi_solutiontypes st ON st.id = s.solutiontypes_id
JOIN glpi_tickets t ON t.id = s.items_id AND s.itemtype = 'Ticket'
SET s.solutiontypes_id = @id_regra,
    s.solutiontype_name = 'Sem registro de solucao - Regra'
WHERE st.name = 'Sem registro de solucao - Sistema'
  AND (
    LOWER(t.name) LIKE '%checkbox%'
    OR LOWER(t.name) LIKE '%check box%'
    OR LOWER(t.name) LIKE '%regra%'
  );

UPDATE glpi_itilsolutions s
JOIN glpi_solutiontypes st ON st.id = s.solutiontypes_id
JOIN glpi_tickets t ON t.id = s.items_id AND s.itemtype = 'Ticket'
SET s.solutiontypes_id = @id_api,
    s.solutiontype_name = 'Sem registro de solucao - API'
WHERE st.name = 'Sem registro de solucao - Sistema'
  AND (
    LOWER(t.name) LIKE '%porto%'
    OR LOWER(t.name) LIKE '%api%'
  );

UPDATE glpi_itilsolutions s
JOIN glpi_solutiontypes st ON st.id = s.solutiontypes_id
JOIN glpi_tickets t ON t.id = s.items_id AND s.itemtype = 'Ticket'
SET s.solutiontypes_id = @id_acordo,
    s.solutiontype_name = 'Sem registro de solucao - Acordo / Proposta'
WHERE st.name = 'Sem registro de solucao - Sistema'
  AND (
    LOWER(TRIM(IFNULL(t.name, ''))) REGEXP '^[0-9 /\\\\.-]+$'
    OR LOWER(t.name) REGEXP '^[0-9 /\\\\.-]+[[:space:]]*-[[:space:]]*[a-z]'
    OR LOWER(t.name) LIKE '%2023%'
    OR LOWER(t.name) LIKE '%2024%'
    OR LOWER(t.name) LIKE '%2025%'
    OR LOWER(t.name) LIKE '%2026%'
  );

SELECT
  st.name AS tipo_solucao,
  COUNT(*) AS total_tickets
FROM glpi_itilsolutions s
JOIN glpi_solutiontypes st ON st.id = s.solutiontypes_id
WHERE s.itemtype = 'Ticket'
  AND st.name LIKE 'Sem registro de solucao - %'
GROUP BY st.name
ORDER BY total_tickets DESC, st.name;
