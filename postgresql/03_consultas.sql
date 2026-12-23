-- Totais da base inicial: 3 empresas, 4 vagas e 5 candidaturas.
SELECT COUNT(*) AS empresas FROM EMPRESA;
SELECT COUNT(*) AS vagas FROM VAGAS;
SELECT COUNT(*) AS candidaturas FROM CANDIDATURA;

SELECT E.nome, V.cargo, C.status
FROM CANDIDATURA C
INNER JOIN VAGAS V ON C.vaga_id = V.id
INNER JOIN EMPRESA E ON V.empresa_id = E.id
ORDER BY E.id, C.id;

SELECT status, COUNT(*)
FROM CANDIDATURA
GROUP BY status
ORDER BY status;

-- Aurora aparece com zero candidaturas.
SELECT E.nome, COUNT(C.id)
FROM EMPRESA E
LEFT JOIN VAGAS V ON E.id = V.empresa_id
LEFT JOIN CANDIDATURA C ON V.id = C.vaga_id
GROUP BY E.nome
ORDER BY E.nome;

-- Resultado esperado: Beta (ID 2).
SELECT E.nome, E.id
FROM EMPRESA E
WHERE E.id IN (
    SELECT V.empresa_id
    FROM VAGAS V
    LEFT JOIN CANDIDATURA C ON V.id = C.vaga_id
    WHERE C.status = 'Recusada'
);
