-- Subconsultas com IN: quais empresas têm candidaturas em um dado status?
-- Use o banco fictício preparado por simulado/preparar_banco.sql.
-- Este arquivo apenas consulta os dados.

-- 1. Confira os IDs devolvidos pela consulta interna.
--    Resultado: 2, para o status Recusada.
SELECT V.EMPRESA_ID
FROM VAGAS AS V
INNER JOIN CANDIDATURA AS C ON C.VAGA_ID = V.ID
WHERE C.STATUS = 'Recusada'
ORDER BY V.EMPRESA_ID;

-- 2. Use os IDs da subconsulta para buscar os nomes.
--    Resultado: Beta.
SELECT E.NOME AS EMPRESA
FROM EMPRESA AS E
WHERE E.ID IN (
    SELECT V.EMPRESA_ID
    FROM VAGAS AS V
    INNER JOIN CANDIDATURA AS C ON C.VAGA_ID = V.ID
    WHERE C.STATUS = 'Recusada'
)
ORDER BY E.NOME;

-- 3. Confira uma variação em que o mesmo ID aparece duas vezes.
--    Resultado: 1, 1, para o status Enviada.
SELECT V.EMPRESA_ID
FROM VAGAS AS V
INNER JOIN CANDIDATURA AS C ON C.VAGA_ID = V.ID
WHERE C.STATUS = 'Enviada'
ORDER BY V.EMPRESA_ID;

-- 4. O IN verifica se cada ID está na lista; não multiplica linhas.
--    Resultado: ACME, uma única vez.
SELECT E.NOME AS EMPRESA
FROM EMPRESA AS E
WHERE E.ID IN (
    SELECT V.EMPRESA_ID
    FROM VAGAS AS V
    INNER JOIN CANDIDATURA AS C ON C.VAGA_ID = V.ID
    WHERE C.STATUS = 'Enviada'
)
ORDER BY E.NOME;
