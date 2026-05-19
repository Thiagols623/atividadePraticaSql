CREATE DATABASE db_construindo_vidas;

USE db_construindo_vidas;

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
    valor DECIMAL(8,2) NOT NULL,
    categoria_id BIGINT,
    PRIMARY KEY (id),
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome_categoria, setor)
VALUES
("Hidráulica", "Construção"),
("Elétrica", "Construção"),
("Ferramentas", "Equipamentos"),
("Tintas", "Acabamento"),
("Pisos", "Revestimento");

INSERT INTO tb_produtos
(nome, marca, quantidade_estoque, valor, categoria_id)
VALUES
("Cano PVC", "Tigre", 50, 120.00, 1),

("Fio Elétrico", "Sil", 100, 145.00, 2),

("Martelo", "Tramontina", 30, 80.00, 3),

("Tinta Branca", "Suvinil", 25, 130.00, 4),

("Piso Cerâmico", "Portobello", 60, 110.00, 5),

("Chave de Fenda", "Vonder", 40, 75.00, 3),

("Cimento", "Votoran", 90, 45.00, 1),

("Conector Elétrico", "Foxlux", 70, 95.00, 2);

SELECT * FROM tb_produtos
WHERE valor > 100.00;

SELECT * FROM tb_produtos
WHERE valor BETWEEN 70.00 AND 150.00;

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
WHERE tb_categorias.nome_categoria = "Hidráulica";