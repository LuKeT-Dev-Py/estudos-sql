-- 30/11/2026 · Consultas com WHERE.
-- A vaga deve existir antes da candidatura que referencia seu ID.

INSERT INTO VAGAS (CARGO, ID, EMPRESA_ID)
VALUES ('Estágio Python', 13, 1);

INSERT INTO CANDIDATURA (STATUS, ID, VAGA_ID)
VALUES ('Enviada', 102, 13);

-- Mesmo cargo, empresas possivelmente diferentes: IDs 10, 12 e 13.
SELECT ID, CARGO, EMPRESA_ID FROM VAGAS
WHERE CARGO = 'Estágio Python'
ORDER BY ID;

-- Mesma empresa, cargos possivelmente diferentes: IDs 10, 11 e 13.
SELECT ID, CARGO, EMPRESA_ID FROM VAGAS
WHERE EMPRESA_ID = 1
ORDER BY ID;

-- Cada resultado fornece o ID para a próxima consulta.
SELECT ID, STATUS, VAGA_ID FROM CANDIDATURA WHERE ID = 102; -- VAGA_ID = 13
SELECT ID, CARGO, EMPRESA_ID FROM VAGAS WHERE ID = 13;     -- EMPRESA_ID = 1
SELECT ID, NOME FROM EMPRESA WHERE ID = 1;                -- ACME
