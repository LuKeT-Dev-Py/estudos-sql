# Laboratório de PostgreSQL

Estudo do modelo relacional de empresas, vagas e candidaturas, com dados fictícios. Este laboratório é separado da aplicação Career Tracker em Python, que ainda utiliza JSON, e dos exercícios MySQL presentes na pasta `sql/`.

O objetivo é demonstrar recriação da base, consultas e transações com preservação da integridade referencial.

## Arquivos

| Arquivo | Objetivo |
| --- | --- |
| [01_schema.sql](01_schema.sql) | Criar tabelas, chaves primárias e estrangeiras e campos obrigatórios. |
| [02_dados.sql](02_dados.sql) | Inserir 3 empresas, 4 vagas e 5 candidaturas fictícias. |
| [03_consultas.sql](03_consultas.sql) | Reproduzir JOINs, agregações e subconsulta com IN. |
| [04_transacoes.sql](04_transacoes.sql) | Comparar alterações canceladas com ROLLBACK e confirmadas com COMMIT. |
| [05_integridade.sql](05_integridade.sql) | Demonstrar que uma falha por chave estrangeira exige encerrar a transação; o ROLLBACK desfaz a primeira inserção ainda não confirmada. |

## Reproduzir

Use PostgreSQL e o cliente `psql`. Em um ambiente Linux com PostgreSQL já configurado, crie um banco novo usando uma conta administradora; o usuário Linux deve ter um papel PostgreSQL correspondente.

```bash
# Execute na raiz do repositório; use um nome de banco novo.
sudo -u postgres createdb -O "$USER" career_tracker_pg_demo
psql -v ON_ERROR_STOP=1 -d career_tracker_pg_demo -f postgresql/01_schema.sql
psql -v ON_ERROR_STOP=1 -d career_tracker_pg_demo -f postgresql/02_dados.sql
psql -v ON_ERROR_STOP=1 -d career_tracker_pg_demo -f postgresql/03_consultas.sql
psql -v ON_ERROR_STOP=1 -d career_tracker_pg_demo -f postgresql/04_transacoes.sql
```

Se já existir um banco com esse nome, escolha outro nome vazio e substitua-o em **todos** os comandos. Não reutilize bases com dados pessoais. O `ON_ERROR_STOP=1` interrompe a execução no primeiro erro inesperado, mas não desfaz comandos já confirmados.

### Resultados esperados

Antes de rodar 04, a tabela de candidaturas contém 5 registros: 2 Enviada, 2 Entrevista, 1 Recusada. Por empresa, as contagens são ACME 3, Aurora 0 e Beta 2. A subconsulta para recusadas retorna Beta.

No script 04, a candidatura 100 passa de Enviada para Entrevista durante a transação e retorna a Enviada após ROLLBACK. Na transação seguinte, COMMIT confirma Entrevista. Reconecte para conferir:

```bash
psql -d career_tracker_pg_demo -c 'SELECT id, status FROM candidatura WHERE id = 100;'
```

Resultado: `100 | Entrevista`.

### Falha intencional de integridade

Abra uma sessão separada:

```bash
psql -d career_tracker_pg_demo
```

Na mesma sessão, copie e cole **um comando de cada vez** do [05_integridade.sql](05_integridade.sql). Não utilize `ON_ERROR_STOP=1` nessa etapa.

1. O primeiro INSERT aceita a candidatura 105, ligada à vaga 11. A consulta dentro da transação retorna 105.
2. O segundo INSERT tenta cadastrar 106 com a vaga 99, inexistente. PostgreSQL rejeita a inserção por violação de chave estrangeira (SQLSTATE 23503).
3. A transação fica em estado de erro. Execute ROLLBACK antes de consultar a tabela de novo.
4. A consulta final para 105 e 106 retorna zero linhas; continuam existindo 5 candidaturas. A inserção inicialmente válida também foi desfeita.

O exemplo diferencia **uma instrução bem-sucedida ainda pendente** de uma alteração confirmada por COMMIT.

## Registro do estudo

Em 22/12/2026, o autor executou o laboratório e relatou a recriação dos scripts em um banco vazio (3/4/5 registros), a rejeição da candidatura ligada à vaga 99 e a ausência das candidaturas 105 e 106 depois de ROLLBACK. A alteração confirmada por COMMIT permaneceu após reconectar.

O material público foi organizado com auxílio de IA a partir dos comandos e resultados fictícios do autor, com pequenas adaptações de reprodução e documentação.
