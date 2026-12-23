-- Execute uma única vez na base recém-criada pelos scripts 01 e 02.
-- ROLLBACK: a candidatura 100 começa e termina como Enviada.
SELECT id, status FROM CANDIDATURA WHERE id = 100;

BEGIN;
UPDATE CANDIDATURA SET status = 'Entrevista' WHERE id = 100;
SELECT id, status FROM CANDIDATURA WHERE id = 100;
ROLLBACK;

SELECT id, status FROM CANDIDATURA WHERE id = 100;

-- COMMIT: a candidatura 100 permanece Entrevista.
BEGIN;
UPDATE CANDIDATURA SET status = 'Entrevista' WHERE id = 100;
SELECT id, status FROM CANDIDATURA WHERE id = 100;
COMMIT;

SELECT id, status FROM CANDIDATURA WHERE id = 100;
-- Abra uma nova conexão e repita o último SELECT para verificar a persistência.
