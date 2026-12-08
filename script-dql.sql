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
ORDER BY pe.data_pedido DESC;
