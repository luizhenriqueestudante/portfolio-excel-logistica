-- Projeto 5 — SQL para Controle de Estoque e Validade
-- Cria as tabelas produtos, fornecedores e pedidos e insere
-- 24 produtos e 6 fornecedores fictícios de supermercado.
-- A tabela pedidos nasce vazia: ela é preenchida na rotina
-- do projeto final (consultas.sql, comando 23).
-- Dados fictícios, criados para portfólio. Não são dados reais do Savegnago.

DROP TABLE IF EXISTS produtos;

CREATE TABLE produtos (
    nome       TEXT,    -- nome do produto
    setor      TEXT,    -- Mercearia, Laticínios, Bebidas, Congelados, Padaria ou Limpeza
    quantidade INTEGER, -- unidades em estoque (0 = ruptura)
    validade   TEXT,    -- data de validade no formato AAAA-MM-DD
    custo      REAL     -- custo unitário em reais
);

INSERT INTO produtos (nome, setor, quantidade, validade, custo) VALUES
    ('Arroz branco 5kg', 'Mercearia', 48, '2027-06-15', 21.90),
    ('Feijão carioca 1kg', 'Mercearia', 72, '2027-03-10', 7.45),
    ('Açúcar cristal 1kg', 'Mercearia', 60, '2027-08-01', 3.80),
    ('Macarrão espaguete 500g', 'Mercearia', 35, '2027-01-20', 3.25),
    ('Óleo de soja 900ml', 'Mercearia', 0, '2027-02-14', 6.90),
    ('Leite integral 1L', 'Laticínios', 96, '2026-12-18', 4.15),
    ('Iogurte natural 170g', 'Laticínios', 54, '2026-12-19', 2.60),
    ('Queijo mussarela 400g', 'Laticínios', 28, '2026-12-21', 16.90),
    ('Manteiga 200g', 'Laticínios', 40, '2027-01-05', 9.75),
    ('Requeijão cremoso 200g', 'Laticínios', 0, '2026-12-27', 7.30),
    ('Refrigerante cola 2L', 'Bebidas', 80, '2027-04-30', 6.50),
    ('Suco de laranja 1L', 'Bebidas', 36, '2026-12-24', 5.90),
    ('Água mineral 500ml', 'Bebidas', 120, '2027-09-12', 1.20),
    ('Cerveja lata 350ml', 'Bebidas', 144, '2027-02-28', 3.10),
    ('Energético 473ml', 'Bebidas', 24, '2027-01-15', 7.80),
    ('Pizza congelada 460g', 'Congelados', 30, '2027-01-30', 14.90),
    ('Batata frita congelada 1kg', 'Congelados', 42, '2027-03-22', 12.40),
    ('Sorvete creme 1,5L', 'Congelados', 18, '2027-05-18', 19.90),
    ('Pão de forma 500g', 'Padaria', 45, '2026-12-17', 5.40),
    ('Bolo de cenoura 400g', 'Padaria', 16, '2026-12-16', 11.90),
    ('Pão francês kg', 'Padaria', 0, '2026-12-15', 13.50),
    ('Detergente líquido 500ml', 'Limpeza', 66, '2027-07-07', 2.35),
    ('Sabão em pó 1kg', 'Limpeza', 38, '2027-06-20', 13.90),
    ('Água sanitária 1L', 'Limpeza', 52, '2027-08-25', 3.60);

DROP TABLE IF EXISTS fornecedores;

CREATE TABLE fornecedores (
    setor              TEXT PRIMARY KEY, -- setor que o fornecedor atende (liga com produtos.setor)
    fornecedor         TEXT,             -- nome fictício do fornecedor
    prazo_entrega_dias INTEGER,          -- prazo de entrega em dias
    dia_atendimento    TEXT              -- dia da semana em que o fornecedor atende
);

INSERT INTO fornecedores (setor, fornecedor, prazo_entrega_dias, dia_atendimento) VALUES
    ('Mercearia', 'Distribuidora Central', 3, 'segunda'),
    ('Laticínios', 'Laticínios Vale Verde', 2, 'terça'),
    ('Bebidas', 'Bebidas Sul', 4, 'quarta'),
    ('Congelados', 'FrioMax Alimentos', 5, 'quinta'),
    ('Padaria', 'Panificadora Trigo Real', 1, 'segunda'),
    ('Limpeza', 'LimpaBem Distribuidora', 3, 'sexta');

DROP TABLE IF EXISTS pedidos;

CREATE TABLE pedidos (
    fornecedor  TEXT,    -- nome fictício do fornecedor
    setor       TEXT,    -- setor atendido pelo pedido
    quantidade  INTEGER, -- unidades pedidas
    data_pedido TEXT     -- data do pedido no formato AAAA-MM-DD
);
