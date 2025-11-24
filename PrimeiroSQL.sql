CREATE DATABASE estoque;
USE estoque;

CREATE TABLE categorias(
 id INT PRIMARY KEY AUTO_INCREMENT,
 nome VARCHAR(100) NOT NULL UNIQUE
);

INSERT INTO categorias(id, nome) VALUES
(1, 'Liquido'),
(2, 'Salgado'),
(3, 'Doce');

CREATE TABLE itens(
	id INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL UNIQUE,
    preco DECIMAL(65, 2) NULL
);

SELECT * FROM itens;

INSERT INTO itens(nome, preco) VALUES
('Coca Cola 2L', 7.59),
('Coca Cola 1,5L', 5.59),
('Coca Cola 3L', 9.59);

UPDATE itens SET preco = 9.59 WHERE (id = 3);

UPDATE itens SET nome = 'Coca Cola 2,25L' WHERE (id = 3);

ALTER TABLE itens 
MODIFY COLUMN id INT AUTO_INCREMENT;

INSERT INTO itens(nome, preco)
VALUES ('Enroladinho', 5.00);

DELETE FROM itens
WHERE (id = 4);

ALTER TABLE itens
ADD COLUMN quantidade INT NOT NULL DEFAULT 0;

ALTER TABLE itens
ADD COLUMN descricao TEXT NOT NULL;

ALTER TABLE itens
DROP COLUMN descricao;

INSERT INTO categorias(nome)
VALUES ('Liquido'), ('Salgado'), ('Doce'); 

SELECT * FROM categorias ORDER BY id ASC;

ALTER TABLE itens
ADD COLUMN categoriaId INT NOT NULL;

UPDATE itens SET categoriaId = 1;

ALTER TABLE itens
ADD CONSTRAINT fk_categoriaId
FOREIGN KEY (categoriaId)
REFERENCES categorias(id);

INSERT INTO itens(nome, preco, categoriaId)
VALUES ('Coxinha', 5.70, 2), ('Brownie', 10, 3);

SELECT * FROM categorias;

CREATE VIEW VerTodosOsItens AS
SELECT itens.id, itens.nome, preco, categorias.nome AS 'categoria'
FROM itens
JOIN categorias ON categoriaId = categorias.id;

SELECT * FROM VerTodosOsItens;
