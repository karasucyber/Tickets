USE glpidb_homolog;

SELECT
    CASE
        WHEN st.name IS NOT NULL THEN st.name
        WHEN t.status IN (1, 2, 3, 4) THEN 'Em atendimento / sem solucao registrada'
        ELSE 'Fechado / sem solucao registrada'
    END AS classificacao_solucao,
    COUNT(DISTINCT t.id) AS total_tickets,
    ROUND((COUNT(DISTINCT t.id) * 100.0) / totals.total_geral, 2) AS percentual
FROM glpi_tickets t
LEFT JOIN (
    SELECT
        s.items_id,
        s.solutiontypes_id,
        ROW_NUMBER() OVER (PARTITION BY s.items_id ORDER BY s.id DESC) AS rn
    FROM glpi_itilsolutions s
    WHERE s.itemtype = 'Ticket'
) last_solution
    ON last_solution.items_id = t.id
   AND last_solution.rn = 1
LEFT JOIN glpi_solutiontypes st
    ON st.id = last_solution.solutiontypes_id
CROSS JOIN (
    SELECT COUNT(*) AS total_geral
    FROM glpi_tickets
) totals
GROUP BY
    CASE
        WHEN st.name IS NOT NULL THEN st.name
        WHEN t.status IN (1, 2, 3, 4) THEN 'Em atendimento / sem solucao registrada'
        ELSE 'Fechado / sem solucao registrada'
    END,
    totals.total_geral
ORDER BY total_tickets DESC, classificacao_solucao;
