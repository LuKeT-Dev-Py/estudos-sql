-- Contagens por status e por empresa · 11/12/2026
-- MySQL 8.0. Com um banco de laboratório selecionado, prepare os dados
-- uma única vez com simulado/preparar_banco.sql e execute estas consultas.

-- 1. Total de candidaturas. Esperado: 5.
SELECT COUNT(*) AS total_candidaturas
FROM CANDIDATURA;

-- 2. Uma linha por status. Esperado: Enviada 2, Entrevista 2, Recusada 1.
-- A soma das contagens por status deve ser igual ao total acima.
SELECT C.STATUS, COUNT(*) AS total_candidaturas
FROM CANDIDATURA AS C
GROUP BY C.STATUS
ORDER BY C.STATUS;

-- 3. Uma linha por empresa, inclusive quando o total é zero.
-- Agrupar pelo ID mantém empresas distintas separadas mesmo com o mesmo nome.
-- Esperado: ACME 3, Aurora 0, Beta 2.
SELECT E.NOME AS empresa, COUNT(C.ID) AS total_candidaturas
FROM EMPRESA AS E
LEFT JOIN VAGAS AS V ON V.EMPRESA_ID = E.ID
LEFT JOIN CANDIDATURA AS C ON C.VAGA_ID = V.ID
GROUP BY E.ID, E.NOME
ORDER BY E.NOME, E.ID;

-- 4. Compare as duas contagens na mesma saída.
-- COUNT(*) conta todas as linhas da junção; COUNT(C.ID) ignora IDs nulos.
-- A vaga 11 da ACME não tem candidatura e Aurora não tem vagas.
-- As duas linhas são preservadas: 7 linhas na junção, 5 candidaturas.
SELECT
    E.NOME AS empresa,
    COUNT(C.ID) AS total_candidaturas,
    COUNT(*) AS total_linhas_juncao
FROM EMPRESA AS E
LEFT JOIN VAGAS AS V ON V.EMPRESA_ID = E.ID
LEFT JOIN CANDIDATURA AS C ON C.VAGA_ID = V.ID
GROUP BY E.ID, E.NOME
ORDER BY E.NOME, E.ID;
