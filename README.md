# Estudos de SQL

Laboratórios de SQL baseados no modelo do Career Tracker, com dados fictícios e scripts independentes da aplicação Python, que ainda usa JSON.

- **MySQL 8.0:** exercícios na pasta `sql/`, apresentados nesta página.
- **PostgreSQL:** [laboratório separado](postgresql/README.md) de modelagem, consultas, `COMMIT`, `ROLLBACK` e integridade referencial. Requer um banco PostgreSQL vazio; não execute os scripts MySQL neste banco.

## Comece por aqui

- [JOINs](sql/08_inner_join_e_left_join.sql): compare `INNER JOIN` e `LEFT JOIN` para encontrar empresas sem vagas e vagas sem candidaturas.
- [Agregações](sql/13_contagens.sql): compare `COUNT(*)` e `COUNT(C.ID)` para mostrar por que a Aurora tem zero candidaturas, mesmo aparecendo na junção.
- [Integridade](sql/16_integridade.sql): veja o MySQL rejeitar uma candidatura sem data ou ligada a uma vaga inexistente.

Nas práticas, criei e alterei tabelas, cadastrei registros e conferi a integridade das relações com chaves primárias e estrangeiras. Nas consultas, selecionei colunas, apliquei filtros com `WHERE`, `AND`, `OR`, parênteses e `IN`, e usei `ORDER BY` com `ASC` e `DESC` para ordenar vagas por cargo (com desempate pelo ID) e candidaturas filtradas pelo status.

## 23/11/2026 · Ambiente e modelo inicial

No primeiro dia, confirmei a conexão ao MySQL e modelei três tabelas no brModelo:

| Tabela | O que uma linha representa | Como se relaciona |
| --- | --- | --- |
| `EMPRESA` | Uma empresa | Pode oferecer várias vagas, ou nenhuma |
| `VAGAS` | Uma vaga | Pertence a uma empresa, pelo campo `EMPRESA_ID` |
| `CANDIDATURA` | Uma candidatura | Pertence a uma vaga, pelo campo `VAGA_ID` |

A chave primária identifica uma linha dentro da própria tabela. A chave estrangeira indica a qual registro de outra tabela aquela linha está ligada.

### Relações do banco

```mermaid
erDiagram
    EMPRESA ||..o{ VAGAS : oferece
    VAGAS ||..o{ CANDIDATURA : recebe
```

Uma empresa pode ter zero ou várias vagas, e uma vaga pode receber zero ou várias candidaturas. Cada vaga pertence a uma empresa (`VAGAS.EMPRESA_ID`) e cada candidatura pertence a uma vaga (`CANDIDATURA.VAGA_ID`).

## Como reproduzir (MySQL)

Abra o cliente MySQL com um usuário que possa criar um banco de laboratório. Para reproduzir do zero, crie um banco novo. No cliente, execute:

```sql
SELECT VERSION();
CREATE DATABASE career_tracker_sql_lab CHARACTER SET utf8mb4;
USE career_tracker_sql_lab;
SELECT DATABASE();
```

A última consulta deve mostrar `career_tracker_sql_lab`. Se esse nome já existir, escolha outro para usar um banco vazio. Na mesma sessão, execute **01 a 04, nesta ordem**, para criar a base. As tentativas que devem falhar estão comentadas: execute-as separadamente, quando quiser conferir as restrições.

**Use essa base para as práticas 05 a 08.** O [simulado do Passo 6](#preparar-o-simulado-do-passo-6) usa outro banco e tem dados extras. Se executar o CRUD (07) no banco do simulado, por exemplo, a contagem será 6 → 5, em vez de 4 → 3.

| Data do estudo | Prática |
| --- | --- |
| 24/11/2026 | [Criar as tabelas e cadastrar empresas](sql/01_criar_tabelas.sql) |
| 25/11/2026 | [Ligar vagas às empresas](sql/02_ligar_vagas_a_empresas.sql) |
| 27/11/2026 | [Ligar candidaturas às vagas e testar as chaves](sql/03_ligar_candidaturas_a_vagas.sql) |
| 30/11/2026 | [Filtrar vagas e seguir uma candidatura até a empresa](sql/04_consultas_com_where.sql) |
| 02/12/2026 | [Filtrar resultados, ordenar e desempatar](sql/05_ordenar_e_desempatar.sql) |
| 03/12/2026 | [Combinar filtros com AND, OR e parênteses](sql/06_combinar_filtros.sql) |
| 06/12/2026 | [Cadastrar, consultar, atualizar e excluir uma candidatura fictícia](sql/07_crud_candidaturas.sql) |
| 08/12/2026 | [Comparar INNER JOIN e LEFT JOIN e testar filtros no ON e no WHERE](sql/08_inner_join_e_left_join.sql) |

### CRUD sem alterar as candidaturas originais

No [exemplo de CRUD](sql/07_crud_candidaturas.sql), criei a candidatura fictícia `901` para a vaga `10`, mudei o status de `Enviada` para `Entrevista` e excluí apenas esse registro. Antes do `UPDATE` e do `DELETE`, usei um `SELECT` com o mesmo `WHERE` para conferir qual linha seria afetada. A contagem passa de 4 para 3 e a consulta final mostra as candidaturas originais (`100`, `101` e `102`).

O script usa a base de laboratório criada pelos arquivos 01 a 04 e termina com `ROLLBACK`, sem gravar as mudanças da demonstração. O Career Tracker em Python continua usando JSON; este exemplo roda apenas no laboratório MySQL.

Exemplo verificado duas vezes em um banco descartável com MySQL 8.0.46.

### Empresas e vagas sem correspondência

No [exemplo de junções](sql/08_inner_join_e_left_join.sql), comparei `INNER JOIN` e `LEFT JOIN` com empresas, vagas e candidaturas fictícias. `INNER JOIN` mostra apenas os pares encontrados; `LEFT JOIN` preserva as linhas da primeira tabela da consulta.

| Comparação | Resultado |
| --- | --- |
| Empresas e vagas | `INNER JOIN`: 4 linhas. `LEFT JOIN`: 5, incluindo a empresa sem vagas, com `vaga_id = NULL`. |
| Vagas e candidaturas | `INNER JOIN`: 3 linhas. `LEFT JOIN`: 4, incluindo a vaga 11, com `candidatura_id = NULL`. |
| Candidaturas em entrevista | No `WHERE`, sobra só a vaga 12. No `ON` do `LEFT JOIN`, as quatro vagas aparecem, mesmo quando nenhuma candidatura atende ao filtro. |

**Use a base do laboratório criada pelos scripts 01 a 04, não a base do simulado.** No simulado, a empresa de ID `3` já existe, então o `INSERT` do script 08 falha por chave primária duplicada. O exemplo cria uma empresa fictícia sem vagas apenas durante a transação e termina com `ROLLBACK`. As seis consultas e a preservação dos dados foram verificadas em MySQL 8.0.46.

### Preparar o simulado do Passo 6

**1. Crie um banco vazio para o simulado.** No MySQL, execute:

```sql
CREATE DATABASE career_tracker_p6_prova CHARACTER SET utf8mb4;
USE career_tracker_p6_prova;
SELECT DATABASE();
```

Se o nome já estiver em uso, escolha outro para o banco novo e use o mesmo nome no `USE`.

**2. Prepare as tabelas e os dados. Escolha um caminho:**

- **Copiar e colar:** abra [preparar_banco.sql](simulado/preparar_banco.sql), copie o conteúdo completo e cole na sessão do MySQL. Ele reúne a estrutura e os dados de **01 a 04 + 09** em um único arquivo. Essa opção funciona mesmo se você abriu o MySQL fora da pasta do repositório.
- **Executar os arquivos separados:** abra o MySQL a partir da pasta raiz do repositório, selecione o banco criado acima e rode:

```sql
SOURCE sql/01_criar_tabelas.sql
SOURCE sql/02_ligar_vagas_a_empresas.sql
SOURCE sql/03_ligar_candidaturas_a_vagas.sql
SOURCE sql/04_consultas_com_where.sql
SOURCE sql/09_dados_joins.sql
```

O [script 09](sql/09_dados_joins.sql) acrescenta Aurora e as candidaturas 103 e 104. Os arquivos **05 a 08** são práticas separadas e podem ser pulados na preparação do simulado.

**3. Confira a base antes de começar.** Devem existir **3 empresas** (IDs 1 a 3), **4 vagas** (10 a 13) e **5 candidaturas** (100 a 104). As consultas de conferência estão no fim do arquivo único.

## 11/12/2026 · Contagens por status e por empresa

Na [amostra de agregações](sql/13_contagens.sql), usei `GROUP BY` para resumir as candidaturas por status e por empresa. A soma por status (2 Enviadas, 2 em Entrevista e 1 Recusada) confere com a contagem direta de 5 candidaturas.

| Empresa | Candidaturas (`COUNT(C.ID)`) | Linhas da junção (`COUNT(*)`) |
| --- | ---: | ---: |
| ACME | 3 | 4 |
| Aurora | 0 | 1 |
| Beta | 2 | 2 |

O `LEFT JOIN` preserva a vaga 11 da ACME, que não tem candidatura, e a Aurora, que não tem vaga. As duas linhas têm `C.ID` nulo. Por isso, aparecem na contagem de linhas da junção, mas não na contagem de candidaturas.

**Para reproduzir:** selecione um banco com os [dados do simulado](#preparar-o-simulado-do-passo-6) e execute [`13_contagens.sql`](sql/13_contagens.sql). A amostra contém apenas consultas.

## 14/12/2026 · Subconsultas com IN

No [exemplo de subconsultas](sql/15_subconsultas.sql), primeiro confiro quais IDs de empresas têm candidaturas em um status. Depois uso `IN` para buscar os nomes dessas empresas.

| Status | IDs retornados pela consulta interna | Empresas retornadas |
| --- | --- | --- |
| Recusada | 2 | Beta |
| Enviada | 1, 1 | ACME (uma vez) |

Na segunda consulta, as duas candidaturas enviadas pertencem à ACME. O `IN` verifica se o ID da empresa aparece na lista; repetir o ID dentro da lista não repete a empresa no resultado.

**Para reproduzir:** selecione um banco com os [dados fictícios do simulado](#preparar-o-simulado-do-passo-6) e rode [`15_subconsultas.sql`](sql/15_subconsultas.sql). O script não altera os dados.

## 17/12/2026 · Integridade e normalização

Na prática de integridade, conferi duas regras que o próprio banco precisa garantir: uma candidatura deve ter data e pertencer a uma vaga existente. O [exemplo de integridade](sql/16_integridade.sql), adaptado com dados fictícios, demonstra a alteração de uma coluna com `ALTER TABLE`, a chave estrangeira e as tentativas inválidas.

| Tentativa | Resultado esperado no MySQL |
| --- | --- |
| Candidatura válida, com vaga existente e data | Aceita |
| Vaga existente, mas data `NULL` | Erro 1048: coluna não pode ser nula |
| Data válida, mas vaga inexistente | Erro 1452: referência inválida pela chave estrangeira |

A normalização também ajuda a manter os dados consistentes: o cargo fica em `VAGAS`, e a candidatura guarda apenas a referência `VAGA_ID`. Se o cargo mudar, não é preciso atualizá-lo em cada candidatura.

**Para reproduzir:** crie um banco exclusivo e vazio (se o nome já existir, escolha outro):

```sql
CREATE DATABASE career_tracker_integridade_lab CHARACTER SET utf8mb4;
USE career_tracker_integridade_lab;
SELECT DATABASE();
```

Confira o banco selecionado antes de executar o [script 16](sql/16_integridade.sql). Copie e cole o arquivo na sessão MySQL. Com o modo estrito e a verificação de chaves estrangeiras ativos (padrão do MySQL 8.0), as tentativas inválidas devem falhar. Elas estão comentadas: execute cada `INSERT` separadamente, removendo o comentário inicial, e confira o erro. Repita as consultas finais: devem permanecer apenas as candidaturas 100 e 101, total de 2.

Este laboratório cria suas próprias tabelas e usa `ALTER TABLE`, que provoca [confirmação implícita no MySQL](https://dev.mysql.com/doc/refman/8.0/en/implicit-commit.html). Por isso, não rode no banco do simulado nem na base dos outros exercícios; não conte com `ROLLBACK` para desfazer a criação ou alteração das tabelas.

Exemplo conferido com MySQL 8.0.46 em três bancos descartáveis: a base válida apresentou os dois registros esperados, e as tentativas inválidas produziram os erros 1048 e 1452 em execuções separadas pelo assistente.

Os arquivos foram organizados com auxílio de IA a partir das práticas e anotações de estudo. As datas indicam os dias de estudo.
