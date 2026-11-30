-- 27/11/2026 · Da candidatura à vaga.
-- CANDIDATURA ainda está vazia. A vaga 10 já foi cadastrada.

INSERT INTO VAGAS (CARGO, ID, EMPRESA_ID) VALUES
    ('Estágio Dados', 11, 1),
    ('Estágio Python', 12, 2);

ALTER TABLE CANDIDATURA ADD COLUMN VAGA_ID INT NOT NULL;
ALTER TABLE CANDIDATURA
    ADD FOREIGN KEY (VAGA_ID) REFERENCES VAGAS (ID);

INSERT INTO CANDIDATURA (STATUS, ID, VAGA_ID) VALUES
    ('Enviada', 100, 10),
    ('Entrevista', 101, 12);

SHOW CREATE TABLE CANDIDATURA;
SELECT ID, STATUS, VAGA_ID FROM CANDIDATURA ORDER BY ID;

-- Testes de rejeição: copie e execute um INSERT por vez.
-- A vaga 99 não existe. O MySQL retorna o erro 1452 (chave estrangeira).
-- INSERT INTO CANDIDATURA (STATUS, ID, VAGA_ID) VALUES ('Enviada', 199, 99);
-- O ID 100 já existe. O MySQL retorna o erro 1062 (chave primária).
-- INSERT INTO CANDIDATURA (STATUS, ID, VAGA_ID) VALUES ('Entrevista', 100, 11);

-- Após as duas tentativas, repita o SELECT: devem restar os IDs 100 e 101.
-- NOT NULL exige que STATUS não seja NULL; não limita os textos aceitos.
