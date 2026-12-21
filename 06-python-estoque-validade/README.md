# Projeto 6 — Python Aplicado a Estoque e Validade

Projeto de **Luiz Henrique Rodrigues** (Ribeirão Preto/SP), em transição para **Logística e Gerenciamento de Estoques**. Trabalho com abastecimento e estoque, então peguei o problema que vejo todo dia — validade de um lado, ruptura do outro. Depois de Excel, Power BI e SQL, este projeto começa a automação da rotina com Python.

> **Dados fictícios, criados para portfólio. Não são dados reais do Savegnago nem de nenhuma empresa.**

## Estado atual

Projeto em andamento, publicado por sessões conforme o aprendizado avança.

### Sessão 1 — Variáveis, `print` e multiplicação

Primeiro cálculo de valor em estoque em Python: guardar produto, quantidade e custo unitário em variáveis, multiplicar quantidade × custo e mostrar o resultado com `print`.

Exemplo executado:

- Produto: Leite integral 1L
- Quantidade: 96 unidades
- Custo unitário: R$ 4,20
- Valor em estoque: **R$ 403,20**

Arquivo: [`sessao1_variaveis_estoque.py`](sessao1_variaveis_estoque.py)

### Sessão 2 — `if` / `else` e indentação

Alertas simples de validade perto do vencimento e ruptura quando a quantidade é zero.

Arquivo: [`sessao2_if_else_estoque.py`](sessao2_if_else_estoque.py)

### Sessão 3 — Listas, `for`, `sum` e `count`

Lista de produtos com índice começando em 0, inclusão com `append`, contagem com `len`, repetição com `for`, soma das quantidades com `sum` e contagem de rupturas com `count(0)`.

Resultado do exercício: 5 produtos, 23 unidades e 2 itens em ruptura.

Arquivo: [`sessao3_listas_estoque.py`](sessao3_listas_estoque.py)

### Sessão 4 — Dicionários

Cadastro de produto em dicionário com nome e estoque: Arroz com estoque 5, mostrando o nome com `print`, e Feijão com estoque 0, com `if estoque == 0` mostrando "Ruptura".

Arquivo: [`sessao4_dicionarios_estoque.py`](sessao4_dicionarios_estoque.py)

## Como rodar

```bash
python3 sessao1_variaveis_estoque.py
python3 sessao2_if_else_estoque.py
python3 sessao3_listas_estoque.py
python3 sessao4_dicionarios_estoque.py
```

## Próximas sessões planejadas

1. Funções — reaproveitar cálculos
2. Ler planilha/CSV de estoque
3. Projeto final — relatório automático FEFO e ruptura

**Ferramentas:** Python 3

---

*Luiz Henrique Rodrigues — Logística e Gerenciamento de Estoques | Abastecimento, FEFO, Excel, Power BI, SQL e Python*
