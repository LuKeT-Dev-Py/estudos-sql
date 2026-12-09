-- Preparação completa do simulado do Passo 6.
-- Execute uma vez, com um banco novo e vazio já selecionado.
-- Este arquivo já reúne os dados de 01 a 04 e 09; não reaplique esses scripts.

-- 1. Crie as tabelas na ordem das dependências.
CREATE TABLE EMPRESA (
    NOME VARCHAR(20) NOT NULL,
    ID INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE VAGAS (
    CARGO VARCHAR(30) NOT NULL,
    ID INT PRIMARY KEY,
    EMPRESA_ID INT NOT NULL,
    FOREIGN KEY (EMPRESA_ID) REFERENCES EMPRESA (ID)
) ENGINE=InnoDB;

CREATE TABLE CANDIDATURA (
    STATUS VARCHAR(10) NOT NULL,
    ID INT PRIMARY KEY,
    VAGA_ID INT NOT NULL,
    FOREIGN KEY (VAGA_ID) REFERENCES VAGAS (ID)
) ENGINE=InnoDB;

-- 2. Cadastre empresas, depois vagas e depois candidaturas.
INSERT INTO EMPRESA (ID, NOME) VALUES
    (1, 'ACME'),
    (2, 'Beta'),
    (3, 'Aurora');

INSERT INTO VAGAS (ID, CARGO, EMPRESA_ID) VALUES
    (10, 'Estágio Python', 1),
    (11, 'Estágio Dados', 1),
    (12, 'Estágio Python', 2),
    (13, 'Estágio Python', 1);

INSERT INTO CANDIDATURA (ID, STATUS, VAGA_ID) VALUES
    (100, 'Enviada', 10),
    (101, 'Entrevista', 12),
    (102, 'Enviada', 13),
    (103, 'Entrevista', 10),
    (104, 'Recusada', 12);

-- 3. Confira os registros iniciais antes do simulado.
SELECT ID, NOME FROM EMPRESA ORDER BY ID;
SELECT ID, CARGO, EMPRESA_ID FROM VAGAS ORDER BY ID;
SELECT ID, STATUS, VAGA_ID FROM CANDIDATURA ORDER BY ID;
