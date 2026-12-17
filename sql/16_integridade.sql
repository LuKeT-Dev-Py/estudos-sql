-- Integridade referencial e obrigatoriedade de campos (MySQL 8.0).
-- Use um banco NOVO e vazio, criado conforme o README.
-- Todos os dados são fictícios; este exemplo não depende dos demais scripts.

CREATE TABLE VAGAS (
    ID INT PRIMARY KEY,
    CARGO VARCHAR(80) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE CANDIDATURA (
    ID INT PRIMARY KEY,
    VAGA_ID INT NOT NULL,
    DATA_CANDIDATURA DATE,
    FOREIGN KEY (VAGA_ID) REFERENCES VAGAS(ID)
) ENGINE=InnoDB;

INSERT INTO VAGAS (ID, CARGO)
VALUES (10, 'Estágio Python'), (11, 'Estágio Dados');

INSERT INTO CANDIDATURA (ID, VAGA_ID, DATA_CANDIDATURA)
VALUES (100, 10, '2026-12-01'), (101, 11, '2026-12-02');

-- Antes: DATA_CANDIDATURA permite NULL.
DESC CANDIDATURA;

-- A regra passa a exigir data em todas as candidaturas.
ALTER TABLE CANDIDATURA MODIFY COLUMN DATA_CANDIDATURA DATE NOT NULL;

-- Depois: a coluna DATA_CANDIDATURA mostra Null = NO.
DESC CANDIDATURA;

-- Execute as tentativas abaixo UMA POR VEZ, sem o comentário inicial.
-- Caso 1: vaga existente, data ausente. Erro esperado: 1048.
-- INSERT INTO CANDIDATURA (ID, VAGA_ID, DATA_CANDIDATURA) VALUES (102, 10, NULL);

-- Caso 2: data válida, vaga inexistente. Erro esperado: 1452.
-- INSERT INTO CANDIDATURA (ID, VAGA_ID, DATA_CANDIDATURA) VALUES (103, 99, '2026-12-03');

-- Rode estas consultas novamente após as duas tentativas.
-- Resultado esperado: somente os IDs válidos 100 e 101.
SELECT ID, VAGA_ID, DATA_CANDIDATURA
FROM CANDIDATURA
ORDER BY ID;

-- Resultado esperado: 2 candidaturas.
SELECT COUNT(*) AS TOTAL FROM CANDIDATURA;
