# Guia passo a passo — montar o .pbix do Projeto 4

**Power BI Logística e Gerenciamento** · Luiz Henrique Rodrigues
Dados fictícios realistas de portfólio — **não são dados reais do Savegnago**.
Power BI Desktop é gratuito (Windows): https://learn.microsoft.com/pt-br/power-bi/fundamentals/desktop-get-the-desktop

## 1. Importar e tratar no Power Query
1. Obter dados → Pasta de trabalho do Excel → `04-dados-power-bi-logistica-gerenciamento.xlsx`.
2. Marque `Dim_Produto`, `Dim_Fornecedor`, `Dim_Categoria`, `Fato_Estoque`, `Fato_Vendas`, `Dim_Calendario` → **Transformar dados**.
3. Confira tipos: datas = Data; valores = Decimal; `Pedido` = Texto (para DISTINCTCOUNT); `Código` = Texto.
4. Tratamentos para demonstrar (novidade vs Projeto 3): aparar espaços em `Produto`/`Status_Entrega`, maiúsculas em status, substituir nulos de `Perda_Quebra` por 0, remover linhas em branco. **Não apague as 2 duplicatas** — elas são sinalizadas e analisadas.
5. Fechar e aplicar.

## 2. Modelo estrela e relacionamentos
Exibição de Modelo, todos **1 → muitos, filtro em uma direção**:
- `Dim_Produto[Código]` → `Fato_Estoque[Código]`
- `Dim_Produto[Produto]` → `Fato_Vendas[Produto]`
- `Dim_Calendario[Data]` → `Fato_Vendas[Data]`
- `Dim_Fornecedor` e `Dim_Categoria` são tabelas de apoio/resumo (não relacione para não criar caminho ambíguo; use os campos de `Dim_Produto` nos slicers).
Marque `Dim_Calendario` como tabela de datas (Ferramentas de tabela → Marcar como tabela de datas → `Data`).

## 3. Medidas DAX
Cole as medidas de `MEDIDAS-DAX.dax`, uma por vez. Formate: moeda R$ (2 casas), % (1 casa), giro (2 casas + "x/mês" no título), cobertura (1 casa).
Crie os parâmetros What-If: Modelagem → Novo parâmetro → `LeadTime` (1–15, padrão 3) e `NivelServicoZ` (1,28–2,05, padrão 1,65).

## 4. Páginas do relatório
Tema: Exibição → Temas → personalize com azul-petróleo `#0F4C5C`, verde `#2A9D8F`, laranja `#E76F51`, vermelho `#C1121F`. Fundo branco, cartões com borda.

### Página 1 — Visão Geral / Gerenciamento
- Slicers: Categoria, Fornecedor, Curva_ABC.
- Cartões: Valor em Estoque, Valor Potencial, Valor em Risco, Giro Médio, Cobertura, Receita Total.
- Barras horizontais: valor em estoque por categoria; receita por categoria.
- Treemap: valor em estoque por fornecedor.
- Caixa de texto "Leitura do gerente" (ações, não só números).

### Página 2 — Estoque e Validade (FEFO)
- Slicers: Status_Validade, Status_Estoque, ABC_XYZ.
- Cartões: Vencidos, Vencendo 7 Dias, Ruptura, Precisam Pedido, Qtd a Pedir, Custo do Pedido Sugerido.
- Barras: Top 10 FEFO (dias para vencer, formatação condicional vermelho→verde).
- Matriz/tabela FEFO ordenada por Dias_para_Vencer com Alerta_FEFO e Acao_Recomendada.
- Rosca: status do estoque. Dispersão: Giro × Cobertura (bolha = valor em estoque).
- **Drill-through** para página de detalhe do produto; **tooltip** com validade, lote e ação.

### Página 3 — Vendas e Ruptura
- Slicers: Ano_Mes, Categoria, Status_Entrega.
- Cartões: Receita, Receita sem Duplicata, Ticket Médio, OTIF, % Ruptura, % Perda.
- Colunas: receita por mês (avisar: dez parcial). Linha: média móvel 7d / forecast simples.
- Barras: Top 5/10 produtos por receita (filtro Top N). Funil ou barras: ENTREGUE → ATRASADO → RUPTURA.
- Colunas: perda por categoria.

### Página 4 — Fornecedores / ABC-XYZ
- Barras: valor em estoque e valor em risco por fornecedor; matriz ABC × XYZ (contagem e valor).
- Tabela de cobrança: fornecedor, itens abaixo do PP, qtd a pedir, custo do pedido.
- Drill-through por fornecedor.

### Página 5 — Simulação e Qualidade de Dados (novidade)
- Slicers dos parâmetros LeadTime e NivelServicoZ + cartões Ponto Pedido Simulado / Qtd Pedir Simulada.
- Cartões de qualidade: linhas, duplicatas sinalizadas, % duplicatas; tabela da aba Qualidade_Dados.

## 5. Conferir, salvar e publicar
1. Compare cada cartão com `KPIs_Referencia` (ex.: estoque R$ 13.597,20; giro 3,19x/mês; receita R$ 9.569,48; OTIF 77,5%).
2. Salve como `04-power-bi-logistica-gerenciamento.pbix` nesta pasta.
3. Arquivo → Exportar para PDF para GitHub/LinkedIn (o PDF incluso é a referência visual).
4. Publicação no Serviço do Power BI (opcional, conta gratuita): Publicar → Meu workspace; atualização manual ou agendada só faz sentido com fonte viva — aqui a fonte é Excel estático, então atualize reimportando.
5. Mapa: não aplicável (sem endereço/loja na base) — não invente geografia.

## Erros comuns
- Cartão diferente do KPI: filtro/slicer ativo ou duplicata somada sem perceber.
- MoM/YoY em branco: base só tem nov–dez/2026 (YoY exige ano anterior — medida pronta para quando houver).
- Relacionamento muitos-para-muitos: volte ao passo 2.

## Tema e metas (acabamento profissional)
- Cores do tema: azul-marinho `#0B2C4A`, verde `#0E7C6B`, fundo claro `#EAF2F2`, alerta âmbar `#E9A426`, crítico `#C1121F`. Mesma fonte e cartões em todas as páginas; capa com nome, título, cidade e data; rodapé com fonte/método e aviso de dados fictícios.
- Crie medidas de meta (referência): OTIF 95%, ruptura ≤2%, vencidos 0, giro 3,00x/mês, cobertura 7–12 dias. Nos cartões, mostre realizado, meta e variação (p.p./unidades) com formatação condicional verde/âmbar/vermelho.
- Exporte a capa como PNG para o post do LinkedIn (`04-capa-linkedin-power-bi.png` já gerada como referência).
