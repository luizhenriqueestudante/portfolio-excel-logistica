# Projeto 4 — Power BI: Logística e Gerenciamento de Estoques

Evolução do portfólio de **Luiz Henrique Rodrigues** (Ribeirão Preto/SP) — trabalho com abastecimento e estoque, foco em **Logística e Gerenciamento de Estoques**. Junta os Projetos 1 (estoque/validade), 2 (vendas/ruptura) e 3 (dashboard Power BI) num painel de gerenciamento com alertas FEFO, simulação de ponto de pedido, ABC-XYZ, forecast simples e qualidade de dados.

> **Dados fictícios realistas, criados para portfólio. Não são dados reais do Savegnago.**

## KPIs verificados
| Indicador | Valor |
|---|---:|
| Valor em estoque (custo) | R$ 13.597,20 |
| Valor potencial de venda | R$ 21.594,62 |
| Valor em risco (vencido ou ≤7 dias) | R$ 791,90 |
| Giro médio / cobertura | 3,19x/mês · 9,4 dias |
| Vencidos / vencendo ≤7d / ruptura | 2 · 4 · 1 |
| Precisam de pedido | 12 itens (11 abaixo do PP + 1 ruptura) |
| Receita (40 linhas) / sem duplicatas | R$ 9.569,48 / R$ 8.841,68 |
| Ticket médio (38 pedidos) | R$ 251,83 |
| OTIF / ruptura de entregas / perda | 77,5% · 10,0% · R$ 90,40 |

## Arquivos
- `04-dados-power-bi-logistica-gerenciamento.xlsx` — modelo estrela pronto (Dim_Produto, Dim_Fornecedor, Dim_Categoria, Fato_Estoque, Fato_Vendas, Dim_Calendario 2026, Parametros, KPIs_Referencia, Qualidade_Dados, Alertas_FEFO_Top10).
- `MEDIDAS-DAX.dax` — medidas comentadas (giro, cobertura, FEFO, risco, OTIF, forecast, MoM/YoY, ranking, what-if, qualidade).
- `GUIA-PASSO-A-PASSO.md` — Power Query, modelo, páginas, visuais, drill-through, tooltip, tema e publicação.
- `04-dashboard-power-bi-logistica-gerenciamento.pdf` — dashboard demonstrativo em 4 páginas com gráficos gerados dos dados.
- `linkedin-post.txt` — texto salvo, **não publicado**.

## O que melhorou vs Projeto 3
4 páginas de gerenciamento (antes 2) + simulação/qualidade; valor em risco e margem; alerta FEFO com ação recomendada por item; ABC-XYZ; ranking Top N; forecast por média móvel; parâmetros What-If de lead time/nível de serviço; página de qualidade de dados (duplicatas tratadas com transparência); calendário completo de 2026; dimensões de fornecedor/categoria.

## Como usar
Abra o Power BI Desktop (gratuito), importe a planilha e siga o `GUIA-PASSO-A-PASSO.md`. Confira os cartões contra `KPIs_Referencia` e salve o `.pbix` nesta pasta.

**Ferramentas:** Power BI Desktop · Power Query · DAX · Excel

## Acabamento profissional (14/12/2026)
- Capa profissional no PDF: Luiz Henrique Rodrigues, título, Ribeirão Preto/SP, data e foto.
- Tema visual único azul-marinho `#0B2C4A` + verde `#0E7C6B`, cartões KPI padronizados e rodapé de fonte/método em todas as páginas.
- **Meta vs. realizado** (metas de referência): OTIF 77,5% vs. meta 95% (−17,5 p.p.); ruptura de entregas 10,0% vs. ≤2% (+8,0 p.p.); vencidos 2 vs. meta 0; giro 3,19x/mês vs. meta 3,00x; cobertura 9,4 dias dentro da faixa-meta de 7–12 dias.
- `04-capa-linkedin-power-bi.png` — imagem de capa/resumo pronta para anexar em post do LinkedIn (não publicada).
