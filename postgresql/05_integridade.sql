-- DEMONSTRAÇÃO COM ERRO INTENCIONAL.
-- Execute os comandos um por vez na mesma sessão interativa do psql.
-- Não rode com ON_ERROR_STOP=1, pois isso interromperia um script
-- antes do ROLLBACK e da consulta final.

BEGIN;

INSERT INTO CANDIDATURA (status, id, vaga_id, data_candidatura)
VALUES ('Entrevista', 105, 11, DATE '2027-01-01');

-- A primeira inserção é válida e visível nesta mesma transação.
SELECT id, status FROM CANDIDATURA WHERE id = 105;

-- Erro esperado: a vaga 99 não existe (foreign_key_violation, SQLSTATE 23503).
INSERT INTO CANDIDATURA (status, id, vaga_id, data_candidatura)
VALUES ('Entrevista', 106, 99, DATE '2027-02-01');

-- A transação está em erro: encerre-a antes de consultar novamente.
ROLLBACK;

-- Resultado esperado: nenhuma das duas candidaturas foi gravada.
SELECT id, status FROM CANDIDATURA WHERE id IN (105, 106) ORDER BY id;
SELECT COUNT(*) AS candidaturas FROM CANDIDATURA;
