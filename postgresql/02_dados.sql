-- Dados exclusivamente fictícios.
INSERT INTO EMPRESA (ID, NOME) VALUES
    (1, 'ACME'),
    (2, 'Beta'),
    (3, 'Aurora');

INSERT INTO VAGAS (ID, CARGO, EMPRESA_ID) VALUES
    (10, 'Estágio Python', 1),
    (11, 'Estágio Dados', 1),
    (12, 'Estágio Python', 2),
    (13, 'Estágio Python', 1);

INSERT INTO CANDIDATURA (ID, STATUS, VAGA_ID, DATA_CANDIDATURA) VALUES
    (100, 'Enviada', 10, DATE '2026-11-29'),
    (101, 'Entrevista', 12, DATE '2026-12-01'),
    (102, 'Enviada', 13, DATE '2026-12-10'),
    (103, 'Entrevista', 10, DATE '2026-12-31'),
    (104, 'Recusada', 12, DATE '2027-01-01');
