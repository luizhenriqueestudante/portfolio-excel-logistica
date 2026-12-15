# Projeto 5 — SQL para Controle de Estoque e Validade

Projeto de **Luiz Henrique Rodrigues** (Ribeirão Preto/SP) — 14 anos de varejo supermercadista, em transição para **Logística e Gerenciamento de Estoques**. É o quinto projeto do portfólio e o primeiro em SQL: depois de Excel (Projetos 1 e 2) e Power BI (Projetos 3 e 4), o mesmo problema de estoque e validade agora resolvido direto no banco de dados.

> **Dados fictícios, criados para portfólio. Não são dados reais do Savegnago nem de nenhuma empresa.**

## O problema de negócio

Quem gerencia estoque em supermercado perde dinheiro de dois lados ao mesmo tempo:

- **Perda por validade** — produto que vence na prateleira vira prejuízo. Sem uma lista FEFO (primeiro que vence, primeiro que sai) atualizada, o item só é descoberto quando já venceu.
- **Ruptura** — produto zerado é venda perdida e cliente frustrado. Sem enxergar o que zerou e o que está quase zerando, o pedido chega tarde.

As duas perguntas — *"o que vence primeiro?"* e *"o que está faltando?"* — precisam de resposta rápida, todo dia. Este projeto responde às duas com SQL, a partir de uma tabela simples de produtos.

## O que o projeto faz

Banco SQLite com 24 produtos fictícios de supermercado (Mercearia, Laticínios, Bebidas, Congelados, Padaria e Limpeza), 6 fornecedores fictícios (um por setor, com prazo de entrega e dia de atendimento) e 15 consultas comentadas em português, cada uma respondendo uma pergunta real da operação:

| # | Consulta | Pergunta que responde |
|---|---|---|
| 1 | FEFO por validade | O que precisa sair primeiro da prateleira? |
| 2 | Vencendo em 7 dias, com valor em risco | O que vira perda esta semana se ninguém agir? |
| 3 | Ruptura — total (`COUNT`) | Quantos itens o cliente procura e não acha? |
| 4 | Ruptura — lista de itens | O que precisa entrar no próximo pedido? |
| 5 | Ruptura por setor (`GROUP BY`) | Qual setor está falhando no abastecimento? |
| 6 | Valor em estoque por setor (`SUM` + `GROUP BY`) | Onde o dinheiro da loja está parado? |
| 7 | Valor total em estoque | Quanto vale o estoque inteiro, a custo? |
| 8 | Custo médio por setor (`AVG` + `GROUP BY`) | Qual setor trabalha com item mais caro? |
| 9 | Produtos cadastrados por setor | Como o cadastro se distribui entre os setores? |
| 10 | Estoque baixo (quantidade < 10) | O que está quase zerando e precisa de pedido? |
| 11 | Setores com mais de 3 produtos (`HAVING COUNT`) | Quais setores têm cadastro maior? |
| 12 | Setores com mais de R$ 1.000 em estoque (`HAVING SUM`) | Onde está o dinheiro que merece atenção primeiro? |
| 13 | Setores com custo médio acima de R$ 10 (`HAVING AVG`) | Quais setores trabalham com item caro? |
| 14 | Ruptura com fornecedor (`JOIN`) | O produto zerou — qual fornecedor cobrar? |
| 15 | FEFO com fornecedor e dia de atendimento (`JOIN`) | O que vence até 21/12, quem entrega e quando atende? |

Conceitos praticados: `SELECT`, `FROM`, `WHERE`, `AND`, `ORDER BY` (incl. `DESC`), `COUNT`, `SUM`, `AVG`, `GROUP BY`, `HAVING` (filtrar setores depois de agrupar), `JOIN` (juntar produtos e fornecedores pelo setor) e `ROUND` para apresentação dos valores.

## Resultados principais

Executados no banco do projeto, com data de referência de **15/12/2026** (saída completa em [`resultados.md`](resultados.md)):

- **Valor total em estoque: R$ 7.471,25** — 24 produtos cadastrados, 1.144 unidades.
- **6 produtos vencem em até 7 dias**, somando **R$ 1.445,40 em risco** (19,3% do valor do estoque) — concentrados em Padaria e Laticínios, os setores perecíveis. O item mais crítico em valor é o Queijo mussarela 400g (28 un., vence em 21/12, R$ 473,20).
- **3 produtos em ruptura** (12,5% do cadastro): Óleo de soja 900ml (Mercearia), Requeijão cremoso 200g (Laticínios) e Pão francês kg (Padaria) — 1 por setor, sem concentração num setor só.
- **Mercearia concentra o maior valor parado: R$ 1.929,35**, seguida de Bebidas (R$ 1.510,00) e Laticínios (R$ 1.402,00).
- **Congelados tem o maior custo médio: R$ 15,73/item** — setor que merece conferência e controle de validade mais rigorosos.
- **Estoque baixo (< 10 un.): só os 3 itens já zerados.** Nenhum item está entre 1 e 9 unidades; o próximo menor saldo é 16 unidades (Bolo de cenoura 400g) — ou seja, hoje o problema é ruptura consumada, não risco iminente de novas rupturas.
- **4 setores têm mais de R$ 1.000 parados** (Mercearia, Bebidas, Laticínios e Congelados) e **2 têm custo médio acima de R$ 10** (Congelados e Padaria) — filtros de `HAVING` que mostram onde concentrar a conferência.
- **Ruptura com nome do fornecedor (`JOIN`):** Óleo de soja → Distribuidora Central; Requeijão cremoso → Laticínios Vale Verde; Pão francês → Panificadora Trigo Real. A lista de cobrança sai pronta da consulta.
- **FEFO com fornecedor e dia de atendimento:** os 6 itens que vencem até 21/12 são de Padaria (Panificadora Trigo Real, atende segunda) e Laticínios (Laticínios Vale Verde, atende terça) — dá para cobrar e rebaixar no dia certo.

Leitura de gestão: a ação imediata é validade (rebaixar/expor os 6 itens da semana, começando por Padaria) e reposição dos 3 zerados. O valor em risco de 19,3% do estoque mostra por que a lista FEFO precisa ser rotina diária, não conferência ocasional.

## Arquivos

- `criar_banco.sql` — cria as tabelas `produtos` e `fornecedores` e insere os 24 produtos e 6 fornecedores fictícios.
- `consultas.sql` — as 15 consultas comentadas em português.
- `resultados.md` — saída real de cada consulta, executada em 15/12/2026.
- `texto-post-linkedin.md` — rascunho de post de divulgação, aguardando aprovação do autor.

## Como rodar

Com o SQLite instalado:

```bash
sqlite3 estoque.db < criar_banco.sql
sqlite3 estoque.db < consultas.sql
```

Ou abra um banco novo no [DB Browser for SQLite](https://sqlitebrowser.org/) (gratuito), execute `criar_banco.sql` na aba *Execute SQL* e depois rode as consultas de `consultas.sql` uma a uma.

Para adaptar a outra data, troque o intervalo da consulta 2 (`validade >= ... AND validade <= ...`) — é a janela de vencimento que você quer enxergar.

## Próximos passos

- `INSERT`/`UPDATE`/`DELETE` para simular entrada de mercadoria, baixa por validade e correção de cadastro.
- `CREATE TABLE` para montar a própria estrutura de estoque do zero.

**Ferramentas:** SQL (SQLite) · DB Browser for SQLite

---

*Luiz Henrique Rodrigues — Logística e Gerenciamento de Estoques | 14 anos em varejo supermercadista | Abastecimento, FEFO, Excel, Power BI e SQL*
