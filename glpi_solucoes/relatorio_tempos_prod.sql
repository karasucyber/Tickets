USE glpidb;

SELECT
    t.id AS ticket_id,
    IFNULL(DATE_FORMAT(t.date, '%Y-%m-%d %H:%i:%s'), '') AS data_abertura,
    IFNULL(DATE_FORMAT(COALESCE(t.takeintoaccountdate, ev.first_event_date), '%Y-%m-%d %H:%i:%s'), '') AS data_primeira_resposta,
    IFNULL(DATE_FORMAT(COALESCE(t.solvedate, t.closedate), '%Y-%m-%d %H:%i:%s'), '') AS data_solucao,
    DATE_FORMAT(t.date, '%Y-%m') AS ano_mes,
    COALESCE(c.completename, '(Sem categoria)') AS categoria,
    COALESCE(st.name, '(Sem tipo)') AS tipo_solucao,
    COALESCE(
        NULLIF(TRIM(CONCAT(IFNULL(resp.firstname, ''), ' ', IFNULL(resp.realname, ''))), ''),
        resp.name,
        '(Sem responsavel)'
    ) AS responsavel,
    CASE t.status
        WHEN 1 THEN 'Novo'
        WHEN 2 THEN 'Em andamento'
        WHEN 3 THEN 'Planejado'
        WHEN 4 THEN 'Pendente'
        WHEN 5 THEN 'Solucionado'
        WHEN 6 THEN 'Fechado'
        ELSE CONCAT('Status ', t.status)
    END AS status_label,
    REPLACE(REPLACE(REPLACE(IFNULL(t.name, ''), CHAR(9), ' '), CHAR(10), ' '), CHAR(13), ' ') AS titulo_ticket,
    CASE
        WHEN COALESCE(t.takeintoaccountdate, ev.first_event_date) IS NOT NULL
        THEN ROUND(TIMESTAMPDIFF(MINUTE, t.date, COALESCE(t.takeintoaccountdate, ev.first_event_date)) / 60, 2)
        ELSE ''
    END AS horas_primeira_resposta,
    CASE
        WHEN COALESCE(t.solvedate, t.closedate) IS NOT NULL
        THEN ROUND(TIMESTAMPDIFF(MINUTE, t.date, COALESCE(t.solvedate, t.closedate)) / 60, 2)
        ELSE ''
    END AS horas_solucao
FROM glpi_tickets t
LEFT JOIN glpi_itilcategories c
    ON c.id = t.itilcategories_id
LEFT JOIN (
    SELECT
        items_id,
        MIN(event_date) AS first_event_date
    FROM (
        SELECT items_id, date AS event_date
        FROM glpi_itilfollowups
        WHERE itemtype = 'Ticket'

        UNION ALL

        SELECT tickets_id AS items_id, COALESCE(begin, date) AS event_date
        FROM glpi_tickettasks

        UNION ALL

        SELECT items_id, date_creation AS event_date
        FROM glpi_itilsolutions
        WHERE itemtype = 'Ticket'
    ) events
    GROUP BY items_id
) ev
    ON ev.items_id = t.id
LEFT JOIN (
    SELECT
        s.items_id,
        s.solutiontypes_id,
        s.users_id
    FROM glpi_itilsolutions s
    JOIN (
        SELECT items_id, MAX(id) AS max_id
        FROM glpi_itilsolutions
        WHERE itemtype = 'Ticket'
        GROUP BY items_id
    ) lm
        ON lm.items_id = s.items_id
       AND lm.max_id = s.id
    WHERE s.itemtype = 'Ticket'
) last_solution
    ON last_solution.items_id = t.id
LEFT JOIN glpi_solutiontypes st
    ON st.id = last_solution.solutiontypes_id
LEFT JOIN (
    SELECT
        tickets_id,
        MIN(users_id) AS users_id
    FROM glpi_tickets_users
    WHERE type = 2
    GROUP BY tickets_id
) assignee
    ON assignee.tickets_id = t.id
LEFT JOIN glpi_users resp
    ON resp.id = CASE
        WHEN COALESCE(last_solution.users_id, 0) <> 0 THEN last_solution.users_id
        WHEN COALESCE(assignee.users_id, 0) <> 0 THEN assignee.users_id
        ELSE NULL
    END
WHERE t.is_deleted = 0
ORDER BY t.date DESC, t.id DESC;
