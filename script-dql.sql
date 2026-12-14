-- =====================================================
-- PROJETO: SISTEMA DE E-COMMERCE
-- ARQUIVO: script-dql.sql
-- ETAPA: Consultas e Relatorios
-- SGBD: MySQL 8.0.16 ou superior
-- =====================================================

USE ecommerce_atividade;

-- CENARIO 1 - Conferencia da quantidade de registros.
-- Pergunta: Quantos registros existem em cada tabela?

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

-- CENARIO 2 - Historico de compras.
-- Pergunta: Quais clientes compraram, quais produtos
-- foram adquiridos e como os pagamentos foram realizados?

SELECT
    pe.id_pedido,
    cl.nome AS cliente,
    pr.nome AS produto,
    ip.quantidade,
    pe.valor_total,
    pa.forma_pagamento,
    pa.status AS status_pagamento
FROM PEDIDO pe
INNER JOIN CLIENTE cl
    ON pe.id_cliente = cl.id_cliente
INNER JOIN ITEM_PEDIDO ip
    ON pe.id_pedido = ip.id_pedido
INNER JOIN PRODUTO pr
    ON ip.id_produto = pr.id_produto
INNER JOIN PAGAMENTO pa
    ON pe.id_pedido = pa.id_pedido
ORDER BY pe.data_pedido DESC, pe.valor_total DESC;
-- =====================================================
-- INVESTIGAÇÃO PARA EXPURGO (DELETES)
-- =====================================================

USE ecommerce_atividade;

-- INVESTIGAÇÃO DO PEDIDO 5
-- Verifica os itens relacionados ao pedido.

SELECT *
FROM ITEM_PEDIDO
WHERE id_pedido = 5;

-- Resultado encontrado:
-- Registrar os dados retornados pelo MySQL.

-- Verifica o pagamento relacionado ao pedido.

SELECT *
FROM PAGAMENTO
WHERE id_pedido = 5;

-- Resultado encontrado:
-- Registrar os dados retornados pelo MySQL.

-- Verifica o pedido que será removido.

SELECT *
FROM PEDIDO
WHERE id_pedido = 5;

-- Resultado encontrado:
-- Registrar os dados retornados pelo MySQL.-- =====================================================
-- INVESTIGAÇÃO PARA EXPURGO (DELETES)
-- =====================================================

USE ecommerce_atividade;

-- INVESTIGAÇÃO DO PEDIDO 5
-- Verifica os itens relacionados ao pedido.

SELECT *
FROM ITEM_PEDIDO
WHERE id_pedido = 5;

-- Resultado encontrado:
-- Registrar os dados retornados pelo MySQL.

-- Verifica o pagamento relacionado ao pedido.

SELECT *
FROM PAGAMENTO
WHERE id_pedido = 5;

-- Resultado encontrado:
-- Registrar os dados retornados pelo MySQL.

-- Verifica o pedido que será removido.

SELECT *
FROM PEDIDO
WHERE id_pedido = 5;

-- Resultado encontrado:
-- Registrar os dados retornados pelo MySQL.
-- =====================================================
-- ETAPA 3.2 - RELATORIO DE OCIOSIDADE
-- =====================================================

-- Pergunta: Quais clientes nunca realizaram pedidos?

SELECT
    cl.id_cliente,
    cl.nome,
    pe.id_pedido,
    ip.id_item
FROM CLIENTE cl
LEFT JOIN PEDIDO pe
    ON cl.id_cliente = pe.id_cliente
LEFT JOIN ITEM_PEDIDO ip
    ON pe.id_pedido = ip.id_pedido
WHERE pe.id_pedido IS NULL
ORDER BY cl.nome ASC;

-- Resultado encontrado:
-- Registrar o resultado da consulta.
-- =====================================================
-- ETAPA 3.3 - RELATORIO DE INDICADORES
-- =====================================================

-- Pergunta: Qual categoria apresenta maior faturamento
-- e quantidade de produtos vendidos?

SELECT
    ca.nome AS categoria,
    COUNT(ip.id_item) AS quantidade_itens,
    SUM(ip.subtotal) AS faturamento_total,
    AVG(ip.preco_unitario) AS preco_medio
FROM CATEGORIA ca
INNER JOIN PRODUTO pr
    ON ca.id_categoria = pr.id_categoria
INNER JOIN ITEM_PEDIDO ip
    ON pr.id_produto = ip.id_produto
GROUP BY ca.id_categoria, ca.nome
ORDER BY faturamento_total DESC;
-- =====================================================
-- INVESTIGACAO ANTES DOS UPDATES
-- =====================================================

-- 1. Verificar o telefone do cliente 1.
SELECT id_cliente, nome, telefone
FROM CLIENTE
WHERE id_cliente = 1;

-- Resultado esperado:
-- Ana Beatriz Souza | (84) 99911-1001


-- 2. Verificar o email do cliente 2.
SELECT id_cliente, nome, email
FROM CLIENTE
WHERE id_cliente = 2;

-- Resultado esperado:
-- Lucas Ferreira Lima | lucas.lima@email.com


-- 3. Verificar o cadastro do cliente 3.
SELECT id_cliente, nome, ativo
FROM CLIENTE
WHERE id_cliente = 3;

-- Resultado esperado:
-- Mariana Costa Alves | TRUE


-- 4. Verificar o preco do produto 3.
SELECT id_produto, nome, preco
FROM PRODUTO
WHERE id_produto = 3;

-- Resultado esperado:
-- Camiseta Basica | 59.90


-- 5. Verificar o estoque do produto 4.
SELECT id_produto, nome, estoque
FROM PRODUTO
WHERE id_produto = 4;

-- Resultado esperado:
-- Tenis Urbano | 18


-- 6. Verificar o status do pedido 3.
SELECT id_pedido, status
FROM PEDIDO
WHERE id_pedido = 3;

-- Resultado esperado:
-- Pedido 3 | pago


-- 7. Verificar o pedido 4 e sua observacao.
SELECT id_pedido, status, observacao
FROM PEDIDO
WHERE id_pedido = 4;

-- Resultado esperado:
-- Pedido 4 | pago | (vazio)


-- 8. Verificar o telefone do fornecedor 5.
SELECT id_fornecedor, nome, telefone
FROM FORNECEDOR
WHERE id_fornecedor = 5;

-- Resultado esperado:
-- Livraria Saber | (31) 3333-1005-- =====================================================
-- INVESTIGACAO ANTES DOS UPDATES
-- =====================================================

-- 1. Verificar o telefone do cliente 1.
SELECT id_cliente, nome, telefone
FROM CLIENTE
WHERE id_cliente = 1;

-- Resultado esperado:
-- Ana Beatriz Souza | (84) 99911-1001


-- 2. Verificar o email do cliente 2.
SELECT id_cliente, nome, email
FROM CLIENTE
WHERE id_cliente = 2;

-- Resultado esperado:
-- Lucas Ferreira Lima | lucas.lima@email.com


-- 3. Verificar o cadastro do cliente 3.
SELECT id_cliente, nome, ativo
FROM CLIENTE
WHERE id_cliente = 3;

-- Resultado esperado:
-- Mariana Costa Alves | TRUE


-- 4. Verificar o preco do produto 3.
SELECT id_produto, nome, preco
FROM PRODUTO
WHERE id_produto = 3;

-- Resultado esperado:
-- Camiseta Basica | 59.90


-- 5. Verificar o estoque do produto 4.
SELECT id_produto, nome, estoque
FROM PRODUTO
WHERE id_produto = 4;

-- Resultado esperado:
-- Tenis Urbano | 18


-- 6. Verificar o status do pedido 3.
SELECT id_pedido, status
FROM PEDIDO
WHERE id_pedido = 3;

-- Resultado esperado:
-- Pedido 3 | pago


-- 7. Verificar o pedido 4 e sua observacao.
SELECT id_pedido, status, observacao
FROM PEDIDO
WHERE id_pedido = 4;

-- Resultado esperado:
-- Pedido 4 | pago | (vazio)


-- 8. Verificar o telefone do fornecedor 5.
SELECT id_fornecedor, nome, telefone
FROM FORNECEDOR
WHERE id_fornecedor = 5;

-- Resultado esperado:
-- Livraria Saber | (31) 3333-1005
    
-- Resultado encontrado:
-- Registrar o resultado da consulta.
