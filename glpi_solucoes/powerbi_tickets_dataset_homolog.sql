USE glpidb_homolog;

SELECT
    t.id AS ticket_id,
    t.name AS titulo_ticket,
    t.date AS data_abertura,
    DATE_FORMAT(t.date, '%Y-%m') AS ano_mes,
    DATE(t.date) AS data_abertura_dia,
    CASE t.status
        WHEN 1 THEN 'Novo'
        WHEN 2 THEN 'Em atendimento (atribuido)'
        WHEN 3 THEN 'Em atendimento (planejado)'
        WHEN 4 THEN 'Pendente'
        WHEN 5 THEN 'Solucionado'
        WHEN 6 THEN 'Fechado'
        ELSE CONCAT('Status ', t.status)
    END AS status_ticket,
    e.completename AS entidade,
    COALESCE(c.completename, '(Sem categoria)') AS categoria,
    CASE
        WHEN c.completename LIKE 'Triagem > % > %' THEN SUBSTRING_INDEX(SUBSTRING_INDEX(c.completename, ' > ', 2), ' > ', -1)
        WHEN c.completename LIKE 'Triagem > %' THEN SUBSTRING_INDEX(c.completename, ' > ', -1)
        ELSE c.completename
    END AS categoria_nivel_1,
    CASE
        WHEN c.completename LIKE 'Triagem > % > %' THEN SUBSTRING_INDEX(c.completename, ' > ', -1)
        ELSE NULL
    END AS categoria_nivel_2,
    CASE
        WHEN st.name IS NOT NULL THEN st.name
        WHEN t.status IN (1, 2, 3, 4) THEN 'Em atendimento / sem solucao registrada'
        ELSE 'Fechado / sem solucao registrada'
    END AS tipo_solucao,
    s.date_creation AS data_solucao,
    CASE
        WHEN s.content IS NULL THEN NULL
        ELSE REPLACE(REPLACE(REPLACE(REPLACE(s.content, '&#60;', '<'), '&#62;', '>'), '&nbsp;', ' '), '\r', ' ')
    END AS texto_solucao,
    u.name AS tecnico_solucao,
    t.urgency AS urgencia_id,
    t.impact AS impacto_id,
    t.priority AS prioridade_id
FROM glpi_tickets t
LEFT JOIN glpi_entities e
    ON e.id = t.entities_id
LEFT JOIN glpi_itilcategories c
    ON c.id = t.itilcategories_id
LEFT JOIN (
    SELECT s1.*
    FROM glpi_itilsolutions s1
    JOIN (
        SELECT items_id, MAX(id) AS max_id
        FROM glpi_itilsolutions
        WHERE itemtype = 'Ticket'
        GROUP BY items_id
    ) last_s
        ON last_s.items_id = s1.items_id
       AND last_s.max_id = s1.id
    WHERE s1.itemtype = 'Ticket'
) s
    ON s.items_id = t.id
LEFT JOIN glpi_solutiontypes st
    ON st.id = s.solutiontypes_id
LEFT JOIN glpi_users u
    ON u.id = s.users_id
ORDER BY t.id DESC;
