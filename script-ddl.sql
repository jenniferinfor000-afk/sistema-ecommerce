-- =========================================================
-- PROJETO: SISTEMA DE E-COMMERCE
-- ARQUIVO: script-ddl.sql
-- ETAPA: Implementacao SQL - DDL
-- SGBD: MySQL 8.0.16 ou superior
--
-- Este script amplia a estrutura inicial do projeto.
-- Execute este arquivo antes do script-dml.sql.
-- =========================================================

CREATE DATABASE IF NOT EXISTS ecommerce_atividade;
USE ecommerce_atividade;

-- Remocao das tabelas na ordem inversa das dependencias.
-- Os scripts anteriores permanecem no repositorio como historico.
DROP TABLE IF EXISTS ITEM_PEDIDO;
DROP TABLE IF EXISTS PAGAMENTO;
DROP TABLE IF EXISTS PEDIDO;
DROP TABLE IF EXISTS PRODUTO;
DROP TABLE IF EXISTS FORNECEDOR;
DROP TABLE IF EXISTS ENDERECO;
DROP TABLE IF EXISTS CATEGORIA;
DROP TABLE IF EXISTS CLIENTE;

-- 1. CLIENTE: pessoa que realiza compras na loja.
CREATE TABLE CLIENTE (
    id_cliente INT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) NOT NULL,
    email VARCHAR(120) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    data_cadastro DATE NOT NULL,
    CONSTRAINT pk_cliente PRIMARY KEY (id_cliente),
    CONSTRAINT uq_cliente_cpf UNIQUE (cpf),
    CONSTRAINT uq_cliente_email UNIQUE (email)
);

-- 2. CATEGORIA: classificacao dos produtos.
CREATE TABLE CATEGORIA (
    id_categoria INT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(255),
    data_criacao DATE NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT pk_categoria PRIMARY KEY (id_categoria),
    CONSTRAINT uq_categoria_nome UNIQUE (nome)
);

-- 3. FORNECEDOR: empresa que fornece produtos para a loja.
CREATE TABLE FORNECEDOR (
    id_fornecedor INT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cnpj VARCHAR(18) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    email VARCHAR(120) NOT NULL,
    CONSTRAINT pk_fornecedor PRIMARY KEY (id_fornecedor),
    CONSTRAINT uq_fornecedor_cnpj UNIQUE (cnpj),
    CONSTRAINT uq_fornecedor_email UNIQUE (email)
);

-- 4. ENDERECO: enderecos cadastrados pelos clientes.
CREATE TABLE ENDERECO (
    id_endereco INT AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    rua VARCHAR(120) NOT NULL,
    numero VARCHAR(15) NOT NULL,
    cidade VARCHAR(80) NOT NULL,
    estado CHAR(2) NOT NULL,
    cep VARCHAR(10) NOT NULL,
    CONSTRAINT pk_endereco PRIMARY KEY (id_endereco),
    CONSTRAINT fk_endereco_cliente
        FOREIGN KEY (id_cliente) REFERENCES CLIENTE(id_cliente)
);

-- 5. PRODUTO: catalogo de itens disponiveis para venda.
CREATE TABLE PRODUTO (
    id_produto INT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(255),
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL DEFAULT 0,
    id_categoria INT NOT NULL,
    id_fornecedor INT NOT NULL,
    CONSTRAINT pk_produto PRIMARY KEY (id_produto),
    CONSTRAINT uq_produto_nome UNIQUE (nome),
    CONSTRAINT chk_produto_preco CHECK (preco > 0),
    CONSTRAINT chk_produto_estoque CHECK (estoque >= 0),
    CONSTRAINT fk_produto_categoria
        FOREIGN KEY (id_categoria) REFERENCES CATEGORIA(id_categoria),
    CONSTRAINT fk_produto_fornecedor
        FOREIGN KEY (id_fornecedor) REFERENCES FORNECEDOR(id_fornecedor)
);

-- 6. PEDIDO: compra realizada por um cliente.
CREATE TABLE PEDIDO (
    id_pedido INT AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    data_pedido DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    valor_total DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'pendente',
    CONSTRAINT pk_pedido PRIMARY KEY (id_pedido),
    CONSTRAINT chk_pedido_valor CHECK (valor_total >= 0),
    CONSTRAINT chk_pedido_status
        CHECK (status IN ('pendente', 'pago', 'enviado', 'entregue', 'cancelado')),
    CONSTRAINT fk_pedido_cliente
        FOREIGN KEY (id_cliente) REFERENCES CLIENTE(id_cliente)
);

-- 7. ITEM_PEDIDO: produtos e quantidades que compoem cada pedido.
CREATE TABLE ITEM_PEDIDO (
    id_item INT AUTO_INCREMENT,
    id_pedido INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_item_pedido PRIMARY KEY (id_item),
    CONSTRAINT uq_item_pedido_produto UNIQUE (id_pedido, id_produto),
    CONSTRAINT chk_item_quantidade CHECK (quantidade > 0),
    CONSTRAINT chk_item_preco CHECK (preco_unitario > 0),
    CONSTRAINT chk_item_subtotal CHECK (subtotal >= 0),
    CONSTRAINT fk_item_pedido
        FOREIGN KEY (id_pedido) REFERENCES PEDIDO(id_pedido),
    CONSTRAINT fk_item_produto
        FOREIGN KEY (id_produto) REFERENCES PRODUTO(id_produto)
);

-- 8. PAGAMENTO: registro do pagamento de cada pedido.
CREATE TABLE PAGAMENTO (
    id_pagamento INT AUTO_INCREMENT,
    id_pedido INT NOT NULL,
    data_pagamento DATETIME NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    forma_pagamento VARCHAR(20) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'aprovado',
    CONSTRAINT pk_pagamento PRIMARY KEY (id_pagamento),
    CONSTRAINT uq_pagamento_pedido UNIQUE (id_pedido),
    CONSTRAINT chk_pagamento_valor CHECK (valor > 0),
    CONSTRAINT chk_pagamento_forma
        CHECK (forma_pagamento IN ('pix', 'cartao', 'boleto')),
    CONSTRAINT chk_pagamento_status
        CHECK (status IN ('pendente', 'aprovado', 'recusado', 'estornado')),
    CONSTRAINT fk_pagamento_pedido
        FOREIGN KEY (id_pedido) REFERENCES PEDIDO(id_pedido)
);

-- Fim do DDL: 8 tabelas criadas.
-- =========================================================
-- ETAPA 1 - MANUTENCAO EVOLUTIVA DO BANCO DE DADOS
-- =========================================================

USE ecommerce_atividade;

-- ALTERACAO 1 - Tabela CLIENTE
-- Regra de negocio:
-- A loja precisa identificar quais clientes possuem
-- cadastros ativos para facilitar o controle operacional.
-- DEFAULT TRUE permite manter os clientes antigos ativos.

ALTER TABLE CLIENTE
ADD COLUMN ativo BOOLEAN NOT NULL DEFAULT TRUE;

-- ALTERACAO 2 - Tabela PEDIDO
-- Regra de negocio:
-- A equipe precisa registrar observacoes sobre os pedidos,
-- como solicitacoes especiais e informacoes de entrega.
-- DEFAULT '' evita deixar os registros antigos sem valor.

ALTER TABLE PEDIDO
ADD COLUMN observacao VARCHAR(255) NOT NULL DEFAULT '';

-- ALTERACAO 3 - Ampliacao do telefone do CLIENTE
-- Regra de negocio:
-- Permitir o armazenamento de numeros de telefone maiores,
-- incluindo codigos de pais e novas necessidades de contato.

ALTER TABLE CLIENTE
MODIFY COLUMN telefone VARCHAR(30) NOT NULL;

-- FIM DA ETAPA 1 - EVOLUCAO DA ESTRUTURA-- =========================================================
-- ETAPA 1 - MANUTENCAO EVOLUTIVA DO BANCO DE DADOS
-- =========================================================

USE ecommerce_atividade;

-- ALTERACAO 1 - Tabela CLIENTE
-- Regra de negocio:
-- A loja precisa identificar quais clientes possuem
-- cadastros ativos para facilitar o controle operacional.
-- DEFAULT TRUE permite manter os clientes antigos ativos.

ALTER TABLE CLIENTE
ADD COLUMN ativo BOOLEAN NOT NULL DEFAULT TRUE;

-- ALTERACAO 2 - Tabela PEDIDO
-- Regra de negocio:
-- A equipe precisa registrar observacoes sobre os pedidos,
-- como solicitacoes especiais e informacoes de entrega.
-- DEFAULT '' evita deixar os registros antigos sem valor.

ALTER TABLE PEDIDO
ADD COLUMN observacao VARCHAR(255) NOT NULL DEFAULT '';

-- ALTERACAO 3 - Ampliacao do telefone do CLIENTE
-- Regra de negocio:
-- Permitir o armazenamento de numeros de telefone maiores,
-- incluindo codigos de pais e novas necessidades de contato.

ALTER TABLE CLIENTE
MODIFY COLUMN telefone VARCHAR(30) NOT NULL;

-- FIM DA ETAPA 1 - EVOLUCAO DA ESTRUTURA
-- =====================================================
-- INVESTIGAÇÃO PARA SANEAMENTO (UPDATES)
-- =====================================================

-- 1. Cliente com telefone que precisa de atualização.
SELECT id_cliente, nome, telefone
FROM CLIENTE
WHERE id_cliente = 1;

-- 2. Cliente com e-mail que precisa de atualização.
SELECT id_cliente, nome, email
FROM CLIENTE
WHERE id_cliente = 2;

-- 3. Cliente para verificar o campo ativo.
SELECT id_cliente, nome
FROM CLIENTE
WHERE id_cliente = 3;

-- 4. Produto para revisão de preço.
SELECT id_produto, nome, preco
FROM PRODUTO
WHERE id_produto = 3;

-- 5. Produto para revisão de estoque.
SELECT id_produto, nome, estoque
FROM PRODUTO
WHERE id_produto = 4;

-- 6. Pedido para atualização de status.
SELECT id_pedido, status
FROM PEDIDO
WHERE id_pedido = 3;

-- 7. Pedido para atualização de observação.
SELECT id_pedido, status
FROM PEDIDO
WHERE id_pedido = 4;

-- 8. Fornecedor para atualização cadastral.
SELECT id_fornecedor, nome, telefone
FROM FORNECEDOR
WHERE id_fornecedor = 5;
