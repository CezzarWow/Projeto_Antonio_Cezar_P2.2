-- Projeto Gregory - Papelaria no Balcao
-- Estrutura do banco de dados conforme o modelo logico da atividade.
-- Este arquivo cria somente as tabelas e relacionamentos.

CREATE DATABASE IF NOT EXISTS papelaria
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE papelaria;

CREATE TABLE IF NOT EXISTS Cliente (
    id_cliente INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(45) NOT NULL,
    telefone VARCHAR(45),
    email VARCHAR(45),
    PRIMARY KEY (id_cliente)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Categoria (
    id_categoria INT NOT NULL AUTO_INCREMENT,
    nome_categoria VARCHAR(45) NOT NULL,
    PRIMARY KEY (id_categoria)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Produto (
    id_produto INT NOT NULL AUTO_INCREMENT,
    nome_produto VARCHAR(45) NOT NULL,
    descricao VARCHAR(45),
    preco DECIMAL(10,2) NOT NULL,
    Categoria_id_categoria INT NOT NULL,
    PRIMARY KEY (id_produto),
    CONSTRAINT fk_produto_categoria
        FOREIGN KEY (Categoria_id_categoria)
        REFERENCES Categoria (id_categoria)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Pedido (
    id_pedido INT NOT NULL AUTO_INCREMENT,
    data_pedido VARCHAR(45),
    status VARCHAR(45) NOT NULL,
    Cliente_id_cliente INT NOT NULL,
    PRIMARY KEY (id_pedido),
    CONSTRAINT fk_pedido_cliente
        FOREIGN KEY (Cliente_id_cliente)
        REFERENCES Cliente (id_cliente)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS ItemPedido (
    Pedido_id_pedido INT NOT NULL,
    Produto_id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (Pedido_id_pedido, Produto_id_produto),
    CONSTRAINT fk_itempedido_pedido
        FOREIGN KEY (Pedido_id_pedido)
        REFERENCES Pedido (id_pedido),
    CONSTRAINT fk_itempedido_produto
        FOREIGN KEY (Produto_id_produto)
        REFERENCES Produto (id_produto)
) ENGINE=InnoDB;

SHOW TABLES;
