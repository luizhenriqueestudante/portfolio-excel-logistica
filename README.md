# Portfólio Excel — Logística e Planejamento de Demanda

Projetos reais de Excel / LibreOffice Calc para Analista de Planejamento de Demanda e Abastecimento (S&OP), com dados fictícios realistas de supermercado.

**Autor:** Luiz Henrique Rodrigues — Ribeirão Preto (SP)
**Perfil:** 14 anos de varejo supermercadista (Savegnago) em transição para Logística / Supply Chain.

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

## Como usar

1. Abra o arquivo `.xlsx` no Excel ou o `.ods` no LibreOffice Calc.
2. Leia a aba `Como_usar` de cada projeto — ela explica as fórmulas, os parâmetros e o que mudar.
3. No Projeto 2, importe `vendas_bruto.csv` para ver o fluxo de limpeza de dados.
4. Altere apenas as células em azul (entradas). As células em preto são fórmulas.

> Os dados são fictícios e realistas, criados para portfólio. Não são dados reais do Savegnago.

## Ferramentas

Excel · LibreOffice Calc · VBA · Tabelas Dinâmicas · Segmentação de Dados
