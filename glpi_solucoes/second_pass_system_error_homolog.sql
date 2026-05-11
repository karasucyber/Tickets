USE glpidb_homolog;

SET @ts = DATE_FORMAT(NOW(), '%Y%m%d_%H%i%s');
SET @backup_sql = CONCAT(
  'CREATE TABLE glpi_tickets_system_error_second_pass_backup_', @ts,
  ' AS SELECT t.id, t.itilcategories_id FROM glpi_tickets t
     JOIN glpi_itilcategories c ON c.id = t.itilcategories_id
    WHERE c.completename = ''Triagem > Sistema > Erro'';'
);
PREPARE stmt_backup FROM @backup_sql;
EXECUTE stmt_backup;
DEALLOCATE PREPARE stmt_backup;

UPDATE glpi_tickets t
JOIN (
  SELECT
    src.ticket_id,
    cat.id AS new_category_id
  FROM (
    SELECT
      base.ticket_id,
      CASE
        WHEN base.txt LIKE '%mouse%' THEN 'Triagem > Hardware > Mouse'
        WHEN base.txt LIKE '%teclado%' THEN 'Triagem > Hardware > Teclado'
        WHEN base.txt LIKE '%monitor%' OR base.txt LIKE '%outra tela%' OR base.txt LIKE '% tv %' THEN 'Triagem > Hardware > Monitor'
        WHEN base.txt LIKE '%impressora%' OR base.txt LIKE '%scanner%' OR base.txt LIKE '%scaner%' THEN 'Triagem > Hardware > Impressora'
        WHEN base.txt LIKE '%headset%' OR base.txt LIKE '%headfone%' OR base.txt LIKE '%microfone%' OR base.txt LIKE '%camera%' OR base.txt LIKE '%webcam%' THEN 'Triagem > Hardware > Headset'
        WHEN base.txt LIKE '%lentidao%' OR base.txt LIKE '%travad%' OR base.txt LIKE '%desempenho%' THEN 'Triagem > Hardware > Lentidao'
        WHEN base.txt LIKE '%nao liga%' OR base.txt LIKE '%não liga%' OR base.txt LIKE '%desligando%' OR base.txt LIKE '%tomada%' OR base.txt LIKE '%filtro de linha%' OR base.txt LIKE '%computador%' OR base.txt LIKE '%maquina%' OR base.txt LIKE '%máquina%' OR base.txt LIKE '%notebook%' OR base.txt LIKE '% pc %' THEN 'Triagem > Hardware > Erro'

        WHEN base.txt LIKE '%vpn%' THEN 'Triagem > Rede > VPN'
        WHEN base.txt LIKE '%chip%' THEN 'Triagem > Rede > Chip'
        WHEN base.txt LIKE '%internet%' OR base.txt LIKE '%conexao%' OR base.txt LIKE '%conexão%' OR base.txt LIKE '%cliga%' OR base.txt LIKE '%site%' THEN 'Triagem > Rede > Internet'

        WHEN base.txt LIKE '%ligacao%' OR base.txt LIKE '%ligação%' OR base.txt LIKE '%telefone%' OR base.txt LIKE '%discador%' THEN 'Triagem > Comunicacao > Ligacao'
        WHEN base.txt LIKE '%audio%' OR base.txt LIKE '%áudio%' THEN 'Triagem > Comunicacao > Audio'

        WHEN (base.txt LIKE '%protheus%' OR base.txt LIKE '%flex%') AND (base.txt LIKE '%login%' OR base.txt LIKE '%senha%' OR base.txt LIKE '%acesso%') THEN 'Triagem > Acesso > Protheus / Flex'
        WHEN base.txt LIKE '%recupera%' AND (base.txt LIKE '%login%' OR base.txt LIKE '%senha%' OR base.txt LIKE '%acesso%') THEN 'Triagem > Acesso > Recupera'
        WHEN base.txt LIKE '%citrix%' OR base.txt LIKE '%login%' OR base.txt LIKE '%senha%' OR base.txt LIKE '%desbloq%' OR base.txt LIKE '%autentic%' OR base.txt LIKE '%2 fatores%' OR base.txt LIKE '%dois fatores%' THEN 'Triagem > Acesso > Reset de senha'
        WHEN base.txt LIKE '%e-mail%' OR base.txt LIKE '%email%' OR base.txt LIKE '%outlook%' THEN 'Triagem > Acesso > E-mail'
        WHEN base.txt LIKE '%pasta%' OR base.txt LIKE '%planilha%' OR base.txt LIKE '%permiss%' OR base.txt LIKE '%libera%' OR base.txt LIKE '%mapeada%' THEN 'Triagem > Acesso > Permissao'

        WHEN base.txt LIKE '%api%' OR base.txt LIKE '%porto%' OR base.solution_type IN ('Ajuste de API / integracao', 'Atualizacao aplicada', 'Acionamento de terceiro') THEN 'Triagem > Sistema > API'
        WHEN base.txt LIKE '%protheus%' OR base.txt LIKE '%flex%' THEN 'Triagem > Sistema > Protheus / Flex'
        WHEN base.txt LIKE '%recupera%' OR base.txt LIKE '%portal home%' THEN 'Triagem > Sistema > Recupera'
        WHEN base.txt LIKE '%regra%' OR base.txt LIKE '%erro 14%' OR base.txt LIKE '%checkbox%' OR base.txt LIKE '%check box%' THEN 'Triagem > Sistema > Regra'
        WHEN base.txt LIKE '%whatsapp%' OR base.txt LIKE '%hosanna%' OR base.txt LIKE '%hossana%' OR base.txt LIKE '%tabula%' OR base.txt LIKE '%template%' OR base.txt LIKE '%templete%' OR base.txt LIKE '%campanha%' OR base.txt LIKE '%meta%' OR base.txt LIKE '%mensagens autom%' OR base.txt LIKE '%evollo%' OR base.txt LIKE '%rcs%' OR base.txt LIKE '%wpp%' OR base.txt LIKE '%wtt%' OR base.txt LIKE '%svv%' THEN 'Triagem > Sistema > WhatsApp / SVV'
        WHEN base.txt LIKE '%sinistro cadastrado%' OR base.txt LIKE '%fora da base%' OR base.txt LIKE '%base de cobr%' OR base.txt LIKE '%cadastro%' OR base.txt LIKE '%cadastr%' OR base.txt LIKE '%sinistro não encontrado%' OR base.txt LIKE '%sinistro nao encontrado%' OR base.txt LIKE '%relatorio%' OR base.txt LIKE '%relatório%' OR base.txt LIKE '%nao veio para cadastro%' OR base.txt LIKE '%não veio para cadastro%' THEN 'Triagem > Sistema > Cadastro / Base'
        WHEN base.txt LIKE '%boleto%' OR base.txt LIKE '%titulo%' OR base.txt LIKE '%título%' OR base.txt LIKE '%vencimento%' THEN 'Triagem > Sistema > Boleto'
        WHEN base.txt LIKE '%acordo%' OR base.txt LIKE '%negocia%' OR base.txt LIKE '%parcela%' OR base.txt LIKE '%calculo%' OR base.txt LIKE '%cálculo%' OR base.txt LIKE '%simular%' OR base.txt LIKE '%valores%' OR base.txt LIKE '%indeniza%' OR base.solution_type IN ('Regularizacao de acordo / negociacao') THEN 'Triagem > Sistema > Negociacao'
        WHEN base.txt LIKE '%sac%' OR base.txt LIKE '%web agente%' OR base.txt LIKE '%ponto%' OR base.txt LIKE '%aplicativo%' OR base.txt LIKE '%software%' OR base.txt LIKE '%notifica%' THEN 'Triagem > Sistema > Aplicativo / Software'

        WHEN base.txt LIKE '%valor%' OR base.txt LIKE '%ressarcimento%' OR base.solution_type = 'Ajuste de valor' THEN 'Triagem > Administrativo > Ajuste de valor'
        WHEN base.txt LIKE '%solicit%' OR base.txt LIKE '%mudan%' OR base.txt LIKE '%apoio%' OR base.txt LIKE '%gaveteiro%' OR base.txt LIKE '%pen drive%' OR base.txt LIKE '%celular corporativo%' OR base.txt LIKE '%teste%' THEN 'Triagem > Administrativo > Solicitacao'

        WHEN base.is_numeric_title = 1 THEN 'Triagem > Sistema > Acordo / Proposta'
        ELSE 'Triagem > Sistema > Erro'
      END AS proposed_category
    FROM (
      SELECT
        t.id AS ticket_id,
        LOWER(CONCAT(
          IFNULL(t.name, ''), ' ',
          IFNULL(ls.content, ''), ' ',
          IFNULL(ls.solution_type, '')
        )) AS txt,
        COALESCE(ls.solution_type, '') AS solution_type,
        CASE
          WHEN LOWER(TRIM(IFNULL(t.name, ''))) REGEXP '^[0-9 /\\\\.-]+$' THEN 1
          ELSE 0
        END AS is_numeric_title
      FROM glpi_tickets t
      JOIN glpi_itilcategories c
        ON c.id = t.itilcategories_id
      LEFT JOIN (
        SELECT
          s.items_id,
          s.content,
          COALESCE(st.name, '') AS solution_type
        FROM glpi_itilsolutions s
        LEFT JOIN glpi_solutiontypes st
          ON st.id = s.solutiontypes_id
        JOIN (
          SELECT items_id, MAX(id) AS max_id
          FROM glpi_itilsolutions
          WHERE itemtype = 'Ticket'
          GROUP BY items_id
        ) lm
          ON lm.items_id = s.items_id
         AND lm.max_id = s.id
        WHERE s.itemtype = 'Ticket'
      ) ls
        ON ls.items_id = t.id
      WHERE c.completename = 'Triagem > Sistema > Erro'
    ) base
  ) src
  JOIN glpi_itilcategories cat
    ON cat.completename = src.proposed_category
  WHERE src.proposed_category <> 'Triagem > Sistema > Erro'
) mapped
  ON mapped.ticket_id = t.id
SET t.itilcategories_id = mapped.new_category_id;

SELECT
  c.completename AS categoria,
  COUNT(*) AS total
FROM glpi_tickets t
JOIN glpi_itilcategories c
  ON c.id = t.itilcategories_id
GROUP BY c.completename
ORDER BY total DESC, c.completename;
