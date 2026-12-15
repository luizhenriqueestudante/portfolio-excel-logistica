-- ============================================================
-- Projeto 5 — SQL para Controle de Estoque e Validade
-- Autor: Luiz Henrique Rodrigues
-- Logística e Gerenciamento de Estoques
--
-- Banco: SQLite, tabela produtos (nome, setor, quantidade, validade, custo)
-- Data de referência das consultas: 15/12/2026
--
-- ATENÇÃO: dados fictícios, criados para portfólio.
-- Não são dados reais do Savegnago nem de nenhuma empresa.
--
-- Como ler: cada consulta responde uma pergunta do dia a dia
-- de quem gerencia estoque em supermercado — o que vence
-- primeiro, o que está em ruptura e onde o dinheiro está parado.
-- ============================================================


-- ------------------------------------------------------------
-- 1) FEFO: lista completa na ordem de validade
-- Pergunta do negócio: o que precisa sair primeiro da prateleira?
-- FEFO (First Expired, First Out) = primeiro que vence, primeiro que sai.
-- É a consulta que orienta a arrumação e a rebaixa por validade.
-- ------------------------------------------------------------
SELECT nome, setor, quantidade, validade
FROM produtos
ORDER BY validade;


-- ------------------------------------------------------------
-- 2) Vencendo nos próximos 7 dias (15/12 a 22/12/2026)
-- Pergunta do negócio: o que vira perda esta semana se ninguém agir?
-- valor_em_risco = quantidade x custo: quanto dinheiro está
-- em jogo em cada item. É a lista de ação: rebaixar, expor
-- na frente ou transferir antes de vencer.
-- ------------------------------------------------------------
SELECT nome, setor, quantidade, validade,
       ROUND(quantidade * custo, 2) AS valor_em_risco
FROM produtos
WHERE validade >= '2026-12-15'
  AND validade <= '2026-12-22'
ORDER BY validade;


-- ------------------------------------------------------------
-- 3) Ruptura: quantos produtos estão zerados?
-- Pergunta do negócio: quantos itens o cliente procura e não acha?
-- Ruptura é sempre quantidade = 0.
-- ------------------------------------------------------------
SELECT COUNT(*) AS produtos_em_ruptura
FROM produtos
WHERE quantidade = 0;


-- ------------------------------------------------------------
-- 4) Ruptura: quais são os produtos zerados?
-- Pergunta do negócio: o que precisa entrar no próximo pedido?
-- ------------------------------------------------------------
SELECT nome, setor, validade
FROM produtos
WHERE quantidade = 0
ORDER BY setor;


-- ------------------------------------------------------------
-- 5) Ruptura por setor
-- Pergunta do negócio: qual setor está falhando no abastecimento?
-- WHERE filtra primeiro (só os zerados), GROUP BY agrupa depois.
-- Setor sem ruptura simplesmente não aparece no resultado.
-- ------------------------------------------------------------
SELECT setor, COUNT(*) AS em_ruptura
FROM produtos
WHERE quantidade = 0
GROUP BY setor
ORDER BY setor;


-- ------------------------------------------------------------
-- 6) Valor em estoque por setor
-- Pergunta do negócio: onde o dinheiro da loja está parado?
-- SUM(quantidade x custo) soma o valor de cada setor de uma vez.
-- É o painel de valor em estoque em uma consulta só.
-- ------------------------------------------------------------
SELECT setor, ROUND(SUM(quantidade * custo), 2) AS valor_em_estoque
FROM produtos
GROUP BY setor
ORDER BY valor_em_estoque DESC;


-- ------------------------------------------------------------
-- 7) Valor total em estoque
-- Pergunta do negócio: quanto vale o estoque inteiro, a custo?
-- ------------------------------------------------------------
SELECT ROUND(SUM(quantidade * custo), 2) AS valor_total_estoque
FROM produtos;


-- ------------------------------------------------------------
-- 8) Custo médio por setor
-- Pergunta do negócio: qual setor trabalha com item mais caro?
-- Ajuda a priorizar conferência: setor de custo médio alto
-- merece contagem e controle de validade mais rigorosos.
-- ------------------------------------------------------------
SELECT setor, ROUND(AVG(custo), 2) AS custo_medio
FROM produtos
GROUP BY setor
ORDER BY custo_medio DESC;


-- ------------------------------------------------------------
-- 9) Produtos cadastrados por setor
-- Pergunta do negócio: como o cadastro se distribui entre os setores?
-- Base para comparar ruptura e valor entre setores de tamanhos
-- diferentes.
-- ------------------------------------------------------------
SELECT setor, COUNT(*) AS produtos_cadastrados
FROM produtos
GROUP BY setor
ORDER BY setor;


-- ------------------------------------------------------------
-- 10) Estoque baixo: menos de 10 unidades
-- Pergunta do negócio: o que está quase zerando e precisa de pedido?
-- Inclui os itens já em ruptura (quantidade 0). Estoque baixo
-- é o aviso antes da ruptura acontecer.
-- ------------------------------------------------------------
SELECT nome, setor, quantidade
FROM produtos
WHERE quantidade < 10
ORDER BY quantidade, nome;
