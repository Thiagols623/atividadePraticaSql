CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT,
    tipo VARCHAR(50) NOT NULL,
    tamanho VARCHAR(30) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE tb_pizzas (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    ingredientes VARCHAR(255),
    borda_recheada BOOLEAN,
    valor DECIMAL(6,2) NOT NULL,
    categoria_id BIGINT,
    PRIMARY KEY (id),
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (tipo, tamanho)
VALUES 
("Salgada", "Pequena"),
("Salgada", "Média"),
("Salgada", "Grande"),
("Doce", "Média"),
("Doce", "Grande");

INSERT INTO tb_pizzas 
(nome, ingredientes, borda_recheada, valor, categoria_id)
VALUES
("Calabresa", "Calabresa, cebola e queijo", true, 42.00, 2),

("Mussarela", "Queijo mussarela e tomate", false, 38.00, 1),

("Frango com Catupiry", "Frango desfiado e catupiry", true, 55.00, 3),

("Marguerita", "Tomate, manjericão e queijo", false, 48.00, 2),

("Portuguesa", "Presunto, ovo, cebola e azeitona", true, 60.00, 3),

("Chocolate", "Chocolate ao leite e morango", false, 52.00, 4),

("Romeu e Julieta", "Queijo e goiabada", true, 58.00, 5),

("Milho com Bacon", "Milho, bacon e queijo", true, 46.00, 2);

SELECT * FROM tb_pizzas
WHERE valor > 45.00;

SELECT * FROM tb_pizzas
WHERE valor BETWEEN 50.00 AND 100.00;

SELECT * FROM tb_pizzas
WHERE nome LIKE "%M%";

SELECT 
    tb_pizzas.nome,
    tb_pizzas.valor,
    tb_categorias.tipo,
    tb_categorias.tamanho
FROM tb_pizzas
INNER JOIN tb_categorias
ON tb_pizzas.categoria_id = tb_categorias.id;

SELECT 
    tb_pizzas.nome,
    tb_pizzas.valor,
    tb_categorias.tipo,
    tb_categorias.tamanho
FROM tb_pizzas
INNER JOIN tb_categorias
ON tb_pizzas.categoria_id = tb_categorias.id
WHERE tb_categorias.tipo = "Doce";