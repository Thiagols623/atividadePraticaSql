CREATE DATABASE db_farmacia_bem_estar;

USE db_farmacia_bem_estar;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT,
    nome_categoria VARCHAR(100) NOT NULL,
    setor VARCHAR(100) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    marca VARCHAR(100) NOT NULL,
    quantidade_estoque INT,
    valor DECIMAL(6,2) NOT NULL,
    categoria_id BIGINT,
    PRIMARY KEY (id),
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome_categoria, setor)
VALUES
("Medicamentos", "Saúde"),
("Cosméticos", "Beleza"),
("Higiene Pessoal", "Cuidados"),
("Vitaminas", "Suplementos"),
("Infantil", "Bebês");

INSERT INTO tb_produtos
(nome, marca, quantidade_estoque, valor, categoria_id)
VALUES
("Paracetamol", "Medley", 50, 12.50, 1),

("Creme Hidratante", "Nivea", 20, 35.00, 2),

("Shampoo Anticaspa", "Clear", 30, 28.90, 3),

("Vitamina C", "Centrum", 15, 55.00, 4),

("Fralda Infantil", "Pampers", 40, 65.00, 5),

("Condicionador", "Pantene", 25, 22.00, 3),

("Colágeno", "Sanavita", 18, 58.00, 4),

("Creme Facial", "L'Oréal", 12, 75.00, 2);

SELECT * FROM tb_produtos
WHERE valor > 50.00;

SELECT * FROM tb_produtos
WHERE valor BETWEEN 5.00 AND 60.00;

SELECT * FROM tb_produtos
WHERE nome LIKE "%C%";

SELECT
    tb_produtos.nome,
    tb_produtos.marca,
    tb_produtos.valor,
    tb_categorias.nome_categoria,
    tb_categorias.setor
FROM tb_produtos
INNER JOIN tb_categorias
ON tb_produtos.categoria_id = tb_categorias.id;

SELECT
    tb_produtos.nome,
    tb_produtos.marca,
    tb_produtos.valor,
    tb_categorias.nome_categoria
FROM tb_produtos
INNER JOIN tb_categorias
ON tb_produtos.categoria_id = tb_categorias.id
WHERE tb_categorias.nome_categoria = "Cosméticos";