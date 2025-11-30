# Projeto SQL – Banco Cerrado (Pleitos e Membros Estatutários)

## 1. Contexto do Projeto (Mini‑mundo)

Este repositório contém os scripts SQL do projeto **Sistema de Gestão e Controle de Pleitos Regulatórios e Quadro de Membros Estatutários do Banco Cerrado**.


O banco de dados foi modelado em atividades anteriores (modelo lógico) e, nesta etapa, o foco é:

- **povoar** o banco com dados coerentes com o mini‑mundo;
- **consultar** essas informações com `SELECT` (incluindo `WHERE`, `ORDER BY`, `JOIN` etc.);
- **atualizar e excluir** dados com `UPDATE` e `DELETE`, respeitando chaves e relacionamentos.

Principais entidades de negócio:

- **EMPRESA** – empresas do conglomerado Cerrado (Banco, Financeira, DTVM etc.);
- **ORGAO_ESTATUTARIO** – Diretoria, Conselhos, Comitês e outros órgãos;
- **PESSOA** – pessoas físicas que podem ocupar cargos estatutários;
- **CARGO_ESTATUTARIO** – cargos em cada órgão (Presidente, Diretor, Membros, Suplentes etc.);
- **MANDATO** – vínculo pessoa × cargo, com datas e quantidade de mandatos;
- **PLEITO** – processos regulatórios (ex.: eleição/nomeação de membros estatutários);
- **EVENTO_PLEITO** – eventos de cada pleito (protocolo, homologação, arquivamento…);
- **INDICACAO_PLEITO_PESSOA** – quem foi indicado em qual pleito e para qual cargo.

---

## 2. Ambiente Utilizado

- **SGBD:** PostgreSQL
- **Ferramenta cliente:** pgAdmin / DataGrip (ou qualquer cliente SQL compatível)

Pré‑requisitos:

1. Ter um banco PostgreSQL em execução;
2. Criar um database (por exemplo, `banco_cerrado`);
3. Conectar‑se a esse database e executar os scripts na ordem indicada abaixo.

---

## 3. Arquivos do Repositório

### 3.1. `01_DDL_criacao_tabelas.sql`  *(DDL – estrutura do banco)*

> Incluído para facilitar a reprodução do ambiente, embora o foco da atividade 4 seja DML.

Conteúdo:

- Criação das tabelas:
    - `EMPRESA`, `ORGAO_ESTATUTARIO`, `PESSOA`, `CARGO_ESTATUTARIO`,
      `MANDATO`, `PLEITO`, `EVENTO_PLEITO`, `INDICACAO_PLEITO_PESSOA`;
- Definição de **chaves primárias** e **chaves estrangeiras**, garantindo integridade referencial.

**Execução:**  
Rodar primeiro em um banco vazio.

---

### 3.2. `02_DML_insert_dados.sql`  *(INSERT – povoamento das tabelas)*

Atende ao item do enunciado:

> “Script SQL com comandos de INSERT para povoar as tabelas principais”.

Principais blocos de `INSERT`:

- **EMPRESA** – cadastro das empresas do conglomerado Cerrado;
- **ORGAO_ESTATUTARIO** – diretoria, conselhos e comitês, com duração de mandato, limite de reconduções e número de vagas;
- **PESSOA** – pessoas (nomes fictícios, CPF simbólico, sexo, PCD);
- **CARGO_ESTATUTARIO** – cargos (Presidente, Diretores, Membros, Suplentes), situação (Ativo/Vago) e origem de representação (Controlador, Minoritário, Empregados etc.);
- **MANDATO** – vínculo pessoa × cargo, com datas de eleição, posse, fim de mandato, quantidade de mandatos e origem da indicação;
- **PLEITO**, **EVENTO_PLEITO**, **INDICACAO_PLEITO_PESSOA** – representação dos processos regulatórios, seus eventos e as indicações de pessoas.

**Execução:**  
Rodar após o DDL, com as tabelas já criadas.

---

### 3.3. `03_DML_consultas_select.sql`  *(SELECT – consultas ao banco)*

Atende ao item:

> “Script SQL com duas a cinco consultas usando SELECT (com WHERE, ORDER BY, LIMIT, JOIN etc.)”.

O script contém várias consultas. Entre as principais (todas usando `WHERE`/`ORDER BY`/`JOIN`):

1. **Listagem de empresas e órgãos estatutários**  
   `SELECT` com `JOIN` entre `EMPRESA` e `ORGAO_ESTATUTARIO`, ordenado por empresa e órgão.

2. **Mandatos ativos com detalhes**  
   `SELECT` com `JOIN` entre `MANDATO`, `PESSOA`, `CARGO_ESTATUTARIO`, `ORGAO_ESTATUTARIO` e `EMPRESA`, trazendo dados completos de quem ocupa cada cargo e onde.

3. **Mandatos que vencem em determinado período**  
   Filtro por datas (`WHERE ... BETWEEN`) para localizar mandatos que se encerram, por exemplo, em 2026.

4. **Pessoas com múltiplos mandatos (acúmulo de cargos)**  
   Uso de `GROUP BY` e `HAVING COUNT(*) > 1` para identificar pessoas com mais de um mandato.

5. **Pleitos em andamento**  
   `SELECT` com `WHERE situacao_pleito = 'Em Andamento'`, trazendo empresa, órgão, código do pleito e data de protocolo.

Além disso, há consultas analíticas adicionais, como:

- distribuição de gênero por órgão;
- ocupação de vagas (vagas totais, ocupadas, disponíveis e percentual de ocupação);
- tempo de tramitação de pleitos (diferença de dias entre protocolo e homologação);
- resumo executivo com totais de empresas, órgãos, pessoas, cargos, mandatos e pleitos.

---

### 3.4. `04_DML_update_delete.sql`  *(UPDATE e DELETE)*

Atende ao item:

> “Script com ao menos três comandos de UPDATE e três de DELETE com condições.”

Exemplos contemplados:

- **UPDATE** (pelo menos 3):
    - alterar a situação de um pleito de “Em Andamento” para “Deferido” com `WHERE` por código/ID;
    - marcar cargo como “Vago” ao finalizar um mandato;
    - ajustar dados de uma pessoa (ex.: CPF, PCD).

- **DELETE** (pelo menos 3):
    - remover eventos de um pleito de teste (`DELETE FROM EVENTO_PLEITO WHERE id_pleito = ...`);
    - excluir indicações associadas a um pleito específico;
    - remover um pleito de exemplo, somente após remover suas dependências.

Todos os comandos respeitam as **restrições de integridade** impostas pelas FKs.

---

## 4. Ordem Recomendada de Execução

1. `01_DDL_criacao_tabelas.sql`
2. `02_DML_insert_dados.sql`
3. `03_DML_consultas_select.sql`
4. `04_DML_update_delete.sql`

---

## 5. Relação com o Enunciado da Atividade 4

- **Aplicar (Bloom):**  
  Execução de comandos DML (`INSERT`, `SELECT`, `UPDATE`, `DELETE`) sobre dados reais de um mini‑mundo.

- **Criar (Bloom):**  
  Desenvolvimento de scripts completos e organizados em arquivos separados para estrutura, inserções, consultas e manutenção.

- **Aplicação (Fink):**  
  Uso de ferramentas reais (pgAdmin / Workbench / DataGrip) para criação do banco e testes dos scripts.

- **Integração (Fink):**  
  Combinação do modelo lógico, normalização e integridade referencial com a DML.

- **Aprendendo a aprender (Fink):**  
  Tratamento de erros (tipos de dados, funções de data, FKs), leitura das mensagens do PostgreSQL e ajuste dos scripts.