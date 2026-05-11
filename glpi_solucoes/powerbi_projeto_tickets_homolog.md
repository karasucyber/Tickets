**Base**
Use a consulta [powerbi_tickets_dataset_homolog.sql](C:/Users/marqu/Desktop/ProjetoPessoais/QuantKernel-RS/outputs/glpi_solucoes/powerbi_tickets_dataset_homolog.sql) via ODBC `GLPI_HOMOLOG`.

Nome sugerido da tabela no Power BI:
- `Tickets`

Arquivos de apoio:
- medidas DAX: [powerbi_medidas_tickets_homolog.dax](C:/Users/marqu/Desktop/ProjetoPessoais/QuantKernel-RS/outputs/glpi_solucoes/powerbi_medidas_tickets_homolog.dax)
- tema: [powerbi_tema_tickets_homolog.json](C:/Users/marqu/Desktop/ProjetoPessoais/QuantKernel-RS/outputs/glpi_solucoes/powerbi_tema_tickets_homolog.json)
- resumo categoria x solução: [powerbi_tickets_resumo_categoria_solucao_homolog.sql](C:/Users/marqu/Desktop/ProjetoPessoais/QuantKernel-RS/outputs/glpi_solucoes/powerbi_tickets_resumo_categoria_solucao_homolog.sql)

**Páginas**
1. Visão Geral
- Cards:
  - `Total Tickets`
  - `Tickets Fechados`
  - `Tickets Em Atendimento`
  - `Percentual Fechados`
  - `Tickets Com Solucao Real`
  - `Tickets Com Solucao Sintetica`
- Gráfico de colunas:
  - eixo: `categoria_nivel_1`
  - valores: `Total Tickets`
- Gráfico de linha:
  - eixo: `ano_mes`
  - valores: `Total Tickets`
- Rosca:
  - legenda: `status_ticket`
  - valores: `Total Tickets`

2. Categorias
- Barra horizontal:
  - eixo: `categoria`
  - valores: `Total Tickets`
  - filtro visual: Top N 15 por `Total Tickets`
- Matriz:
  - linhas: `categoria_nivel_1`, `categoria_nivel_2`
  - valores: `Total Tickets`
- Segmentadores:
  - `status_ticket`
  - `ano_mes`

3. Soluções
- Barra horizontal:
  - eixo: `tipo_solucao`
  - valores: `Total Tickets`
  - filtro visual: Top N 20 por `Total Tickets`
- Rosca:
  - legenda: `tipo_solucao`
  - valores: `Total Tickets`
- Cards:
  - `Tickets Sem Solucao Registrada`
  - `Percentual Sem Solucao`

4. Categoria x Solução
- Matriz:
  - linhas: `categoria_nivel_1`, `categoria`
  - colunas: `tipo_solucao`
  - valores: `Total Tickets`
- Heatmap visual equivalente:
  - usar matriz com formatação condicional por cor de fundo

5. Operacional
- Tabela:
  - `ticket_id`
  - `data_abertura`
  - `status_ticket`
  - `categoria`
  - `tipo_solucao`
  - `titulo_ticket`
  - `tecnico_solucao`
- Segmentadores:
  - `categoria_nivel_1`
  - `tipo_solucao`
  - `status_ticket`
  - `ano_mes`

**Filtros Globais**
- `ano_mes`
- `status_ticket`
- `categoria_nivel_1`

**Visuais Mais Importantes**
- Top categorias
- Top soluções
- Evolução mensal
- Categoria x solução
- Fechados x em atendimento

**Leitura Gerencial**
- Se `Sistema > Acordo / Proposta` continuar dominante, isso aponta forte volume no processo de negociação.
- Se `Sem registro de solucao - ...` ainda aparecer muito, isso mostra legado sem fechamento padronizado.
- `Categoria x Solução` vai ser o visual mais útil para enxergar onde a operação mais atua.

**Ordem de Montagem**
1. carregar o tema JSON
2. importar a query detalhada
3. criar as medidas DAX
4. montar a página `Visão Geral`
5. montar `Categorias`
6. montar `Soluções`
7. montar `Categoria x Solução`
8. montar `Operacional`
