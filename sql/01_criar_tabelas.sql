-- 24/11/2026 · Estrutura inicial e primeiros registros.
-- Execute em um banco de laboratório novo, conforme o README.
-- Nesta etapa as tabelas existem, mas as ligações entram depois.

CREATE TABLE EMPRESA (
    NOME VARCHAR(20) NOT NULL,
    ID INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE VAGAS (
    CARGO VARCHAR(10) NOT NULL,
    ID INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE CANDIDATURA (
    STATUS VARCHAR(10) NOT NULL,
    ID INT PRIMARY KEY
) ENGINE=InnoDB;

-- Conferência da estrutura: a coluna ID aparece com a marca PRI.
DESC EMPRESA;

INSERT INTO EMPRESA (NOME, ID) VALUES
    ('ACME', 1),
    ('Beta', 2);

-- Conferência dos dados: ACME / 1 e Beta / 2.
SELECT NOME, ID FROM EMPRESA ORDER BY ID;
