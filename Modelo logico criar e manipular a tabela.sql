-- Apagar banco caso exista
DROP DATABASE IF EXISTS chamusca;

-- Criar banco de dados
CREATE DATABASE chamusca;

-- Selecionar banco
USE chamusca;

-- Criar tabela Clientes
CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    endereco VARCHAR(100),
    idade TINYINT,
    telefone VARCHAR(20)
);

-- Criar tabela Empresa
CREATE TABLE empresa (
    id_empresa INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    endereco VARCHAR(100),
    email VARCHAR(100),
    telefone VARCHAR(20)
);

-- Criar tabela Veiculo
CREATE TABLE veiculo (
    id_veiculo INT AUTO_INCREMENT PRIMARY KEY,
    id_empresa INT,
    valor_fipe DECIMAL(10,2),
    quilometragem DECIMAL(10,2),
    FOREIGN KEY (id_empresa) REFERENCES empresa(id_empresa)
);

-- Criar tabela Contrato
CREATE TABLE contrato (
    id_contrato INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    id_veiculo INT,
    data_devolucao DATE,
    valor_aluguel DECIMAL(10,2),
    km_inicial DECIMAL(10,2),
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
    FOREIGN KEY (id_veiculo) REFERENCES veiculo(id_veiculo)
);

-- Criar tabela Manutencao
CREATE TABLE manutencao (
    id_manutencao INT AUTO_INCREMENT PRIMARY KEY,
    id_contrato INT,
    valor_manutencao DECIMAL(10,2),
    tipo_manutencao VARCHAR(50),
    FOREIGN KEY (id_contrato) REFERENCES contrato(id_contrato)
);

-- Inserir clientes
INSERT INTO cliente (nome, email, endereco, idade, telefone)
VALUES
('Maria Silva', 'maria@email.com', 'Rua A', 30, '11999999999'),
('João Oliveira', 'joao@email.com', 'Rua B', 27, '21988888888'),
('Ana Costa', 'ana@email.com', 'Rua C', 25, '11977777777'),
('Ana Pereira', 'ana@gmail.com', 'Rua D', 28, '11966666666'),
('Bruno Costa', 'bruno@gmail.com', 'Rua E', 35, '11955555555'),
('Fernanda Alves', 'fernanda@gmail.com', 'Rua F', 22, '11944444444'),
('Ricardo Gomes', 'ricardo@gmail.com', 'Rua G', 45, '11933333333'),
('Juliana Rocha', 'juliana@gmail.com', 'Rua H', 31, '11922222222');

-- Inserir empresas
INSERT INTO empresa (nome, endereco, email, telefone)
VALUES
('FastCar', 'Av Paulista', 'fastcar@gmail.com', '11777777777'),
('MoveAuto', 'Rua Azul', 'moveauto@gmail.com', '11666666666');

-- Inserir veículos
INSERT INTO veiculo (id_empresa, valor_fipe, quilometragem)
VALUES
(1, 45000.00, 20000.00),
(2, 90000.00, 5000.00),
(1, 55000.00, 18000.00),
(2, 70000.00, 10000.00),
(1, 65000.00, 22000.00);

-- Inserir contratos
INSERT INTO contrato (id_cliente, id_veiculo, data_devolucao, valor_aluguel, km_inicial)
VALUES
(1, 2, '2026-04-15', 2200.00, 5000.00),
(2, 3, '2026-04-20', 1700.00, 18000.00),
(3, 4, '2026-04-22', 2100.00, 10000.00),
(4, 5, '2026-04-25', 1900.00, 22000.00),
(5, 1, '2026-04-30', 1600.00, 20000.00);

-- Inserir manutenções
INSERT INTO manutencao (id_contrato, valor_manutencao, tipo_manutencao)
VALUES
(1, 400.00, 'Troca de pneus'),
(2, 350.00, 'Troca de óleo'),
(3, 600.00, 'Revisão completa'),
(4, 450.00, 'Freios'),
(5, 300.00, 'Alinhamento');

-- Consultar todos os clientes
SELECT * FROM cliente;

-- Consultar telefone de Maria Silva
SELECT telefone
FROM cliente
WHERE nome = 'Maria Silva';

-- Mostrar cliente, locadora e valor do aluguel
SELECT c.nome AS cliente, e.nome AS locadora, con.valor_aluguel
FROM contrato con
JOIN cliente c ON con.id_cliente = c.id_cliente
JOIN veiculo v ON con.id_veiculo = v.id_veiculo
JOIN empresa e ON v.id_empresa = e.id_empresa;

-- Total gasto em manutenção por empresa
SELECT e.nome,
SUM(m.valor_manutencao) AS total_gasto_manutencao
FROM manutencao m
JOIN contrato con ON m.id_contrato = con.id_contrato
JOIN veiculo v ON con.id_veiculo = v.id_veiculo
JOIN empresa e ON v.id_empresa = e.id_empresa
GROUP BY e.nome;

-- Média de idade dos clientes com aluguel acima de 1500
SELECT AVG(idade) AS media_idade
FROM cliente
WHERE id_cliente IN (
    SELECT id_cliente
    FROM contrato
    WHERE valor_aluguel > 1500
);