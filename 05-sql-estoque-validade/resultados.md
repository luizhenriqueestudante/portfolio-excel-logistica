# Resultados das consultas — Projeto 5: SQL para Controle de Estoque e Validade

Saída real de cada comando de `consultas.sql`, executada sobre a base original recriada por `criar_banco.sql` (24 produtos, 6 fornecedores fictícios e a tabela `pedidos` vazia). As consultas 1 a 15 foram executadas em 15/12/2026, data de referência do projeto, e só leem os dados. Os comandos 16 a 24 (sessões 6 a 8) foram executados em 16/12/2026, **em sequência, um depois do outro**, sobre essa mesma base — por isso os resultados deles já refletem as alterações anteriores (produto cadastrado, saldos corrigidos, item excluído). Para reproduzir: recrie o banco com `criar_banco.sql` e rode `consultas.sql` na ordem.

> **Dados fictícios, criados para portfólio. Não são dados reais do Savegnago.**

## 1) FEFO: lista completa na ordem de validade

```sql
SELECT nome, setor, quantidade, validade
FROM produtos
ORDER BY validade;
```

| nome | setor | quantidade | validade |
| --- | --- | --- | --- |
| Pão francês kg | Padaria | 0 | 2026-12-15 |
| Bolo de cenoura 400g | Padaria | 16 | 2026-12-16 |
| Pão de forma 500g | Padaria | 45 | 2026-12-17 |
| Leite integral 1L | Laticínios | 96 | 2026-12-18 |
| Iogurte natural 170g | Laticínios | 54 | 2026-12-19 |
| Queijo mussarela 400g | Laticínios | 28 | 2026-12-21 |
| Suco de laranja 1L | Bebidas | 36 | 2026-12-24 |
| Requeijão cremoso 200g | Laticínios | 0 | 2026-12-27 |
| Manteiga 200g | Laticínios | 40 | 2027-01-05 |
| Energético 473ml | Bebidas | 24 | 2027-01-15 |
| Macarrão espaguete 500g | Mercearia | 35 | 2027-01-20 |
| Pizza congelada 460g | Congelados | 30 | 2027-01-30 |
| Óleo de soja 900ml | Mercearia | 0 | 2027-02-14 |
| Cerveja lata 350ml | Bebidas | 144 | 2027-02-28 |
| Feijão carioca 1kg | Mercearia | 72 | 2027-03-10 |
| Batata frita congelada 1kg | Congelados | 42 | 2027-03-22 |
| Refrigerante cola 2L | Bebidas | 80 | 2027-04-30 |
| Sorvete creme 1,5L | Congelados | 18 | 2027-05-18 |
| Arroz branco 5kg | Mercearia | 48 | 2027-06-15 |
| Sabão em pó 1kg | Limpeza | 38 | 2027-06-20 |
| Detergente líquido 500ml | Limpeza | 66 | 2027-07-07 |
| Açúcar cristal 1kg | Mercearia | 60 | 2027-08-01 |
| Água sanitária 1L | Limpeza | 52 | 2027-08-25 |
| Água mineral 500ml | Bebidas | 120 | 2027-09-12 |

_24 linha(s)._

## 2) Vencendo nos próximos 7 dias (15/12 a 22/12/2026)

```sql
SELECT nome, setor, quantidade, validade,
       ROUND(quantidade * custo, 2) AS valor_em_risco
FROM produtos
WHERE validade >= '2026-12-15'
  AND validade <= '2026-12-22'
ORDER BY validade;
```

| nome | setor | quantidade | validade | valor_em_risco |
| --- | --- | --- | --- | --- |
| Pão francês kg | Padaria | 0 | 2026-12-15 | 0,00 |
| Bolo de cenoura 400g | Padaria | 16 | 2026-12-16 | 190,40 |
| Pão de forma 500g | Padaria | 45 | 2026-12-17 | 243,00 |
| Leite integral 1L | Laticínios | 96 | 2026-12-18 | 398,40 |
| Iogurte natural 170g | Laticínios | 54 | 2026-12-19 | 140,40 |
| Queijo mussarela 400g | Laticínios | 28 | 2026-12-21 | 473,20 |

_6 linha(s)._

## 3) Ruptura: quantos produtos estão zerados?

```sql
SELECT COUNT(*) AS produtos_em_ruptura
FROM produtos
WHERE quantidade = 0;
```

| produtos_em_ruptura |
| --- |
| 3 |

_1 linha(s)._

## 4) Ruptura: quais são os produtos zerados?

```sql
SELECT nome, setor, validade
FROM produtos
WHERE quantidade = 0
ORDER BY setor;
```

| nome | setor | validade |
| --- | --- | --- |
| Requeijão cremoso 200g | Laticínios | 2026-12-27 |
| Óleo de soja 900ml | Mercearia | 2027-02-14 |
| Pão francês kg | Padaria | 2026-12-15 |

_3 linha(s)._

## 5) Ruptura por setor

```sql
SELECT setor, COUNT(*) AS em_ruptura
FROM produtos
WHERE quantidade = 0
GROUP BY setor
ORDER BY setor;
```

| setor | em_ruptura |
| --- | --- |
| Laticínios | 1 |
| Mercearia | 1 |
| Padaria | 1 |

_3 linha(s)._

## 6) Valor em estoque por setor

```sql
SELECT setor, ROUND(SUM(quantidade * custo), 2) AS valor_em_estoque
FROM produtos
GROUP BY setor
ORDER BY valor_em_estoque DESC;
```

| setor | valor_em_estoque |
| --- | --- |
| Mercearia | 1.929,35 |
| Bebidas | 1.510,00 |
| Laticínios | 1.402,00 |
| Congelados | 1.326,00 |
| Limpeza | 870,50 |
| Padaria | 433,40 |

_6 linha(s)._

## 7) Valor total em estoque

```sql
SELECT ROUND(SUM(quantidade * custo), 2) AS valor_total_estoque
FROM produtos;
```

| valor_total_estoque |
| --- |
| 7.471,25 |

_1 linha(s)._

## 8) Custo médio por setor

```sql
SELECT setor, ROUND(AVG(custo), 2) AS custo_medio
FROM produtos
GROUP BY setor
ORDER BY custo_medio DESC;
```

| setor | custo_medio |
| --- | --- |
| Congelados | 15,73 |
| Padaria | 10,27 |
| Mercearia | 8,66 |
| Laticínios | 8,14 |
| Limpeza | 6,62 |
| Bebidas | 4,90 |

_6 linha(s)._

## 9) Produtos cadastrados por setor

```sql
SELECT setor, COUNT(*) AS produtos_cadastrados
FROM produtos
GROUP BY setor
ORDER BY setor;
```

| setor | produtos_cadastrados |
| --- | --- |
| Bebidas | 5 |
| Congelados | 3 |
| Laticínios | 5 |
| Limpeza | 3 |
| Mercearia | 5 |
| Padaria | 3 |

_6 linha(s)._

## 10) Estoque baixo: menos de 10 unidades

```sql
SELECT nome, setor, quantidade
FROM produtos
WHERE quantidade < 10
ORDER BY quantidade, nome;
```

| nome | setor | quantidade |
| --- | --- | --- |
| Pão francês kg | Padaria | 0 |
| Requeijão cremoso 200g | Laticínios | 0 |
| Óleo de soja 900ml | Mercearia | 0 |

_3 linha(s)._

## 11) Setores com mais de 3 produtos cadastrados

```sql
SELECT setor, COUNT(*) AS produtos_cadastrados
FROM produtos
GROUP BY setor
HAVING COUNT(*) > 3
ORDER BY setor;
```

| setor | produtos_cadastrados |
| --- | --- |
| Bebidas | 5 |
| Laticínios | 5 |
| Mercearia | 5 |

_3 linha(s)._


## 12) Setores com mais de R$ 1.000 em estoque

```sql
SELECT setor, ROUND(SUM(quantidade * custo), 2) AS valor_em_estoque
FROM produtos
GROUP BY setor
HAVING SUM(quantidade * custo) > 1000
ORDER BY valor_em_estoque DESC;
```

| setor | valor_em_estoque |
| --- | --- |
| Mercearia | 1.929,35 |
| Bebidas | 1.510,00 |
| Laticínios | 1.402,00 |
| Congelados | 1.326,00 |

_4 linha(s)._


## 13) Setores com custo médio acima de R$ 10

```sql
SELECT setor, ROUND(AVG(custo), 2) AS custo_medio
FROM produtos
GROUP BY setor
HAVING AVG(custo) > 10
ORDER BY custo_medio DESC;
```

| setor | custo_medio |
| --- | --- |
| Congelados | 15,73 |
| Padaria | 10,27 |

_2 linha(s)._


## 14) Ruptura com fornecedor: quem cobrar?

```sql
SELECT produtos.nome, produtos.setor, fornecedores.fornecedor
FROM produtos
JOIN fornecedores ON produtos.setor = fornecedores.setor
WHERE produtos.quantidade = 0
ORDER BY produtos.setor;
```

| nome | setor | fornecedor |
| --- | --- | --- |
| Requeijão cremoso 200g | Laticínios | Laticínios Vale Verde |
| Óleo de soja 900ml | Mercearia | Distribuidora Central |
| Pão francês kg | Padaria | Panificadora Trigo Real |

_3 linha(s)._


## 15) FEFO com fornecedor e dia de atendimento (validade até 21/12/2026)

```sql
SELECT produtos.nome, produtos.validade,
       fornecedores.fornecedor, fornecedores.dia_atendimento
FROM produtos
JOIN fornecedores ON produtos.setor = fornecedores.setor
WHERE produtos.validade <= '2026-12-21'
ORDER BY produtos.validade;
```

| nome | validade | fornecedor | dia_atendimento |
| --- | --- | --- | --- |
| Pão francês kg | 2026-12-15 | Panificadora Trigo Real | segunda |
| Bolo de cenoura 400g | 2026-12-16 | Panificadora Trigo Real | segunda |
| Pão de forma 500g | 2026-12-17 | Panificadora Trigo Real | segunda |
| Leite integral 1L | 2026-12-18 | Laticínios Vale Verde | terça |
| Iogurte natural 170g | 2026-12-19 | Laticínios Vale Verde | terça |
| Queijo mussarela 400g | 2026-12-21 | Laticínios Vale Verde | terça |

_6 linha(s)._


## 16) INSERT: cadastrar um produto novo (novo lote)

```sql
INSERT INTO produtos (nome, setor, quantidade, validade, custo)
VALUES ('Suco de laranja 1L', 'Bebidas', 60, '2027-01-15', 6.50);
```

Produto cadastrado. O cadastro passou de 24 para **25 produtos**: agora há dois lotes de Suco de laranja 1L — o antigo (36 un., vence em 24/12/2026) e o novo (60 un., vence em 15/01/2027). Pelo FEFO, o lote antigo sai primeiro.

## 17) UPDATE: corrigir a quantidade (Óleo de soja saiu da ruptura)

```sql
UPDATE produtos
SET quantidade = 80
WHERE nome = 'Óleo de soja 900ml';
```

Óleo de soja 900ml: quantidade **0 → 80**. Restaram 2 produtos em ruptura: Requeijão cremoso 200g (Laticínios) e Pão francês kg (Padaria).

## 18) UPDATE: Requeijão cremoso também chegou

```sql
UPDATE produtos
SET quantidade = 45
WHERE nome = 'Requeijão cremoso 200g';
```

Requeijão cremoso 200g: quantidade **0 → 45**. Restou 1 produto em ruptura: Pão francês kg (Padaria).

## 19) DELETE: excluir item que saiu de linha

```sql
DELETE FROM produtos
WHERE nome = 'Pão francês kg';
```

Pão francês kg excluído do cadastro. Estoque após as sessões 6: **24 produtos, nenhum em ruptura**.

## 20) CREATE TABLE: tabela de pedidos

```sql
CREATE TABLE IF NOT EXISTS pedidos (
    fornecedor  TEXT,
    setor       TEXT,
    quantidade  INTEGER,
    data_pedido TEXT
);
```

Tabela `pedidos` criada (ela já vem vazia no `criar_banco.sql`; o `IF NOT EXISTS` evita erro ao rodar de novo). O banco passa a ter três tabelas: `produtos`, `fornecedores` e `pedidos`.

## 21) Projeto final, passo 1 — FEFO até o fim do mês (validade até 31/12/2026)

```sql
SELECT nome, setor, validade, quantidade
FROM produtos
WHERE validade <= '2026-12-31'
ORDER BY validade;
```

| nome | setor | validade | quantidade |
| --- | --- | --- | --- |
| Bolo de cenoura 400g | Padaria | 2026-12-16 | 16 |
| Pão de forma 500g | Padaria | 2026-12-17 | 45 |
| Leite integral 1L | Laticínios | 2026-12-18 | 96 |
| Iogurte natural 170g | Laticínios | 2026-12-19 | 54 |
| Queijo mussarela 400g | Laticínios | 2026-12-21 | 28 |
| Suco de laranja 1L | Bebidas | 2026-12-24 | 36 |
| Requeijão cremoso 200g | Laticínios | 2026-12-27 | 45 |

_7 linha(s)._

## 22) Projeto final, passo 2 — Valor em risco até o fim do mês

```sql
SELECT ROUND(SUM(quantidade * custo), 2) AS valor_em_risco_dezembro
FROM produtos
WHERE validade <= '2026-12-31';
```

| valor_em_risco_dezembro |
| --- |
| 1.986,30 |

_1 linha(s)._ São **R$ 1.986,30** em produtos vencendo até 31/12/2026.

## 23) Projeto final, passo 3 — Registrar o pedido ao fornecedor

```sql
INSERT INTO pedidos (fornecedor, setor, quantidade, data_pedido)
VALUES ('Laticínios Vale Verde', 'Laticínios', 120, '2026-12-16');
```

Pedido registrado na tabela `pedidos`: Laticínios Vale Verde, setor Laticínios, 120 unidades, em 16/12/2026.

## 24) Projeto final, passo 4 — Resumo do dia: valor em estoque por setor

```sql
SELECT setor, ROUND(SUM(quantidade * custo), 2) AS valor_em_estoque
FROM produtos
GROUP BY setor
ORDER BY valor_em_estoque DESC;
```

| setor | valor_em_estoque |
| --- | --- |
| Mercearia | 2.481,35 |
| Bebidas | 1.900,00 |
| Laticínios | 1.730,50 |
| Congelados | 1.326,00 |
| Limpeza | 870,50 |
| Padaria | 433,40 |

_6 linha(s)._ Após cadastrar o lote novo e corrigir os saldos, o valor total em estoque subiu para **R$ 8.741,75** (24 produtos, 1.329 unidades) e a ruptura foi zerada.
