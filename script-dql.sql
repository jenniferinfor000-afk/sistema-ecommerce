-- =========================================================
-- PROJETO: SISTEMA DE E-COMMERCE
-- ARQUIVO: script-dql.sql
-- ETAPA: Consultas, Investigacoes e Relatorios
-- SGBD: MySQL 8.0.16 ou superior
-- =========================================================

-- =========================================================
-- CENARIO 1 - CONFERENCIA DOS REGISTROS
-- =========================================================

-- Quantos registros existem em cada tabela?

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

-- =========================================================
-- INVESTIGACAO PARA SANEAMENTO
-- =========================================================

-- 1. Investigar o telefone do cliente 1.
SELECT id_cliente, nome, telefone
FROM CLIENTE
WHERE id_cliente = 1;

-- 2. Investigar o email do cliente 2.
SELECT id_cliente, nome, email
FROM CLIENTE
WHERE id_cliente = 2;

-- 3. Investigar o telefone do cliente 3.
SELECT id_cliente, nome, telefone
FROM CLIENTE
WHERE id_cliente = 3;

-- 4. Investigar o preco do produto 3.
SELECT id_produto, nome, preco
FROM PRODUTO
WHERE id_produto = 3;

-- 5. Investigar o estoque do produto 4.
SELECT id_produto, nome, estoque
FROM PRODUTO
WHERE id_produto = 4;

-- 6. Investigar o status do pedido 3.
SELECT id_pedido, status
FROM PEDIDO
WHERE id_pedido = 3;

-- 7. Investigar o pedido 4 e sua observacao.
SELECT id_pedido, status, observacao
FROM PEDIDO
WHERE id_pedido = 4;

-- 8. Investigar o telefone do fornecedor 5.
SELECT id_fornecedor, nome, telefone
FROM FORNECEDOR
WHERE id_fornecedor = 5;

-- =========================================================
-- INVESTIGACAO PARA EXPURGO (DELETES)
-- =========================================================

-- 1. Verificar o pagamento relacionado ao pedido 5.
SELECT id_pagamento, id_pedido, valor, status
FROM PAGAMENTO
WHERE id_pedido = 5;

-- 2. Verificar os itens relacionados ao pedido 5.
SELECT id_item, id_pedido, id_produto, quantidade, subtotal
FROM ITEM_PEDIDO
WHERE id_pedido = 5;

-- 3. Verificar os dados do pedido 5.
SELECT id_pedido, id_cliente, valor_total, status
FROM PEDIDO
WHERE id_pedido = 5;

-- 4. Verificar o endereco relacionado ao cliente 5.
SELECT id_endereco, id_cliente, rua, cidade
FROM ENDERECO
WHERE id_cliente = 5;

-- =========================================================
-- ETAPA 3.1 - RELATORIO DE CRUZAMENTO COMPLETO
-- =========================================================

-- Clientes, produtos adquiridos e valores dos pedidos.

SELECT
    pe.id_pedido,
    cl.nome AS cliente,
    pr.nome AS produto,
    ip.quantidade,
    ip.preco_unitario,
    ip.subtotal,
    pe.valor_total,
    pe.status AS status_pedido,
    pa.forma_pagamento,
    pe.data_pedido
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

-- =========================================================
-- ETAPA 3.2 - RELATORIO DE OCIOSIDADE
-- =========================================================

-- Clientes cadastrados que nunca realizaram pedidos.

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

-- =========================================================
-- ETAPA 3.3 - RELATORIO DE INDICADORES E AGRUPAMENTO
-- =========================================================

-- Faturamento e quantidade de produtos vendidos por categoria.

SELECT
    ca.nome AS categoria,
    COUNT(ip.id_item) AS quantidade_de_itens,
    SUM(ip.quantidade) AS unidades_vendidas,
    SUM(ip.subtotal) AS faturamento_total,
    AVG(ip.preco_unitario) AS preco_medio
FROM CATEGORIA ca
INNER JOIN PRODUTO pr
    ON ca.id_categoria = pr.id_categoria
INNER JOIN ITEM_PEDIDO ip
    ON pr.id_produto = ip.id_produto
GROUP BY ca.id_categoria, ca.nome
ORDER BY faturamento_total DESC;

-- FIM DO DQL
