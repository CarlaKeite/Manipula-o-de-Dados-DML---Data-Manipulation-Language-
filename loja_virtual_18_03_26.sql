CREATE DATABASE loja_virtual;

USE loja_virtual;

CREATE TABLE produtos_loja_virtual (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco VARCHAR(100) UNIQUE,
    quantidade_estoque VARCHAR(15),
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE produtos_loja_virtual ADD descricao VARCHAR (255);

ALTER TABLE produtos_loja_virtual MODIFY preco DECIMAL(8, 2) NOT NULL;

ALTER TABLE produtos_loja_virtual DROP COLUMN quantidade_estoque;

/*DROP TABLE produtos_loja_virtual;*/

CREATE TABLE clientes_loja_virtual (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
   email VARCHAR(100) UNIQUE,
    cidade VARCHAR(15)
    );

INSERT INTO `clientes_loja_virtual`(id,nome,email,cidade)VALUES(1,'Andre','machadojlle@gmail.com','Joinville');
INSERT INTO `clientes_loja_virtual`(id,nome,email,cidade)VALUES(2,'Tiago','tiago_jlle@gmail.com','São Francisco do Sul');
INSERT INTO `clientes_loja_virtual`(id,nome,email,cidade)VALUES(3,'Joao','joao_jlle@gmail.com','Jaraguá do Sul');
INSERT INTO `clientes_loja_virtual`(id,nome,email,cidade)VALUES(4,'Gustavo','gustavo_machadojlle@gmail.com','Corupá');
INSERT INTO `clientes_loja_virtual`(id,nome,email,cidade)VALUES(5,'Emerson','emerson_amanciojlle@gmail.com','Criciúma');

select *from clientes_loja_virtual;

select *from clientes_loja_virtual order by nome ASC;

select *from clientes_loja_virtual limit 2;

SELECT DISTINCT cidade FROM clientes_loja_virtual;

SELECT DISTINCT cidade, COUNT(*) AS total_clientes FROM clientes_loja_virtual GROUP BY cidade;

SELECT DISTINCT cidade, COUNT(*) AS total_clientes FROM clientes_loja_virtual GROUP BY cidade HAVING COUNT(*)>1;

select *from clientes_loja_virtual WHERE cidade = 'Joinville';
select *from clientes_loja_virtual WHERE id>1;
select *from clientes_loja_virtual WHERE id BETWEEN 1 AND 2;
select *from clientes_loja_virtual WHERE cidade IN ('São Francisco do Sul','Joinville');
select *from clientes_loja_virtual WHERE nome LIKE 'M%';
select *from clientes_loja_virtual WHERE cidade = 'Joinville' AND id>1;
select *from clientes_loja_virtual WHERE cidade = 'Joinville' OR cidade = 'São Francisco do Sul';
select *from clientes_loja_virtual WHERE NOT cidade = 'Jaraguá do Sul';

UPDATE clientes_loja_virtual SET email='machadojlle@gmail.com' WHERE id=1;

/*TRUNCATE TABLE clientes_loja_virtual;*/

-- 1. Criar a tabela funcionários
CREATE TABLE funcionarios (
    id_funcionario INT PRIMARY KEY,
    nome VARCHAR(100),
    email VARCHAR(100),
    cargo VARCHAR(100)
);

-- 1. Inserir três registros (um por um) [cite: 586]
INSERT INTO funcionarios (id_funcionario, nome, email, cargo) 
VALUES (1, 'Alice Costa', 'alice@email.com', 'Analista');

INSERT INTO funcionarios (id_funcionario, nome, email, cargo) 
VALUES (2, 'João Silva', 'joao@email.com', 'Desenvolvedor');

INSERT INTO funcionarios (id_funcionario, nome, email, cargo) 
VALUES (3, 'Beatriz Souza', 'beatriz@email.com', 'Analista');

-- 2. Inserção de Múltiplos Registros Inserindo cinco registros de uma só vez para maior desempenho.

INSERT INTO funcionarios (id_funcionario, nome, email, cargo) 
VALUES 
(4, 'Carlos Lima', 'carlos@email.com', 'Gerente'),
(5, 'Daniela Reis', 'daniela@email.com', 'Designer'),
(6, 'Eduardo Farias', 'eduardo@email.com', 'Analista'),
(7, 'Fernanda Mota', 'fernanda@email.com', 'Desenvolvedor'),
(8, 'João Santos', 'santos.joao@email.com', 'Estagiário');




 








