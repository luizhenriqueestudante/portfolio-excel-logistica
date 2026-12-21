# Portfólio — Logística e Gerenciamento de Estoques

Projetos de Excel, Power BI, SQL e Python para Logística e Gerenciamento de Estoques / Abastecimento, com dados fictícios realistas de supermercado: controle de validade (FEFO), ruptura, giro, cobertura e valor em estoque.

**Autor:** Luiz Henrique Rodrigues — Ribeirão Preto (SP)
**Perfil:** Logística e Gerenciamento de Estoques | 14 anos em varejo supermercadista | Abastecimento, FEFO, Excel, Power BI, SQL e Python

## Projetos

### 1. Controle de Estoque e Validade (PEPS / Giro)
`01-controle-estoque-validade-peps-giro.xlsx` · `.ods`

Controle de estoque e validade para supermercado, com base de 24 produtos perecíveis e secos. Alertas automáticos de vencimento, controle de ruptura, ponto de pedido e estoque de segurança, valor em estoque e tabela dinâmica por categoria e fornecedor.

- Fórmulas: `SE`, `HOJE`, `SOMARPRODUTO`, `SOMASE`
- Valor em estoque (custo): R$ 13.597,20
- Valor potencial de venda: R$ 21.594,62
- Vencidos: 2 · Vencendo em 7 dias: 4 · Ruptura: 1 · Abaixo do ponto de pedido: 12
- Giro médio: 3,19x/mês · Cobertura média: 9,39 dias

Abas: `Como_usar` · `Base_Produtos` · `Alertas` · `Dashboard` · `Dinamica_Categoria_Fornecedor`

### 2. Painel de Vendas e Ruptura / Entregas
`02-painel-vendas-ruptura-entregas.xlsx` · `.ods` · `vendas_bruto.csv`

Painel de vendas e ruptura/entregas a partir de base CSV importada, com limpeza de dados, tabela dinâmica com segmentação, indicadores de perda/quebra, ticket médio, OTIF e macro de atualização e formatação.

- Fórmulas: `SE`, `ARRUMAR`, `MAIÚSCULA`, `DATA`, `VALOR`, `SOMASES`, `ÍNDICE` + `CORRESP`
- Receita total: R$ 9.569,48
- Ticket médio: R$ 251,83 · Pedidos únicos: 38
- OTIF: 77,5% · Ruptura: 10,0% · Perda/quebra: R$ 90,40 (0,9%)

Abas: `Como_usar` · `Vendas_Bruto_CSV` · `Base_Limpa` · `Painel` · `Segmentacao` · `Macro_VBA`

### 3. Dashboard Power BI — Abastecimento e Vendas
[`03-dashboard-power-bi-abastecimento-vendas/`](03-dashboard-power-bi-abastecimento-vendas/)

Dashboard de Power BI juntando os Projetos 1 e 2 num só painel: **Abastecimento** (giro, cobertura, ruptura, ponto de pedido, estoque de segurança, curva ABC e validade) e **Vendas** (receita, ticket médio, OTIF e perda/quebra). Inclui base de dados pronta para importar, layout do dashboard em PDF e passo a passo de montagem no Power BI Desktop.

- Valor em estoque (custo): R$ 13.597,20 · Valor potencial de venda: R$ 21.594,62
- Giro médio: 3,19x/mês · Cobertura média: 9,39 dias
- Receita total: R$ 9.569,48 · Ticket médio: R$ 251,83 · OTIF: 77,5%

### 4. Power BI — Logística e Gerenciamento de Estoques
[`04-power-bi-logistica-gerenciamento/`](04-power-bi-logistica-gerenciamento/)

Evolução do dashboard do Projeto 3 num painel de gerenciamento: junta estoque, validade, vendas e fornecedores, com alertas FEFO e ação recomendada por item, curva ABC-XYZ, simulação de ponto de pedido (lead time e nível de serviço), forecast simples, meta vs. realizado nos KPIs e página de qualidade de dados.

- Valor em estoque (custo): R$ 13.597,20 · Valor potencial de venda: R$ 21.594,62
- Valor em risco por validade: R$ 791,90 · Giro médio: 3,19x/mês · Cobertura: 9,4 dias
- Receita total: R$ 9.569,48 · Ticket médio: R$ 251,83 · OTIF: 77,5% (meta de referência: 95%)

### 5. SQL para Controle de Estoque e Validade
[`05-sql-estoque-validade/`](05-sql-estoque-validade/)

O mesmo problema de estoque e validade dos projetos anteriores, resolvido direto no banco de dados: banco SQLite com 24 produtos fictícios, 6 fornecedores e 24 comandos comentados em português — FEFO, vencendo em 7 dias com valor em risco, ruptura total e por setor, valor em estoque por setor, custo médio, estoque baixo, HAVING, JOIN com fornecedores e a rotina completa de abastecimento (INSERT, UPDATE, DELETE e CREATE TABLE).

- Conceitos: `SELECT`, `WHERE`, `AND`, `ORDER BY`, `COUNT`, `SUM`, `AVG`, `GROUP BY`, `HAVING`, `JOIN`, `INSERT`, `UPDATE`, `DELETE`, `CREATE TABLE`
- Valor total em estoque: R$ 7.471,25
- Vencendo em até 7 dias: 6 produtos · R$ 1.445,40 em risco (19,3% do estoque)
- Ruptura: 3 produtos, 1 por setor
- Depois da rotina final: nenhuma ruptura e R$ 8.741,75 em estoque

### 6. Python Aplicado a Estoque e Validade
[`06-python-estoque-validade/`](06-python-estoque-validade/)

Automação da rotina de estoque com Python, publicada por sessões. Sessões 1 a 4 concluídas: variáveis e valor em estoque (96 × R$ 4,20 = R$ 403,20), `if`/`else` para validade e ruptura, listas com `for`, `sum` e `count` (5 produtos, 23 unidades e 2 rupturas) e dicionários de produto com nome e estoque (Arroz com estoque 5 e Feijão com estoque 0 em ruptura). Próximas sessões: funções, leitura de CSV e relatório automático FEFO/ruptura.

## Como usar

1. Projetos 1 e 2: abra o arquivo `.xlsx` no Excel ou o `.ods` no LibreOffice Calc e leia a aba `Como_usar`. Altere apenas as células em azul (entradas); as células em preto são fórmulas. No Projeto 2, importe `vendas_bruto.csv` para ver o fluxo de limpeza de dados.
2. Projetos 3 e 4: siga o passo a passo do `README.md` de cada pasta para montar o dashboard no Power BI Desktop a partir da base de dados incluída.
3. Projeto 5: rode `criar_banco.sql` e depois `consultas.sql` no SQLite ou no DB Browser for SQLite, como explica o `README.md` da pasta.
4. Projeto 6: rode os arquivos `sessao1_variaveis_estoque.py`, `sessao2_if_else_estoque.py`, `sessao3_listas_estoque.py` e `sessao4_dicionarios_estoque.py` dentro da pasta do projeto.

> Os dados são fictícios e realistas, criados para portfólio. Não são dados reais do Savegnago nem de nenhuma empresa.

## Ferramentas

Excel · LibreOffice Calc · VBA · Tabelas Dinâmicas · Power BI · Power Query · DAX · SQL (SQLite) · Python
