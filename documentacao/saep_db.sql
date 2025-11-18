-- CRIAÇÃO DO BANCO DE DADOS

CREATE DATABASE saep_db;
USE saep_db;

-- TABELA: usuarios_usuario
-- (Modelo: Usuario)

CREATE TABLE usuarios_usuario (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR(100) NOT NULL,
    username VARCHAR(50) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    cargo VARCHAR(50) NOT NULL
);

-- Inserção de dados
INSERT INTO usuarios_usuario (nome, username, senha, cargo) VALUES
('Bruna Barbosa', 'bruna', '123', 'Admin'),
('João Silva', 'joao', 'abc', 'Gerente'),
('Mariana Souza', 'mariana', 'senha123', 'Operador');

-- TABELA: produtos_produto
-- (Modelo: Produto — atualizado)

CREATE TABLE produtos_produto (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    quantidade_estoque INTEGER DEFAULT 0,
    estoque_minimo INTEGER DEFAULT 0,
    descricao VARCHAR(255),
    tensao VARCHAR(20),
    dimensoes VARCHAR(50),
    resolucao_tela VARCHAR(30),
    armazenamento VARCHAR(20),
    conectividade VARCHAR(100)
);

INSERT INTO produtos_produto
(nome, categoria, preco, quantidade_estoque, estoque_minimo, descricao,
 tensao, dimensoes, resolucao_tela, armazenamento, conectividade)
VALUES
('Teclado Mecânico RGB', 'Periféricos', 249.90, 15, 5, 'Switch Blue RGB',
 'N/A', '44x15x4 cm', 'N/A', 'N/A', 'USB'),
('Mouse Gamer 7200 DPI', 'Periféricos', 129.90, 8, 3, 'Mouse ergonômico RGB',
 'N/A', '12x6x4 cm', 'N/A', 'N/A', 'USB'),
('Notebook Lenovo i5', 'Computadores', 3299.00, 3, 1, '8GB RAM, SSD 256GB',
 'Bivolt', '32x22x2 cm', 'Full HD 1920x1080', '256GB SSD', 'Wi-Fi, Bluetooth');

-- TABELA: estoque_movimentacao
-- (Modelo: Movimentacao)

CREATE TABLE estoque_movimentacao (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    produto_id INTEGER NOT NULL,
    tipo VARCHAR(10) NOT NULL,
    quantidade INTEGER NOT NULL,
    data DATE NOT NULL,
    FOREIGN KEY (produto_id)
        REFERENCES produtos_produto(id)
        ON DELETE CASCADE
);

-- Inserção de dados
INSERT INTO estoque_movimentacao (produto_id, tipo, quantidade, data) VALUES
(1, 'entrada', 10, '2025-05-01'),
(2, 'saida', 2, '2025-05-02'),
(3, 'entrada', 1, '2025-05-03');