-- Dados adicionais para o simulado de junções.
-- Selecione o banco do simulado e aplique os scripts 01, 02, 03 e 04 antes deste.

INSERT INTO EMPRESA (NOME, ID)
VALUES ('Aurora', 3);

INSERT INTO CANDIDATURA (STATUS, ID, VAGA_ID) VALUES
    ('Entrevista', 103, 10),
    ('Recusada', 104, 12);
