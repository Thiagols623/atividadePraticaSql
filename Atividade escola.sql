CREATE DATABASE db_escola;

USE db_escola;

CREATE TABLE tb_estudantes(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    idade INT,
    turma VARCHAR(50),
    nota DECIMAL(3,1),
    data_matricula DATE
);

INSERT INTO tb_estudantes(nome, idade, turma, nota, data_matricula)
VALUES
("Thiago Lima", 17, "3A", 8.5, "2025-01-10"),
("Maria Souza", 16, "2B", 6.8, "2025-01-12"),
("Carlos Mendes", 15, "1A", 7.2, "2025-01-15"),
("Fernanda Alves", 17, "3B", 9.1, "2025-01-18"),
("Juliana Rocha", 16, "2A", 5.9, "2025-01-20"),
("Rafael Costa", 15, "1B", 7.8, "2025-01-22"),
("Patricia Lima", 17, "3C", 6.5, "2025-01-25"),
("Lucas Oliveira", 16, "2C", 8.0, "2025-01-28");

SELECT * FROM tb_estudantes
WHERE nota > 7.0;

SELECT * FROM tb_estudantes
WHERE nota < 7.0;

UPDATE tb_estudantes
SET nota = 7.5
WHERE id = 2;