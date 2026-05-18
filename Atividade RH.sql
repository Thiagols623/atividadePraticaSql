CREATE DATABASE db_rh;

USE db_rh;

CREATE TABLE tb_colaboradores(
		id bigint AUTO_INCREMENT PRIMARY KEY,
        nome VARCHAR(255) NOT NULL,
        cargo VARCHAR(100) NOT NULL,
        salario DECIMAL(10,2) NOT NULL,
        dataadmissao DATE
        );
        
INSERT INTO tb_colaboradores(nome, cargo, salario, dataadmissao)
VALUES
("Thiago Lima", "Desenvolvedor Java", 4500.00, "2026-05-18"),
("Maria Souza", "Analista de RH", 3800.00, "2025-11-10"),
("Carlos Mendes", "Gerente de Projetos", 7500.00, "2023-08-22"),
("Fernanda Alves", "Desenvolvedora Frontend", 5200.00, "2024-02-15"),
("Juliana Rocha", "UX Designer", 4800.00, "2022-09-30"),
("Rafael Costa", "Analista de Dados", 6100.00, "2021-06-18"),
("Patricia Lima", "Assistente Administrativo", 2500.00, "2025-01-05"),
("Bruno Martins", "Desenvolvedor Backend", 5800.00, "2023-12-01"),
("Camila Ferreira", "Recrutadora", 3400.00, "2024-07-20"),
("Lucas Oliveira", "Suporte Técnico", 2900.00, "2022-03-11");

SELECT * FROM tb_colaboradores;

SELECT * FROM tb_colaboradores WHERE salario > 2000;

SELECT * FROM tb_colaboradores WHERE salario < 2000;

UPDATE tb_colaboradores
SET salario = 1900.00
WHERE id = 10;

ALTER TABLE tb_colaboradores
RENAME COLUMN dataadmissao TO data_admissao;

UPDATE tb_colaboradores
SET data_admissao = "2026-03-11"
WHERE id = 10;



        
        
        
        
        
        
        
		


