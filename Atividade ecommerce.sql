CREATE DATABASE db_ecommerce;

USE db_ecommerce;

CREATE TABLE tb_produtos(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    categoria VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    quantidade INT,
    marca VARCHAR(100)
);

INSERT INTO tb_produtos(nome, categoria, preco, quantidade, marca)
VALUES
("Notebook Gamer", "Informática", 4500.00, 10, "Dell"),
("Smartphone Galaxy", "Celulares", 3200.00, 15, "Samsung"),
("Mouse Gamer", "Periféricos", 180.00, 30, "Logitech"),
("Teclado Mecânico", "Periféricos", 350.00, 20, "Redragon"),
("Monitor 27 Polegadas", "Informática", 1200.00, 8, "LG"),
("Cadeira Gamer", "Móveis", 950.00, 5, "DXRacer"),
("Fone Bluetooth", "Áudio", 280.00, 25, "JBL"),
("Smart TV 50", "Eletrônicos", 2800.00, 6, "Philips");

SELECT * FROM tb_produtos
WHERE preco > 500;

SELECT * FROM tb_produtos
WHERE preco < 500;

UPDATE tb_produtos
SET preco = 399.90
WHERE id = 4;