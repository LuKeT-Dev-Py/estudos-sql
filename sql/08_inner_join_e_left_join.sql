-- 08/12/2026 · INNER JOIN, LEFT JOIN e filtros no ON ou no WHERE.
-- Execute no banco fictício do README, depois dos scripts 01 a 04.
-- A empresa do exemplo é temporária: o ROLLBACK não a grava na base.

START TRANSACTION;
INSERT INTO EMPRESA (NOME, ID) VALUES ('Empresa Exemplo', 3);

-- 1A. Empresas e vagas: só os pares que existem (4 linhas).
SELECT E.id AS empresa_id, E.nome, V.id AS vaga_id, V.cargo
FROM EMPRESA E
INNER JOIN VAGAS V ON E.id = V.empresa_id
ORDER BY E.id, V.id;

-- 1B. Preserva também a Empresa Exemplo, sem vagas (5 linhas).
-- O NULL vem de VAGAS: não existe uma vaga correspondente.
SELECT E.id AS empresa_id, E.nome, V.id AS vaga_id, V.cargo
FROM EMPRESA E
LEFT JOIN VAGAS V ON E.id = V.empresa_id
ORDER BY E.id, V.id;

-- 2A. Vagas e candidaturas: a vaga 11 não aparece (3 linhas).
SELECT V.id AS vaga_id, C.id AS candidatura_id, C.status
FROM VAGAS V
INNER JOIN CANDIDATURA C ON V.id = C.vaga_id
ORDER BY V.id, C.id;

-- 2B. Preserva também a vaga 11, sem candidaturas (4 linhas).
SELECT V.id AS vaga_id, C.id AS candidatura_id, C.status
FROM VAGAS V
LEFT JOIN CANDIDATURA C ON V.id = C.vaga_id
ORDER BY V.id, C.id;

-- 3A. WHERE filtra depois da junção: só a vaga 12 passa.
SELECT V.id AS vaga_id, C.id AS candidatura_id, C.status
FROM VAGAS V
LEFT JOIN CANDIDATURA C ON V.id = C.vaga_id
WHERE C.status = 'Entrevista'
ORDER BY V.id, C.id;

-- 3B. ON limita o pareamento: as quatro vagas continuam na saída.
-- A vaga 11 não tem candidatura; 10 e 13 têm, mas não em entrevista.
SELECT V.id AS vaga_id, C.id AS candidatura_id, C.status
FROM VAGAS V
LEFT JOIN CANDIDATURA C
    ON V.id = C.vaga_id AND C.status = 'Entrevista'
ORDER BY V.id, C.id;

ROLLBACK;
