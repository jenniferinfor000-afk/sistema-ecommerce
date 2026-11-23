-- =========================================================
-- PROJETO: SISTEMA DE E-COMMERCE
-- ARQUIVO: script-dml.sql
-- ETAPA: Implementacao SQL - DML com narrativa de dados
-- SGBD: MySQL 8.0.16 ou superior
--
-- Execute este arquivo somente depois do script-ddl.sql.
-- =========================================================

USE ecommerce_atividade;

-- CENARIO 1 - Organizacao inicial do catalogo.
-- Antes de iniciar as vendas, a equipe cria as categorias
-- para organizar os produtos da loja virtual.
INSERT INTO CATEGORIA
(id_categoria, nome, descricao, data_criacao, ativo) VALUES
(1, 'Eletronicos', 'Aparelhos eletronicos para uso pessoal.', '2026-10-01', TRUE),
(2, 'Informatica', 'Computadores e perifericos.', '2026-10-01', TRUE),
(3, 'Roupas', 'Pecas de vestuario.', '2026-10-01', TRUE),
(4, 'Calcados', 'Calcados para diferentes ocasioes.', '2026-10-01', TRUE),
(5, 'Livros', 'Livros de estudo e entretenimento.', '2026-10-01', TRUE);

-- CENARIO 2 - Cadastro dos fornecedores.
-- A loja estabelece parceria com empresas que fornecerao
-- os produtos vendidos no catalogo.
INSERT INTO FORNECEDOR
(id_fornecedor, nome, cnpj, telefone, email) VALUES
(1, 'Tech Nordeste Distribuidora', '12.345.678/0001-90', '(84) 3333-1001', 'vendas@technordeste.com.br'),
(2, 'Conecta Brasil', '23.456.789/0001-01', '(11) 3333-1002', 'comercial@conectabrasil.com.br'),
(3, 'Moda Atual Atacado', '34.567.890/0001-12', '(84) 3333-1003', 'pedidos@modaatual.com.br'),
(4, 'Calcados Central', '45.678.901/0001-23', '(21) 3333-1004', 'contato@calcadoscentral.com.br'),
(5, 'Livraria Saber', '56.789.012/0001-34', '(31) 3333-1005', 'vendas@livrariasaber.com.br');

-- CENARIO 3 - Cadastro dos primeiros clientes.
-- Na semana de inauguracao, cinco consumidores criam suas
-- contas para realizar compras na loja virtual.
INSERT INTO CLIENTE
(id_cliente, nome, cpf, email, telefone, data_cadastro) VALUES
(1, 'Ana Beatriz Souza', '111.222.333-44', 'ana.souza@email.com', '(84) 99911-1001', '2026-10-05'),
(2, 'Lucas Ferreira Lima', '222.333.444-55', 'lucas.lima@email.com', '(84) 99911-1002', '2026-10-05'),
(3, 'Mariana Costa Alves', '333.444.555-66', 'mariana.alves@email.com', '(84) 99911-1003', '2026-10-06'),
(4, 'Pedro Henrique Santos', '444.555.666-77', 'pedro.santos@email.com', '(84) 99911-1004', '2026-10-06'),
(5, 'Camila Oliveira Rocha', '555.666.777-88', 'camila.rocha@email.com', '(84) 99911-1005', '2026-10-07');

-- CENARIO 4 - Registro dos enderecos de entrega.
-- Depois do cadastro, os clientes informam onde desejam
-- receber as compras realizadas no aplicativo.
INSERT INTO ENDERECO
(id_endereco, id_cliente, rua, numero, cidade, estado, cep) VALUES
(1, 1, 'Rua das Flores', '120', 'Canguaretama', 'RN', '59190-000'),
(2, 2, 'Avenida Prudente de Morais', '450', 'Natal', 'RN', '59020-400'),
(3, 3, 'Rua do Sol', '85', 'Goianinha', 'RN', '59173-000'),
(4, 4, 'Rua Nova', '210', 'Parnamirim', 'RN', '59140-000'),
(5, 5, 'Rua da Praia', '35', 'Tibau do Sul', 'RN', '59178-000');

-- CENARIO 5 - Cadastro dos produtos.
-- Com categorias e fornecedores cadastrados, a loja inclui
-- os primeiros produtos, seus precos e quantidades em estoque.
INSERT INTO PRODUTO
(id_produto, nome, descricao, preco, estoque, id_categoria, id_fornecedor) VALUES
(1, 'Smartphone Conecta X', 'Celular com armazenamento de 128 GB.', 1499.90, 20, 1, 2),
(2, 'Notebook Essencial 15', 'Notebook para estudos e trabalho.', 2899.90, 12, 2, 1),
(3, 'Camiseta Basica', 'Camiseta casual de algodao.', 59.90, 40, 3, 3),
(4, 'Tenis Urbano', 'Tenis casual para uso diario.', 199.90, 18, 4, 4),
(5, 'Livro de SQL', 'Livro introdutorio sobre banco de dados.', 89.90, 25, 5, 5);

-- CENARIO 6 - Realizacao dos primeiros pedidos.
-- No inicio das vendas, os clientes escolhem produtos e
-- confirmam seus pedidos na loja virtual.
INSERT INTO PEDIDO
(id_pedido, id_cliente, data_pedido, valor_total, status) VALUES
(1, 1, '2026-10-08 09:15:00', 1499.90, 'pago'),
(2, 2, '2026-10-08 10:30:00', 2899.90, 'pago'),
(3, 3, '2026-10-09 14:20:00', 119.80, 'pago'),
(4, 4, '2026-10-10 11:05:00', 199.90, 'pago'),
(5, 5, '2026-10-10 16:40:00', 89.90, 'pago');

-- CENARIO 7 - Detalhamento dos itens de cada pedido.
-- O sistema registra os produtos comprados, a quantidade
-- e o preco praticado no momento da compra.
INSERT INTO ITEM_PEDIDO
(id_item, id_pedido, id_produto, quantidade, preco_unitario, subtotal) VALUES
(1, 1, 1, 1, 1499.90, 1499.90),
(2, 2, 2, 1, 2899.90, 2899.90),
(3, 3, 3, 2, 59.90, 119.80),
(4, 4, 4, 1, 199.90, 199.90),
(5, 5, 5, 1, 89.90, 89.90);

-- CENARIO 8 - Confirmacao dos pagamentos.
-- Depois de finalizar os pedidos, os clientes realizam os
-- pagamentos e o sistema armazena a forma e a confirmacao.
INSERT INTO PAGAMENTO
(id_pagamento, id_pedido, data_pagamento, valor, forma_pagamento, status) VALUES
(1, 1, '2026-10-08 09:18:00', 1499.90, 'pix', 'aprovado'),
(2, 2, '2026-10-08 10:35:00', 2899.90, 'cartao', 'aprovado'),
(3, 3, '2026-10-09 14:25:00', 119.80, 'pix', 'aprovado'),
(4, 4, '2026-10-10 11:10:00', 199.90, 'boleto', 'aprovado'),
(5, 5, '2026-10-10 16:45:00', 89.90, 'cartao', 'aprovado');

-- CENARIO 9 - Conferencia da quantidade de registros.
-- A consulta verifica se as oito tabelas possuem pelo menos
-- cinco registros, conforme solicitado na atividade.
SELECT 'CLIENTE' AS tabela, COUNT(*) AS total FROM CLIENTE
UNION ALL
SELECT 'ENDERECO', COUNT(*) FROM ENDERECO
UNION ALL
SELECT 'CATEGORIA', COUNT(*) FROM CATEGORIA
UNION ALL
SELECT 'FORNECEDOR', COUNT(*) FROM FORNECEDOR
UNION ALL
SELECT 'PRODUTO', COUNT(*) FROM PRODUTO
UNION ALL
SELECT 'PEDIDO', COUNT(*) FROM PEDIDO
UNION ALL
SELECT 'ITEM_PEDIDO', COUNT(*) FROM ITEM_PEDIDO
UNION ALL
SELECT 'PAGAMENTO', COUNT(*) FROM PAGAMENTO;

-- CENARIO 10 - Consulta do historico de compras.
-- A equipe confere os pedidos relacionando cliente, produto
-- e pagamento para acompanhar as primeiras vendas.
SELECT
    pe.id_pedido,
    cl.nome AS cliente,
    pr.nome AS produto,
    ip.quantidade,
    pe.valor_total,
    pa.forma_pagamento,
    pa.status AS status_pagamento
FROM PEDIDO pe
INNER JOIN CLIENTE cl ON pe.id_cliente = cl.id_cliente
INNER JOIN ITEM_PEDIDO ip ON pe.id_pedido = ip.id_pedido
INNER JOIN PRODUTO pr ON ip.id_produto = pr.id_produto
INNER JOIN PAGAMENTO pa ON pe.id_pedido = pa.id_pedido
ORDER BY pe.data_pedido;

-- Fim do DML e das consultas de verificacao.
