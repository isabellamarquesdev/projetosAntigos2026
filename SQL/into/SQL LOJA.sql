DROP DATABASE IF EXISTS db_loja_online;

CREATE DATABASE db_loja_online;

USE db_loja_online;

CREATE TABLE cliente(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(1000) NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefone VARCHAR(200)
);

CREATE TABLE produto(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT DEFAULT 0
);

CREATE TABLE compra(
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    data_compra DATE NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id)
);

CREATE TABLE item_carrinho(
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_compra INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    valor_unitario DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_compra) REFERENCES compra(id),
    FOREIGN KEY (id_produto) REFERENCES produto(id)
);

INSERT INTO cliente(nome, email, telefone) VALUES
('Maria', 'maria@email.com', '(15)111111-1111'),
('Jorge o Construtor', 'jorge@email.com', '(15)22222-222'),
('Pedro Pedreiro', 'pedro@email.com', '(15)111111-1111');

INSERT INTO produto(nome, preco, estoque) VALUES
('Mouse Gamer', 120.50, 50),
('Teclado', 250.49, 100),
('Headset', 100.50, 50),
('Monitor 24 polegadas', 850.50, 10);

INSERT INTO compra(id_cliente, data_compra) VALUES
(1, '2026-09-09'),
(2, '2026-09-10'),
(3, '2026-09-11');

INSERT INTO item_carrinho(id_compra, id_produto, quantidade, valor_unitario) VALUES
(1, 1, 2, 120.50),
(1, 3, 1, 100.50),
(2, 4, 1, 850.00),
(2, 4, 1, 850.00),
(3, 2, 2, 250.49);