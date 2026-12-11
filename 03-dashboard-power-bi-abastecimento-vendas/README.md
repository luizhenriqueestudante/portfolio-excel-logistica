# Projeto 3 — Dashboard Power BI: Abastecimento + Vendas

Dashboard de Power BI para Analista de Planejamento de Demanda / Abastecimento (S&OP), juntando os Projetos 1 e 2 deste portfólio num só painel: **Abastecimento** (giro, cobertura, ruptura, ponto de pedido, estoque de segurança, curva ABC, validade) e **Vendas** (receita, ticket médio, OTIF, perda/quebra).

**Autor:** Luiz Henrique Rodrigues — Ribeirão Preto (SP)
**Perfil:** 14 anos de varejo supermercadista (Savegnago) em transição para Logística / Supply Chain.
**Ferramentas:** Power BI Desktop (gratuito) · Power Query · DAX · Excel

> **Dados fictícios realistas, criados para portfólio. Não são dados reais do Savegnago.**
> Base: Projeto 1 — Controle de Estoque e Validade (24 produtos) e Projeto 2 — Painel de Vendas e Ruptura (40 linhas de vendas, nov–dez/2026).

> **Somente GitHub por enquanto:** este projeto está pronto para subir no repositório público `portfolio-excel-logistica`. O texto para o LinkedIn está salvo em `linkedin-post.txt` — **nada foi publicado no LinkedIn**.

## Arquivos

| Arquivo | O que é |
|---|---|
| `03-dados-power-bi-abastecimento-vendas.xlsx` | Tabelas prontas para importar no Power BI: `Produtos`, `Estoque`, `Vendas`, `Calendario`, `KPIs_Referencia` e `Como_usar`. |
| `03-dashboard-power-bi-abastecimento-vendas.pdf` | Layout visual do dashboard (2 páginas: Abastecimento e Vendas), com os KPIs verificados — pronto para mostrar no GitHub e no LinkedIn. |
| `linkedin-post.txt` | Texto pronto para post no LinkedIn (salvo, não publicado). |
| `03-dashboard-power-bi-abastecimento-vendas.pbix` | **Não incluído de propósito** — o `.pbix` é montado por você no Power BI Desktop seguindo o passo a passo abaixo. Depois salve com esse nome e suba junto no GitHub. |

## Objetivo

Responder, num só lugar, as perguntas que um analista de abastecimento responde todo dia:

**Abastecimento**
- O que está vencendo primeiro e precisa sair (FEFO)?
- Quanto dinheiro está parado em estoque — e quanto ele pode virar em venda?
- Quais produtos giram rápido e quais estão parados?
- O que está em ruptura ou abaixo do ponto de pedido — e quanto pedir?
- Onde está o risco: por categoria, por fornecedor e por curva ABC?

**Vendas**
- Quanto vendemos, por mês, por categoria e por produto?
- Qual é o ticket médio por pedido?
- Quantas entregas chegaram no prazo (OTIF) e quantas foram ruptura?
- Quanto perdemos com perda/quebra — e em qual categoria?

## KPIs verificados (conferir no dashboard)

### Abastecimento

| Indicador | Valor | Como é calculado |
|---|---|---|
| Valor em estoque (custo) | R$ 13.597,20 | Soma de `Estoque[Valor_Estoque]` |
| Valor potencial de venda | R$ 21.594,62 | Soma de `Estoque[Valor_Venda_Potencial]` |
| Qtd total em estoque | 1.985 un | Soma de `Estoque[Qtd_Estoque]` |
| Venda mensal total | 6.340 un/mês | Soma de `Estoque[Venda_Mensal_Un]` |
| Giro médio do estoque | **3,19x/mês** | Venda mensal total ÷ Qtd em estoque |
| Cobertura média | **9,39 dias** | Qtd em estoque ÷ (Venda mensal ÷ 30) |
| Itens vencidos | 2 | `Status_Validade = VENCIDO` (ref. 08/12/2026) |
| Vencendo em até 7 dias | 4 | `0 ≤ Dias_para_Vencer ≤ 7` |
| Itens em ruptura (estoque zero) | 1 | Leite Integral UHT 1L |
| Abaixo do ponto de pedido | 12 | `Status_Estoque` CRÍTICO ou ABAIXO DO PONTO DE PEDIDO |
| Curva ABC (por valor potencial) | A: 11 · B: 6 · C: 7 | A até 80% acumulado; B até 95% |

### Vendas

| Indicador | Valor | Como é calculado |
|---|---|---|
| Receita total | **R$ 9.569,48** | Soma de `Vendas[Receita]` — 40 linhas |
| Pedidos únicos | 38 | `DISTINCTCOUNT(Vendas[Pedido])` |
| Ticket médio por pedido | **R$ 251,83** | Receita total ÷ Pedidos únicos |
| OTIF simplificado | **77,5%** | 31 ENTREGUE ÷ 40 linhas |
| Ruptura | **10,0%** | 4 RUPTURA ÷ 40 linhas |
| Perda / quebra total | **R$ 90,40 (0,9%)** | Soma de `Vendas[Perda_Quebra]` ÷ Receita total |
| Receita nov/2026 | R$ 6.480,88 | 28 linhas |
| Receita dez/2026 | R$ 3.088,60 | 12 linhas (até 08/12) |
| Top 1 por receita | Arroz Branco 5kg — R$ 1.562,40 | Sem duplicata |
| Top 2 por receita | Café Torrado 500g — R$ 1.194,00 | Sem duplicata |
| Top 3 por receita | Carne Bovina Patinho kg — R$ 957,60 | Sem duplicata |

> **Atenção — definição da receita:** a Receita total soma as 40 linhas, incluindo as 2 duplicatas (pedidos 1005 e 1020), sinalizadas na coluna `Duplicata` da aba `Vendas`. É a mesma definição do Projeto 2. O Ticket médio usa 38 pedidos únicos. Se você tirar as duplicatas da soma, a receita cai para R$ 8.841,68 — por isso o dashboard mostra as duas leituras no README e a medida `Receita Total` segue o Projeto 2.

## Tabelas e relacionamentos

Arquivo: `03-dados-power-bi-abastecimento-vendas.xlsx`

| Tabela | Tipo | Linhas | Chave |
|---|---|---|---|
| `Produtos` | Dimensão | 24 | `Código` |
| `Estoque` | Fato (por lote) | 24 | `Código` → `Produtos[Código]` |
| `Vendas` | Fato (base limpa) | 40 | `Produto` → `Produtos[Produto]`; `Data` → `Calendario[Data]` |
| `Calendario` | Dimensão de datas | 61 | `Data` (01/11/2026 a 31/12/2026) |

**Relacionamentos (Exibição de Modelo, todos 1 para muitos, filtro em uma direção):**

1. `Produtos[Código]` (1) → `Estoque[Código]` (*)
2. `Produtos[Produto]` (1) → `Vendas[Produto]` (*)
3. `Calendario[Data]` (1) → `Vendas[Data]` (*)

**Colunas calculadas já prontas no Excel** (não precisa recriar no Power Query): `Valor_Estoque`, `Valor_Venda_Potencial`, `Dias_para_Vencer` (ref. 08/12/2026), `Status_Validade`, `Status_Estoque`, `Giro`, `Cobertura`, `Qtd_a_Pedir`, `Curva_ABC`, `Receita`, `Duplicata`.

**Limpeza já feita (herdada do Projeto 2):** datas padronizadas, status em MAIÚSCULAS (`ENTREGUE` / `ATRASADO` / `RUPTURA`), `Perda_Quebra` vazia = 0, duplicatas mantidas e sinalizadas — não apague as linhas duplicadas, elas fazem parte da análise.

## Medidas DAX — copiar e colar

Crie uma tabela de medidas (Modelagem > Nova tabela, ou crie as medidas direto em `Vendas`/`Estoque`). Copie cada bloco como está.

```dax
-- ===== ABASTECIMENTO =====

Valor em Estoque = SUM(Estoque[Valor_Estoque (R$)])

Valor Potencial de Venda = SUM(Estoque[Valor_Venda_Potencial (R$)])

Qtd em Estoque = SUM(Estoque[Qtd_Estoque])

Venda Mensal Total = SUM(Estoque[Venda_Mensal_Un])

Giro Médio =
DIVIDE([Venda Mensal Total], [Qtd em Estoque], 0)

Cobertura Média (dias) =
DIVIDE([Qtd em Estoque], DIVIDE([Venda Mensal Total], 30), 0)

Itens Vencidos =
CALCULATE(
    COUNTROWS(Estoque),
    Estoque[Status_Validade] = "VENCIDO"
)

Itens Vencendo 7 Dias =
CALCULATE(
    COUNTROWS(Estoque),
    Estoque[Dias_para_Vencer] >= 0,
    Estoque[Dias_para_Vencer] <= 7
)

Itens em Ruptura =
CALCULATE(
    COUNTROWS(Estoque),
    Estoque[Qtd_Estoque] = 0
)

Itens Abaixo do Ponto de Pedido =
CALCULATE(
    COUNTROWS(Estoque),
    Estoque[Status_Estoque] IN {"CRÍTICO", "ABAIXO DO PONTO DE PEDIDO"}
)

Qtd a Pedir Total = SUM(Estoque[Qtd_a_Pedir])

-- ===== VENDAS =====

Receita Total = SUM(Vendas[Receita (R$)])

Pedidos Únicos = DISTINCTCOUNT(Vendas[Pedido])

Ticket Médio =
DIVIDE([Receita Total], [Pedidos Únicos], 0)

OTIF =
DIVIDE(
    CALCULATE(COUNTROWS(Vendas), Vendas[Status_Entrega] = "ENTREGUE"),
    COUNTROWS(Vendas),
    0
)

% Ruptura =
DIVIDE(
    CALCULATE(COUNTROWS(Vendas), Vendas[Status_Entrega] = "RUPTURA"),
    COUNTROWS(Vendas),
    0
)

Perda Total = SUM(Vendas[Perda_Quebra (R$)])

% Perda =
DIVIDE([Perda Total], [Receita Total], 0)

-- ===== APOIO (para os gráficos) =====

Receita sem Duplicata =
CALCULATE(
    [Receita Total],
    Vendas[Duplicata] = ""
)
```

**Formatação das medidas:** `Receita Total`, `Valor em Estoque`, `Valor Potencial de Venda`, `Ticket Médio`, `Perda Total` = Moeda (R$, 2 casas). `OTIF`, `% Ruptura`, `% Perda` = Porcentagem (1 casa). `Giro Médio` = Decimal (2 casas) com sufixo `x/mês` no título do cartão. `Cobertura Média (dias)` = Decimal (1 casa).

## Layout do dashboard — página por página

### Página 1 — Abastecimento

**Filtros (segmentação de dados):** Categoria · Fornecedor · Curva_ABC · Status_Validade

**Cartões (KPIs, em cima):**
- Valor em estoque — R$ 13.597,20
- Valor potencial de venda — R$ 21.594,62
- Giro médio — 3,19x/mês
- Cobertura média — 9,39 dias
- Itens vencidos — 2 · Vencendo em 7 dias — 4
- Em ruptura — 1 · Abaixo do ponto de pedido — 12

**Gráficos:**
1. **Valor em estoque por categoria** — gráfico de colunas (Perecível R$ 2.400,20 · Seco R$ 11.197,00). Pergunta: onde está o dinheiro parado?
2. **Giro x Cobertura por produto (Top 10 por venda mensal)** — gráfico de colunas agrupadas ou dispersão. Pergunta: o que gira rápido e o que está parado? (Ex.: Iogurte Natural 16,67x/mês, cobertura 1,8 dia; Açúcar 1,75x/mês, cobertura 17,1 dias.)
3. **Curva ABC — valor potencial por classe** — gráfico de colunas (A: 11 itens · B: 6 · C: 7). Pergunta: em quais itens concentrar o controle?
4. **Tabela FEFO — o que sai primeiro** — tabela ordenada por `Dias_para_Vencer` crescente: Produto, Data_Validade, Dias_para_Vencer, Status_Validade, Qtd_Estoque, Qtd_a_Pedir. Os 5 primeiros: Leite Integral UHT 1L (vencido), Iogurte Natural 170g (vencido), Carne Bovina Patinho kg (vence hoje), Presunto Fatiado 200g (2 dias), Pão de Forma 500g (4 dias).

**Leitura do analista (escreva numa caixa de texto no rodapé da página):**
> "Perecível com cobertura maior que os dias para vencer é risco de perda: priorize a saída dele (FEFO) ou reduza a próxima compra. Os 12 itens abaixo do ponto de pedido precisam de pedido — a coluna Qtd_a_Pedir já diz quanto."

### Página 2 — Vendas

**Filtros (segmentação de dados):** Mês (Calendario[Nome_Mês]) · Categoria · Status_Entrega

**Cartões (KPIs, em cima):**
- Receita total — R$ 9.569,48
- Ticket médio — R$ 251,83 (38 pedidos)
- OTIF — 77,5%
- Ruptura — 10,0%
- Perda / quebra — R$ 90,40 (0,9%)

**Gráficos:**
1. **Receita por mês** — gráfico de colunas (nov/2026 R$ 6.480,88 · dez/2026 R$ 3.088,60 — dezembro só até 08/12). Pergunta: a venda está caindo ou o mês está incompleto?
2. **Receita por categoria** — gráfico de colunas (Mercearia R$ 4.728,28 · Perecível R$ 3.731,40 · Limpeza R$ 1.000,00 · Hortifruti R$ 109,80). Pergunta: onde está a receita?
3. **Top 10 produtos por receita** — gráfico de barras horizontal (Arroz Branco 5kg, Café Torrado 500g, Carne Bovina Patinho kg na frente). Pergunta: quais produtos sustentam a receita?
4. **Entregas por status** — gráfico de rosca (ENTREGUE 31 · ATRASADO 5 · RUPTURA 4). Pergunta: onde está falhando a entrega?
5. **Perda/quebra por categoria** — gráfico de colunas (Limpeza R$ 56,40 · Mercearia R$ 26,50 · Perecível R$ 7,50). Pergunta: a perda está concentrada — Limpeza responde por 62% da perda total.

**Leitura do analista (caixa de texto no rodapé da página):**
> "OTIF de 77,5% com 10% de ruptura: 4 pedidos em ruptura e 5 atrasados em 40 linhas. A perda é pequena em % (0,9%), mas concentrada em Limpeza — vale investigar avaria e manuseio nessa categoria antes de aumentar o pedido."

## Como montar no Power BI Desktop (passo a passo, modo prático)

Power BI Desktop é gratuito e roda só no Windows. Baixe em: https://learn.microsoft.com/pt-br/power-bi/fundamentals/desktop-get-the-desktop

1. **Abrir os dados:** Power BI Desktop > Obter dados > Pasta de trabalho do Excel > selecione `03-dados-power-bi-abastecimento-vendas.xlsx` > marque `Produtos`, `Estoque`, `Vendas` e `Calendario` > **Transformar dados**.
2. **Conferir os tipos no Power Query:** `Data`, `Data_Entrada`, `Data_Validade` = Data; `Custo_Unit`, `Preço_Venda`, `Receita`, `Perda_Quebra` = Decimal; `Qtd`, `Pedido` = Número inteiro / Texto (Pedido é texto, para o `DISTINCTCOUNT` não somar). Feche e aplique.
3. **Relacionamentos:** Exibição de Modelo > ligue `Produtos[Código]` → `Estoque[Código]`, `Produtos[Produto]` → `Vendas[Produto]` e `Calendario[Data]` → `Vendas[Data]`. Confira que os 3 estão 1 para muitos.
4. **Medidas:** Modelagem > Nova medida > cole as medidas DAX da seção acima, uma por vez. Formate moeda e porcentagem como indicado.
5. **Página 1 — Abastecimento:** crie a página, renomeie para `Abastecimento`, monte os 6 cartões, os 4 visuais e a caixa de texto da leitura, seguindo o layout acima. Use os filtros de segmentação.
6. **Página 2 — Vendas:** crie a página, renomeie para `Vendas`, monte os 5 cartões, os 5 visuais e a caixa de texto, seguindo o layout acima.
7. **Conferir:** compare cada cartão com a aba `KPIs_Referencia` do Excel. Se um número divergir, confira a medida DAX e se algum filtro está aplicado.
8. **Salvar:** Arquivo > Salvar como > `03-dashboard-power-bi-abastecimento-vendas.pbix` (nesta mesma pasta).
9. **Print/PDF para o GitHub e o LinkedIn:** no Power BI Desktop, Arquivo > Exportar > Exportar para PDF (ou tire prints das 2 páginas com os filtros limpos). Suba o `.pbix` e o PDF no repositório. O PDF deste projeto (`03-dashboard-power-bi-abastecimento-vendas.pdf`) já é o layout de referência — substitua pelo exportado do seu `.pbix` quando estiver pronto.

## Como subir no GitHub

Repositório público: https://github.com/luizhenriqueestudante/portfolio-excel-logistica

1. No GitHub, abra o repositório > **Add file > Upload files**.
2. Envie a pasta `03-dashboard-power-bi-abastecimento-vendas/` inteira (ou os arquivos: `.xlsx`, `README.md`, `.pdf`, `linkedin-post.txt` e depois o `.pbix`).
3. Mensagem do commit: `Add Projeto 3: Dashboard Power BI Abastecimento + Vendas`.
4. Depois, atualize o `README.md` da raiz do repositório com o Projeto 3 (copie o resumo abaixo).

**Resumo para o README da raiz:**

```markdown
### 3. Dashboard Power BI: Abastecimento + Vendas
`03-dashboard-power-bi-abastecimento-vendas/`

Dashboard em Power BI juntando estoque e vendas: giro 3,19x/mês, cobertura 9,39 dias, ruptura 10,0%, OTIF 77,5%, receita R$ 9.569,48 e ticket médio R$ 251,83 — com dados, medidas DAX e passo a passo para montar o .pbix.
```

## O que eu aprendi / mostro neste projeto

- Modelagem estrela simples: 2 fatos (`Estoque`, `Vendas`) + 2 dimensões (`Produtos`, `Calendario`).
- Power Query: tipos corretos e base limpa herdada do Projeto 2 (duplicata sinalizada, não apagada).
- DAX: `SUM`, `DIVIDE`, `DISTINCTCOUNT`, `CALCULATE` com filtros — incluindo o cuidado de não somar duplicata no ticket médio.
- Curva ABC, giro, cobertura e FEFO — as métricas de planejamento de demanda e abastecimento.
- Leitura de analista: não só o número, mas o que fazer com ele.
