# Contexto GLPI Homolog - 2026-05-10

## Objetivo
Organizar a homolog do GLPI para:
- corrigir a triagem
- separar triagem de solução
- preparar a base para relatório gerencial
- viabilizar Power BI e relatórios por período

## Ambiente
- Servidor: `192.168.0.60`
- SSH usuário: `help_ti`
- SSH senha: `panama2014!`
- Pasta homolog segura: `/var/www/html/glpi_homolog`
- Alias homolog ajustado: `/var/www/html/glpi-homolog`
- Banco homolog: `glpidb_homolog`
- Banco produção: `glpidb`

## Credenciais de banco
### Aplicação GLPI
- Host: `localhost`
- Banco: `glpidb_homolog`
- Usuário: `glpiuser`
- Senha: `senhaforte`

### Leitura externa para análise / Power BI
- Host: `192.168.0.60`
- Porta: `3306`
- Banco: `glpidb_homolog`
- Usuário: `glpi_homolog_ro`
- Senha: `Homolog@2026#BI`
- Permissões: `SELECT`, `SHOW VIEW`

## O que foi feito
### 1. Homolog real criada
- Produção copiada para homolog
- `glpidb` copiado para `glpidb_homolog`
- arquivos sincronizados para `/var/www/html/glpi_homolog`
- notificações desligadas na homolog
- rota insegura `glpi-homolog` neutralizada para não apontar mais para produção

### 2. Usuário de homolog corrigido
- Usuário GLPI: `kaua.souza`
- Senha: `Mudar@#123`
- Problema corrigido:
  - estava apagado (`is_deleted = 1`)
  - perfil/entidade ajustados

### 3. Triagem reorganizada
Árvore nova criada e mantida como padrão na homolog:
- `Triagem > Hardware > Mouse`
- `Triagem > Hardware > Teclado`
- `Triagem > Hardware > Monitor`
- `Triagem > Hardware > Headset`
- `Triagem > Hardware > Impressora`
- `Triagem > Hardware > Lentidao`
- `Triagem > Hardware > Erro`
- `Triagem > Sistema > Acordo / Proposta`
- `Triagem > Sistema > API`
- `Triagem > Sistema > Aplicativo / Software`
- `Triagem > Sistema > Boleto`
- `Triagem > Sistema > Cadastro / Base`
- `Triagem > Sistema > Consistencia de dados`
- `Triagem > Sistema > Gravacao`
- `Triagem > Sistema > Negociacao`
- `Triagem > Sistema > Protheus / Flex`
- `Triagem > Sistema > Recupera`
- `Triagem > Sistema > Regra`
- `Triagem > Sistema > WhatsApp / SVV`
- `Triagem > Sistema > Erro`
- `Triagem > Acesso > Computador`
- `Triagem > Acesso > Criacao`
- `Triagem > Acesso > Permissao`
- `Triagem > Acesso > Protheus / Flex`
- `Triagem > Acesso > Recupera`
- `Triagem > Acesso > E-mail`
- `Triagem > Acesso > Reset de senha`
- `Triagem > Acesso > VPN`
- `Triagem > Rede > Internet`
- `Triagem > Rede > VPN`
- `Triagem > Rede > Portal / Site`
- `Triagem > Rede > Chip`
- `Triagem > Comunicacao > E-mail`
- `Triagem > Comunicacao > WhatsApp`
- `Triagem > Comunicacao > Ligacao`
- `Triagem > Comunicacao > Audio`
- `Triagem > Administrativo > Ajuste de valor`
- `Triagem > Administrativo > Solicitacao`

### 4. Categorias órfãs corrigidas
- Tickets sem categoria válida antes: `1775`
- Tickets sem categoria válida depois: `0`

Backups importantes:
- `glpi_tickets_orphan_categories_backup_20260510_213452`
- `glpi_tickets_system_error_second_pass_backup_20260510_215807`

### 5. Segunda passada de categorias
O bloco `Triagem > Sistema > Erro` foi refinado:
- antes: `1244`
- depois: `260`

Redistribuição principal:
- `Triagem > Sistema > Acordo / Proposta`: `1017`
- `Triagem > Sistema > Erro`: `260`
- `Triagem > Sistema > Negociacao`: `93`
- `Triagem > Sistema > Protheus / Flex`: `61`

### 6. Tipos de solução reorganizados
Tipos principais criados/ajustados:
- `Orientacao ao usuario`
- `Ajuste de configuracao`
- `Atualizacao aplicada`
- `Correcao de regra`
- `Correcao de dados / base`
- `Reprocessamento executado`
- `Ajuste de API / integracao`
- `Acionamento de terceiro`
- `Criacao de acesso`
- `Ajuste de permissao`
- `Reset de senha / desbloqueio`
- `Instalacao / atualizacao de software`
- `Regeneracao de boleto`
- `Ajuste de valor`
- `Troca por defeito`
- `Troca por mau uso`
- `Entrega ou substituicao de item`
- `Reconexao / restabelecimento`
- `Aberto incorretamente`
- `Informacao insuficiente`
- `Encerrado sem interacao`
- `Regularizacao de acordo / negociacao`
- `Analise / validacao`
- `Aguardando prazo externo`
- `Manutencao preventiva de equipamento`
- `Configuracao de periferico`
- `Sem falha identificada`
- `Direcionamento para area responsavel`
- `Ajuste de comunicacao / campanha`
- `Fechamento sem detalhamento tecnico`

### 7. Legado sem solução tratado
Antes:
- `Nao classificado (legado)` e muitos fechamentos sem enquadramento real

Depois:
- `Nao classificado (legado)` removido
- sem solução fechada foi enquadrado de forma analítica

Soluções analíticas criadas:
- `Sem registro de solucao - Acordo / Proposta`
- `Sem registro de solucao - Negociacao`
- `Sem registro de solucao - Protheus / Flex`
- `Sem registro de solucao - Cadastro / Base`
- `Sem registro de solucao - Boleto`
- `Sem registro de solucao - API`
- `Sem registro de solucao - WhatsApp / SVV`
- `Sem registro de solucao - Recupera`
- `Sem registro de solucao - Aplicativo / Software`
- `Sem registro de solucao - Regra`
- `Sem registro de solucao - Rede / Chip`
- `Sem registro de solucao - Hardware`
- `Sem registro de solucao - Acesso`
- `Sem registro de solucao - Comunicacao`
- `Sem registro de solucao - Administrativo`
- `Sem registro de solucao - Sistema`

Estado mais recente desse bloco:
- `Sem registro de solucao - Acordo / Proposta`: `1038`
- `Sem registro de solucao - Sistema`: `39`
- `Sem registro de solucao - Negociacao`: `35`
- `Sem registro de solucao - Hardware`: `33`
- `Sem registro de solucao - Cadastro / Base`: `24`
- `Sem registro de solucao - WhatsApp / SVV`: `10`
- `Sem registro de solucao - Recupera`: `10`

Restam sem solução apenas tickets abertos:
- `65`

Backups importantes:
- `glpi_solutiontypes_refine_backup_20260510_210229`
- `glpi_itilsolutions_refine_backup_20260510_210229`
- `glpi_itilsolutions_refine2_backup_20260510_210431`
- `glpi_itilsol_refsys_bkp_20260510_221811`

## Views criadas na homolog
### Views detalhadas
- `vw_powerbi_tickets`
- `vw_powerbi_tickets_categoria_solucao`

### Views resumidas
- `vw_powerbi_resumo_solucoes`
- `vw_powerbi_resumo_categorias`

### Views resumidas por período
- `vw_powerbi_resumo_solucoes_periodo`
- `vw_powerbi_resumo_categorias_periodo`

## ODBC na máquina local
ODBC configurado:
- DSN: `GLPI_HOMOLOG`
- Driver: `MySQL ODBC 3.51 Driver`

Observação importante:
- a conexão funciona
- o driver é antigo
- o Navigator do Power BI enxerga o banco, mas não lista direito tabelas/views
- o caminho funcional foi usar SQL direta no campo `Instrução SQL`

## SQLs úteis para Power BI
### Base detalhada
```sql
SELECT * FROM vw_powerbi_tickets
```

### Resumo categoria x solução
```sql
SELECT * FROM vw_powerbi_tickets_categoria_solucao
```

### Resumo de soluções
```sql
SELECT * FROM vw_powerbi_resumo_solucoes
```

### Resumo de categorias
```sql
SELECT * FROM vw_powerbi_resumo_categorias
```

### Soluções por período
```sql
SELECT * FROM vw_powerbi_resumo_solucoes_periodo
```

### Categorias por período
```sql
SELECT * FROM vw_powerbi_resumo_categorias_periodo
```

## HTML gerado
Relatório HTML por período:
- `C:\Users\marqu\Desktop\ProjetoPessoais\QuantKernel-RS\outputs\glpi_solucoes\relatorio_periodo_tickets.html`

Esse HTML tem:
- filtro por período
- cards
- ranking de categoria
- ranking de solução
- evolução mensal

## Arquivos principais gerados localmente
Todos estes ficaram em:
- `C:\Users\marqu\Desktop\ProjetoPessoais\QuantKernel-RS\outputs\glpi_solucoes`

Arquivos principais:
- `triagem_homolog_proposta.csv`
- `tipos_solucao_homolog_proposta.csv`
- `analise_tickets_solucoes_homolog.sql`
- `fix_orphan_categories_homolog.sql`
- `second_pass_system_error_homolog.sql`
- `classify_closed_without_solution_homolog.sql`
- `refine_sem_registro_sistema_homolog.sql`
- `powerbi_tickets_dataset_homolog.sql`
- `powerbi_tickets_resumo_categoria_solucao_homolog.sql`
- `powerbi_medidas_tickets_homolog.dax`
- `powerbi_tema_tickets_homolog.json`
- `powerbi_projeto_tickets_homolog.md`
- `vw_powerbi_tickets.csv`
- `vw_powerbi_tickets_categoria_solucao.csv`
- `relatorio_periodo_tickets.html`

## PBIX
Arquivo PBIX mencionado:
- `C:\Users\marqu\Documents\TicketsGlpi.pbix`

Backup criado:
- `C:\Users\marqu\Documents\TicketsGlpi.backup_20260510_2230.pbix`

Observação:
- não foi feita edição estrutural confiável do `.pbix` por automação
- o caminho seguro ficou:
  - ODBC `GLPI_HOMOLOG`
  - SQL direto nas views
  - ou importação dos CSVs

## Próximos passos recomendados
1. Validar a taxonomia na empresa com operação/gestão.
2. Renomear `Sistema > Acordo / Proposta` se quiser algo mais claro, como:
   - `Sistema > Acordos e Propostas`
3. No Power BI:
   - conectar via SQL direta nas views
   - montar visuais de categoria, solução e período
4. Se quiser atualização automática robusta:
   - trocar o driver ODBC antigo por MySQL ODBC 8.x
   - ou usar gateway / fonte mais estável

## Nota sobre contexto do Codex
Importante para amanhã:
- este contexto não “vai junto” automaticamente para outra máquina ou outra thread
- cada máquina / ambiente / conversa tem seu próprio contexto
- ou seja, não dá para contar que o Codex web ou outro desktop “lembre” tudo sozinho

O jeito certo de retomar é:
- abrir este `.md`
- apontar os arquivos gerados
- passar o caminho da pasta
- e, se necessário, reenviar as credenciais e decisões principais

Em resumo:
- sim, há isolamento por máquina/thread
- não assuma memória compartilhada entre ambientes
- este arquivo é o handoff para continuar rápido amanhã
