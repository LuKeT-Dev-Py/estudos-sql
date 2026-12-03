-- 03/12/2026 · Comparar AND, OR e agrupamento com parênteses.
-- Execute no mesmo banco de laboratório, após os dados dos scripts 01 a 04.

-- 1A. Exigir as duas condições: nenhuma linha.
SELECT ID, STATUS, VAGA_ID FROM CANDIDATURA
WHERE STATUS = 'Enviada' AND VAGA_ID = 12
ORDER BY ID;

-- 1B. Aceitar pelo menos uma condição: IDs 100, 101 e 102.
SELECT ID, STATUS, VAGA_ID FROM CANDIDATURA
WHERE STATUS = 'Enviada' OR VAGA_ID = 12
ORDER BY ID;

-- 2A. A vaga 12 é obrigatória para ambos os status: ID 101.
SELECT ID, STATUS, VAGA_ID FROM CANDIDATURA
WHERE VAGA_ID = 12 AND (STATUS = 'Enviada' OR STATUS = 'Entrevista')
ORDER BY ID;

-- 2B. Só a alternativa Entrevista exige a vaga 12: IDs 100, 101 e 102.
SELECT ID, STATUS, VAGA_ID FROM CANDIDATURA
WHERE STATUS = 'Enviada' OR (STATUS = 'Entrevista' AND VAGA_ID = 12)
ORDER BY ID;

-- Variação de 2A com IN, operador praticado no exercício da livraria.
-- ID esperado: 101.
SELECT ID, STATUS, VAGA_ID FROM CANDIDATURA
WHERE VAGA_ID = 12 AND STATUS IN ('Enviada', 'Entrevista')
ORDER BY ID;
