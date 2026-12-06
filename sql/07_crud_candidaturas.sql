-- 06/12/2026 · CRUD com uma candidatura fictícia.
-- Execute apenas em um banco de laboratório, após os scripts 01 a 04.
-- Base esperada: candidaturas 100, 101 e 102; vaga 10 existente; ID 901 livre.
-- A transação protege a base de treino: este exemplo não usa COMMIT.

START TRANSACTION;

-- Conferir a base e confirmar que o ID de teste ainda não existe.
SELECT ID, STATUS, VAGA_ID FROM CANDIDATURA ORDER BY ID;
SELECT ID, STATUS, VAGA_ID FROM CANDIDATURA WHERE ID = 901; -- 0 linhas.

-- Criar e consultar a candidatura.
INSERT INTO CANDIDATURA (STATUS, ID, VAGA_ID)
VALUES ('Enviada', 901, 10);

-- Conferir com o mesmo filtro do UPDATE: 901 | Enviada | 10.
SELECT ID, STATUS, VAGA_ID FROM CANDIDATURA WHERE ID = 901;
UPDATE CANDIDATURA SET STATUS = 'Entrevista' WHERE ID = 901;

-- Conferir a alteração com o mesmo filtro do DELETE: 901 | Entrevista | 10.
SELECT ID, STATUS, VAGA_ID FROM CANDIDATURA WHERE ID = 901;
SELECT COUNT(*) AS total FROM CANDIDATURA; -- 4.
SELECT COUNT(*) AS total_filtrado FROM CANDIDATURA WHERE ID = 901; -- 1.
DELETE FROM CANDIDATURA WHERE ID = 901;

-- Verificar que só o registro de teste saiu.
SELECT ID, STATUS, VAGA_ID FROM CANDIDATURA WHERE ID = 901; -- 0 linhas.
SELECT COUNT(*) AS total FROM CANDIDATURA; -- 3.
SELECT ID, STATUS, VAGA_ID FROM CANDIDATURA ORDER BY ID; -- 100, 101 e 102.

ROLLBACK;
