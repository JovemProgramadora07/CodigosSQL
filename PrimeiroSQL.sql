CREATE DATABASE estoque;

USE estoque;

CREATE TABLE itens(
	id INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL UNIQUE,
    preco DECIMAL(65, 2) NULL
);

SELECT * FROM itens;

INSERT INTO itens
VALUES (1, 'Coca Cola 2L', 7.59);

INSERT INTO itens
VALUES (2, 'Coca Cola 1,5L', 5.59);

INSERT INTO itens(id, nome)
VALUES (3, 'Coca Cola 3L');

UPDATE itens SET preco = 9.59 WHERE (id = 3);

UPDATE itens SET nome = 'Coca Cola 3,5L' WHERE (id = 3);

SELECT *
FROM itens
WHERE (preco = 5.59);

DELETE FROM itens
WHERE (id = 2);

ALTER TABLE itens 
MODIFY COLUMN id INT AUTO_INCREMENT;

INSERT INTO itens(nome, preco)
VALUES ('Enroladinho', 5.00);

ALTER TABLE itens
ADD COLUMN quantidade INT NOT NULL DEFAULT 0;

ALTER TABLE itens
ADD COLUMN descricao TEXT NOT NULL;

ALTER TABLE itens
DROP COLUMN descricao; 