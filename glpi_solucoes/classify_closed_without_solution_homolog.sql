USE glpidb_homolog;

SET @ts = DATE_FORMAT(NOW(), '%Y%m%d_%H%i%s');
SET @backup_types_sql = CONCAT(
  'CREATE TABLE glpi_solutiontypes_no_solution_backup_', @ts,
  ' AS SELECT * FROM glpi_solutiontypes;'
);
SET @backup_solutions_sql = CONCAT(
  'CREATE TABLE glpi_itilsolutions_no_solution_backup_', @ts,
  ' AS SELECT * FROM glpi_itilsolutions;'
);

PREPARE stmt_types FROM @backup_types_sql;
EXECUTE stmt_types;
DEALLOCATE PREPARE stmt_types;

PREPARE stmt_solutions FROM @backup_solutions_sql;
EXECUTE stmt_solutions;
DEALLOCATE PREPARE stmt_solutions;

INSERT INTO glpi_solutiontypes (name, comment, entities_id, is_recursive, date_creation, date_mod)
SELECT 'Sem registro de solucao - Acordo / Proposta', 'Classificacao analitica criada em homolog para tickets fechados sem solucao registrada.', 0, 1, NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Acordo / Proposta');

INSERT INTO glpi_solutiontypes (name, comment, entities_id, is_recursive, date_creation, date_mod)
SELECT 'Sem registro de solucao - Negociacao', 'Classificacao analitica criada em homolog para tickets fechados sem solucao registrada.', 0, 1, NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Negociacao');

INSERT INTO glpi_solutiontypes (name, comment, entities_id, is_recursive, date_creation, date_mod)
SELECT 'Sem registro de solucao - Protheus / Flex', 'Classificacao analitica criada em homolog para tickets fechados sem solucao registrada.', 0, 1, NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Protheus / Flex');

INSERT INTO glpi_solutiontypes (name, comment, entities_id, is_recursive, date_creation, date_mod)
SELECT 'Sem registro de solucao - Cadastro / Base', 'Classificacao analitica criada em homolog para tickets fechados sem solucao registrada.', 0, 1, NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Cadastro / Base');

INSERT INTO glpi_solutiontypes (name, comment, entities_id, is_recursive, date_creation, date_mod)
SELECT 'Sem registro de solucao - Boleto', 'Classificacao analitica criada em homolog para tickets fechados sem solucao registrada.', 0, 1, NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Boleto');

INSERT INTO glpi_solutiontypes (name, comment, entities_id, is_recursive, date_creation, date_mod)
SELECT 'Sem registro de solucao - API', 'Classificacao analitica criada em homolog para tickets fechados sem solucao registrada.', 0, 1, NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - API');

INSERT INTO glpi_solutiontypes (name, comment, entities_id, is_recursive, date_creation, date_mod)
SELECT 'Sem registro de solucao - WhatsApp / SVV', 'Classificacao analitica criada em homolog para tickets fechados sem solucao registrada.', 0, 1, NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - WhatsApp / SVV');

INSERT INTO glpi_solutiontypes (name, comment, entities_id, is_recursive, date_creation, date_mod)
SELECT 'Sem registro de solucao - Recupera', 'Classificacao analitica criada em homolog para tickets fechados sem solucao registrada.', 0, 1, NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Recupera');

INSERT INTO glpi_solutiontypes (name, comment, entities_id, is_recursive, date_creation, date_mod)
SELECT 'Sem registro de solucao - Aplicativo / Software', 'Classificacao analitica criada em homolog para tickets fechados sem solucao registrada.', 0, 1, NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Aplicativo / Software');

INSERT INTO glpi_solutiontypes (name, comment, entities_id, is_recursive, date_creation, date_mod)
SELECT 'Sem registro de solucao - Regra', 'Classificacao analitica criada em homolog para tickets fechados sem solucao registrada.', 0, 1, NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Regra');

INSERT INTO glpi_solutiontypes (name, comment, entities_id, is_recursive, date_creation, date_mod)
SELECT 'Sem registro de solucao - Rede / Chip', 'Classificacao analitica criada em homolog para tickets fechados sem solucao registrada.', 0, 1, NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Rede / Chip');

INSERT INTO glpi_solutiontypes (name, comment, entities_id, is_recursive, date_creation, date_mod)
SELECT 'Sem registro de solucao - Hardware', 'Classificacao analitica criada em homolog para tickets fechados sem solucao registrada.', 0, 1, NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Hardware');

INSERT INTO glpi_solutiontypes (name, comment, entities_id, is_recursive, date_creation, date_mod)
SELECT 'Sem registro de solucao - Acesso', 'Classificacao analitica criada em homolog para tickets fechados sem solucao registrada.', 0, 1, NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Acesso');

INSERT INTO glpi_solutiontypes (name, comment, entities_id, is_recursive, date_creation, date_mod)
SELECT 'Sem registro de solucao - Comunicacao', 'Classificacao analitica criada em homolog para tickets fechados sem solucao registrada.', 0, 1, NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Comunicacao');

INSERT INTO glpi_solutiontypes (name, comment, entities_id, is_recursive, date_creation, date_mod)
SELECT 'Sem registro de solucao - Administrativo', 'Classificacao analitica criada em homolog para tickets fechados sem solucao registrada.', 0, 1, NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Administrativo');

INSERT INTO glpi_solutiontypes (name, comment, entities_id, is_recursive, date_creation, date_mod)
SELECT 'Sem registro de solucao - Sistema', 'Classificacao analitica criada em homolog para tickets fechados sem solucao registrada.', 0, 1, NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM glpi_solutiontypes WHERE name = 'Sem registro de solucao - Sistema');

INSERT INTO glpi_itilsolutions (
  itemtype,
  items_id,
  solutiontypes_id,
  solutiontype_name,
  content,
  date_creation,
  date_mod,
  users_id,
  users_id_editor,
  users_id_approval,
  status
)
SELECT
  'Ticket' AS itemtype,
  t.id AS items_id,
  st.id AS solutiontypes_id,
  st.name AS solutiontype_name,
  CONCAT(
    '<p>Classificacao analitica criada em homolog para ticket fechado sem solucao registrada no historico. ',
    'Enquadramento baseado na categoria atual do ticket: ',
    c.completename,
    '.</p>'
  ) AS content,
  NOW() AS date_creation,
  NOW() AS date_mod,
  0 AS users_id,
  0 AS users_id_editor,
  0 AS users_id_approval,
  1 AS status
FROM glpi_tickets t
JOIN glpi_itilcategories c
  ON c.id = t.itilcategories_id
JOIN glpi_solutiontypes st
  ON st.name = CASE
    WHEN c.completename = 'Triagem > Sistema > Acordo / Proposta' THEN 'Sem registro de solucao - Acordo / Proposta'
    WHEN c.completename = 'Triagem > Sistema > Negociacao' THEN 'Sem registro de solucao - Negociacao'
    WHEN c.completename = 'Triagem > Sistema > Protheus / Flex' THEN 'Sem registro de solucao - Protheus / Flex'
    WHEN c.completename = 'Triagem > Sistema > Cadastro / Base' THEN 'Sem registro de solucao - Cadastro / Base'
    WHEN c.completename = 'Triagem > Sistema > Boleto' THEN 'Sem registro de solucao - Boleto'
    WHEN c.completename = 'Triagem > Sistema > API' THEN 'Sem registro de solucao - API'
    WHEN c.completename = 'Triagem > Sistema > WhatsApp / SVV' THEN 'Sem registro de solucao - WhatsApp / SVV'
    WHEN c.completename = 'Triagem > Sistema > Recupera' THEN 'Sem registro de solucao - Recupera'
    WHEN c.completename IN ('Triagem > Sistema > Aplicativo / Software') THEN 'Sem registro de solucao - Aplicativo / Software'
    WHEN c.completename IN ('Triagem > Sistema > Regra') THEN 'Sem registro de solucao - Regra'
    WHEN c.completename LIKE 'Triagem > Rede > %' THEN 'Sem registro de solucao - Rede / Chip'
    WHEN c.completename LIKE 'Triagem > Hardware > %' THEN 'Sem registro de solucao - Hardware'
    WHEN c.completename LIKE 'Triagem > Acesso > %' THEN 'Sem registro de solucao - Acesso'
    WHEN c.completename LIKE 'Triagem > Comunicacao > %' THEN 'Sem registro de solucao - Comunicacao'
    WHEN c.completename LIKE 'Triagem > Administrativo > %' THEN 'Sem registro de solucao - Administrativo'
    ELSE 'Sem registro de solucao - Sistema'
  END
LEFT JOIN glpi_itilsolutions s
  ON s.itemtype = 'Ticket'
 AND s.items_id = t.id
WHERE s.id IS NULL
  AND t.status IN (5, 6);

SELECT
  'tickets_sem_solucao_restantes' AS indicador,
  COUNT(*) AS total
FROM glpi_tickets t
LEFT JOIN glpi_itilsolutions s
  ON s.itemtype = 'Ticket'
 AND s.items_id = t.id
WHERE s.id IS NULL;

SELECT
  st.name AS tipo_solucao,
  COUNT(*) AS total_tickets
FROM glpi_tickets t
JOIN glpi_itilsolutions s
  ON s.itemtype = 'Ticket'
 AND s.items_id = t.id
JOIN glpi_solutiontypes st
  ON st.id = s.solutiontypes_id
WHERE st.name LIKE 'Sem registro de solucao - %'
GROUP BY st.name
ORDER BY total_tickets DESC, st.name;
