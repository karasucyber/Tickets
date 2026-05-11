USE glpidb_homolog;

SELECT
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
    COUNT(DISTINCT t.id) AS total_tickets,
    ROUND((COUNT(DISTINCT t.id) * 100.0) / totals.total_geral, 2) AS percentual_total
FROM glpi_tickets t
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
CROSS JOIN (
    SELECT COUNT(*) AS total_geral
    FROM glpi_tickets
) totals
GROUP BY
    COALESCE(c.completename, '(Sem categoria)'),
    CASE
        WHEN c.completename LIKE 'Triagem > % > %' THEN SUBSTRING_INDEX(SUBSTRING_INDEX(c.completename, ' > ', 2), ' > ', -1)
        WHEN c.completename LIKE 'Triagem > %' THEN SUBSTRING_INDEX(c.completename, ' > ', -1)
        ELSE c.completename
    END,
    CASE
        WHEN c.completename LIKE 'Triagem > % > %' THEN SUBSTRING_INDEX(c.completename, ' > ', -1)
        ELSE NULL
    END,
    CASE
        WHEN st.name IS NOT NULL THEN st.name
        WHEN t.status IN (1, 2, 3, 4) THEN 'Em atendimento / sem solucao registrada'
        ELSE 'Fechado / sem solucao registrada'
    END,
    totals.total_geral
ORDER BY total_tickets DESC, categoria, tipo_solucao;
