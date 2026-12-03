-- 02/12/2026 · Filtrar e ordenar vagas e candidaturas.
-- Execute após os scripts 01 a 04, no mesmo banco de laboratório.

-- Cargo em ordem crescente; para cargos iguais, maior ID primeiro.
-- IDs esperados, em ordem: 11, 13, 12, 10.
SELECT ID, CARGO, EMPRESA_ID FROM VAGAS
ORDER BY CARGO ASC, ID DESC;

-- O filtro é o mesmo nas duas consultas; só muda a ordem.
-- IDs esperados, em ordem: 102, 100.
SELECT ID, STATUS, VAGA_ID FROM CANDIDATURA
WHERE STATUS = 'Enviada'
ORDER BY ID DESC;

-- IDs esperados, em ordem: 100, 102.
SELECT ID, STATUS, VAGA_ID FROM CANDIDATURA
WHERE STATUS = 'Enviada'
ORDER BY ID ASC;

-- Prática extra: vagas da ACME, com cargo decrescente
-- e ID crescente em caso de empate. IDs esperados: 10, 13, 11.
SELECT ID, CARGO FROM VAGAS
WHERE EMPRESA_ID = 1
ORDER BY CARGO DESC, ID ASC;

-- Exigir a empresa 1 em ambas as alternativas: IDs 11 e 13.
SELECT ID, CARGO, EMPRESA_ID FROM VAGAS
WHERE EMPRESA_ID = 1 AND (ID > 11 OR CARGO = 'Estágio Dados')
ORDER BY ID;

-- AND tem precedência sobre OR. Aqui, ID > 11 também inclui
-- uma vaga da Beta (12). IDs esperados: 11, 12 e 13.
SELECT ID, CARGO, EMPRESA_ID FROM VAGAS
WHERE EMPRESA_ID = 1 AND CARGO = 'Estágio Dados' OR ID > 11
ORDER BY ID;
