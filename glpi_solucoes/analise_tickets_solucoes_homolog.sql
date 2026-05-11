-- Base: glpidb_homolog
-- Objetivo: revisar tickets com categoria/solucao e apoiar validacao da nova taxonomia

USE glpidb_homolog;

-- 1) Revisao detalhada dos tickets com fechamento
-- Dica: para revisar o residual, descomente o filtro em st.name
SELECT
    t.id AS ticket_id,
    DATE(t.date) AS data_abertura,
    t.status AS status_ticket,
    e.completename AS entidade,
    cat.completename AS categoria,
    st.name AS tipo_solucao,
    t.name AS titulo_ticket,
    REPLACE(REPLACE(REPLACE(REPLACE(s.content, '&#60;', '<'), '&#62;', '>'), '&nbsp;', ' '), '\r', ' ') AS texto_solucao,
    u.name AS tecnico_solucao,
    s.date_creation AS data_solucao
FROM glpi_itilsolutions s
JOIN glpi_tickets t
    ON t.id = s.items_id
   AND s.itemtype = 'Ticket'
LEFT JOIN glpi_solutiontypes st
    ON st.id = s.solutiontypes_id
LEFT JOIN glpi_itilcategories cat
    ON cat.id = t.itilcategories_id
LEFT JOIN glpi_entities e
    ON e.id = t.entities_id
LEFT JOIN glpi_users u
    ON u.id = s.users_id
WHERE 1 = 1
-- AND st.name = 'Fechamento sem detalhamento tecnico'
ORDER BY s.date_creation DESC, t.id DESC;

-- 2) Quantidade por categoria x tipo de solucao
SELECT
    COALESCE(cat.completename, '(Sem categoria)') AS categoria,
    COALESCE(st.name, '(Sem tipo de solucao)') AS tipo_solucao,
    COUNT(*) AS total_tickets
FROM glpi_itilsolutions s
JOIN glpi_tickets t
    ON t.id = s.items_id
   AND s.itemtype = 'Ticket'
LEFT JOIN glpi_solutiontypes st
    ON st.id = s.solutiontypes_id
LEFT JOIN glpi_itilcategories cat
    ON cat.id = t.itilcategories_id
GROUP BY
    COALESCE(cat.completename, '(Sem categoria)'),
    COALESCE(st.name, '(Sem tipo de solucao)')
ORDER BY total_tickets DESC, categoria, tipo_solucao;

-- 3) Ranking dos tipos de solucao
SELECT
    st.name AS tipo_solucao,
    COUNT(*) AS total_tickets
FROM glpi_itilsolutions s
JOIN glpi_solutiontypes st
    ON st.id = s.solutiontypes_id
JOIN glpi_tickets t
    ON t.id = s.items_id
   AND s.itemtype = 'Ticket'
GROUP BY st.name
ORDER BY total_tickets DESC, st.name;

-- 4) Fila de revisao do residual generico
SELECT
    t.id AS ticket_id,
    DATE(t.date) AS data_abertura,
    cat.completename AS categoria,
    st.name AS tipo_solucao,
    t.name AS titulo_ticket,
    REPLACE(REPLACE(REPLACE(REPLACE(s.content, '&#60;', '<'), '&#62;', '>'), '&nbsp;', ' '), '\r', ' ') AS texto_solucao,
    s.date_creation AS data_solucao
FROM glpi_itilsolutions s
JOIN glpi_tickets t
    ON t.id = s.items_id
   AND s.itemtype = 'Ticket'
LEFT JOIN glpi_solutiontypes st
    ON st.id = s.solutiontypes_id
LEFT JOIN glpi_itilcategories cat
    ON cat.id = t.itilcategories_id
WHERE st.name = 'Fechamento sem detalhamento tecnico'
ORDER BY s.date_creation DESC, t.id DESC;
