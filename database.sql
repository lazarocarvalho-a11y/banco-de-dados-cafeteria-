-- database.sql
-- Criação do banco de dados e tabelas para o sistema da cafeteria

-- Cria o banco de dados (opcional, dependendo do SGBD)
CREATE DATABASE IF NOT EXISTS cafeteria_db;
USE cafeteria_db;

-- Tabela: produtos
CREATE TABLE produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    categoria ENUM('bebida', 'comida', 'doce') NOT NULL
);

-- Tabela: pedidos
CREATE TABLE pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_nome VARCHAR(100) NOT NULL,
    data_pedido DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('pendente', 'preparando', 'entregue', 'cancelado') DEFAULT 'pendente'
);

-- Tabela: itens_pedido (relacionamento N:N)
CREATE TABLE itens_pedido (
    pedido_id INT NOT NULL,
    produto_id INT NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    PRIMARY KEY (pedido_id, produto_id),
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id) ON DELETE CASCADE,
    FOREIGN KEY (produto_id) REFERENCES produtos(id) ON DELETE RESTRICT
);

-- Inserção de dados na tabela produtos
INSERT INTO produtos (nome, preco, categoria) VALUES
('Café Espresso', 5.50, 'bebida'),
('Cappuccino', 8.00, 'bebida'),
('Bolo de Chocolate', 12.00, 'doce'),
('Sanduíche Natural', 15.00, 'comida');

-- Inserção de dados na tabela pedidos
INSERT INTO pedidos (cliente_nome, data_pedido, status) VALUES
('Ana Silva', '2025-11-02 09:30:00', 'entregue'),
('Carlos Souza', '2025-11-02 10:15:00', 'preparando'),
('Maria Oliveira', '2025-11-02 11:00:00', 'pendente');

-- Inserção de itens nos pedidos
INSERT INTO itens_pedido (pedido_id, produto_id, quantidade) VALUES
(1, 1, 2),  -- Ana pediu 2 Cafés Espresso
(1, 3, 1),  -- Ana pediu 1 Bolo de Chocolate
(2, 2, 1),  -- Carlos pediu 1 Cappuccino
(2, 4, 1),  -- Carlos pediu 1 Sanduíche Natural
(3, 1, 1),  -- Maria pediu 1 Café Espresso
(3, 2, 1);  -- Maria pediu 1 Cappuccino