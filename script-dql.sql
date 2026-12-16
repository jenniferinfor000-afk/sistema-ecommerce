-- =========================================================
-- PROJETO: SISTEMA DE E-COMMERCE
-- ARQUIVO: script-dql.sql
-- ETAPA: Consultas, Investigacoes e Relatorios
-- SGBD: MySQL 8.0.16 ou superior
-- =========================================================

USE ecommerce_atividade;


-- =========================================================
-- CONFERENCIA INICIAL DA BASE
-- =========================================================

-- Pergunta:
-- Quantos registros existem em cada tabela antes do saneamento?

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

-- Resultado esperado antes do saneamento:
-- CLIENTE: 5
-- ENDERECO: 5
-- CATEGORIA: 5
-- FORNECEDOR: 5
-- PRODUTO: 5
-- PEDIDO: 5
-- ITEM_PEDIDO: 5
-- PAGAMENTO: 5


-- =========================================================
-- INVESTIGACAO PARA SANEAMENTO (UPDATES)
-- Executar antes dos UPDATEs do script-dml.sql.
-- =========================================================

-- 1. Investigar o telefone do cliente 1.

SELECT id_cliente, nome, telefone
FROM CLIENTE
WHERE id_cliente = 1;

-- Resultado esperado:
-- 1 | Ana Beatriz Souza | (84) 99911-1001


-- 2. Investigar o email do cliente 2.

SELECT id_cliente, nome, email
FROM CLIENTE
WHERE id_cliente = 2;

-- Resultado esperado:
-- 2 | Lucas Ferreira Lima | lucas.lima@email.com


-- 3. Investigar o telefone do cliente 3.

SELECT id_cliente, nome, telefone
FROM CLIENTE
WHERE id_cliente = 3;

-- Resultado esperado:
-- 3 | Mariana Costa Alves | (84) 99911-1003


-- 4. Investigar o preco do produto 3.

SELECT id_produto, nome, preco
FROM PRODUTO
WHERE id_produto = 3;

-- Resultado esperado:
-- 3 | Camiseta Basica | 59.90


-- 5. Investigar o estoque do produto 4.

SELECT id_produto, nome, estoque
FROM PRODUTO
WHERE id_produto = 4;

-- Resultado esperado:
-- 4 | Tenis Urbano | 18


-- 6. Investigar o status do pedido 3.

SELECT id_pedido, status
FROM PEDIDO
WHERE id_pedido = 3;

-- Resultado esperado:
-- 3 | pago


-- 7. Investigar o pedido 4 e sua observacao.

SELECT id_pedido, status, observacao
FROM PEDIDO
WHERE id_pedido = 4;

-- Resultado esperado:
-- 4 | pago | (vazio)


-- 8. Investigar o telefone do fornecedor 5.

SELECT id_fornecedor, nome, telefone
FROM FORNECEDOR
WHERE id_fornecedor = 5;

-- Resultado esperado:
-- 5 | Livraria Saber | (31) 3333-1005


-- =========================================================
-- INVESTIGACAO PARA EXPURGO (DELETES)
-- Executar antes dos DELETEs do script-dml.sql.
-- =========================================================

-- O objetivo e verificar as dependencias do pedido 5,
-- identificado como operacao de teste cancelada.


-- 1. Verificar o pagamento relacionado ao pedido 5.

SELECT id_pagamento, id_pedido, valor, status
FROM PAGAMENTO
WHERE id_pedido = 5;

-- Resultado esperado:
-- 5 | 5 | 89.90 | estornado


-- 2. Verificar os itens relacionados ao pedido 5.

SELECT id_item, id_pedido, id_produto, quantidade, subtotal
FROM ITEM_PEDIDO
WHERE id_pedido = 5;

-- Resultado esperado:
-- 5 | 5 | 5 | 1 | 89.90


-- 3. Verificar os dados do pedido 5.

SELECT id_pedido, id_cliente, valor_total, status
FROM PEDIDO
WHERE id_pedido = 5;

-- Resultado esperado:
-- 5 | 5 | 89.90 | cancelado


-- 4. Verificar se existem enderecos relacionados ao cliente 5.

SELECT id_endereco, id_cliente, rua, cidade
FROM ENDERECO
WHERE id_cliente = 5;

-- Resultado esperado:
-- 5 | 5 | Rua da Praia | Tibau do Sul


-- 5. Verificar as dependencias do pedido 5.

SELECT
    (SELECT COUNT(*) FROM PAGAMENTO WHERE id_pedido = 5) AS total_pagamentos,
    (SELECT COUNT(*) FROM ITEM_PEDIDO WHERE id_pedido = 5) AS total_itens;

-- Resultado esperado:
-- total_pagamentos = 1
-- total_itens = 1


-- Ordem correta de exclusao:
-- 1. PAGAMENTO
-- 2. ITEM_PEDIDO
-- 3. PEDIDO
--
-- O endereco pertence ao cliente 5 e nao sera excluido,
-- pois o cadastro do cliente sera mantido.


-- =========================================================
-- ETAPA 3.1 - RELATORIO DE CRUZAMENTO COMPLETO
-- INNER JOIN + ORDER BY
-- =========================================================

-- Pergunta:
-- Quais clientes realizaram compras, quais produtos
-- adquiriram e qual foi o valor de cada pedido?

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

-- Resultado esperado apos o saneamento:
-- Pedido 4 | Pedro Henrique Santos | Tenis Urbano
-- Pedido 3 | Mariana Costa Alves | Camiseta Basica
-- Pedido 2 | Lucas Ferreira Lima | Notebook Essencial 15
-- Pedido 1 | Ana Beatriz Souza | Smartphone Conecta X


-- =========================================================
-- ETAPA 3.2 - RELATORIO DE OCIOSIDADE
-- LEFT JOIN + WHERE IS NULL
-- =========================================================

-- Pergunta:
-- Quais clientes estao cadastrados, mas nunca realizaram
-- pedidos na loja?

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

-- Resultado esperado apos o saneamento:
-- 5 | Camila Oliveira Rocha | NULL | NULL


-- =========================================================
-- ETAPA 3.3 - RELATORIO DE INDICADORES E AGRUPAMENTO
-- INNER JOIN + GROUP BY + FUNCOES DE AGREGACAO
-- =========================================================

-- Pergunta:
-- Qual categoria apresenta maior faturamento e quantidade
-- de produtos vendidos?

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

INNER JOIN PEDIDO pe
    ON ip.id_pedido = pe.id_pedido

WHERE pe.status <> 'cancelado'

GROUP BY ca.id_categoria, ca.nome

ORDER BY faturamento_total DESC;

-- Resultado esperado apos o saneamento:
-- Informatica | 1 item | 1 unidade | 2899.90 | 2899.90
-- Eletronicos | 1 item | 1 unidade | 1499.90 | 1499.90
-- Calcados | 1 item | 1 unidade | 199.90 | 199.90
-- Roupas | 1 item | 2 unidades | 119.80 | 59.90

-- FIM DO DQL
