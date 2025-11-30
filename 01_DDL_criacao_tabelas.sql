-- ============================================
-- SCRIPT 1: DDL - CRIAÇÃO DAS TABELAS
-- Sistema de Gestão de Pleitos Regulatórios
-- Banco Cerrado
-- ============================================

-- Tabela EMPRESA
CREATE TABLE EMPRESA (
                         id_empresa SERIAL PRIMARY KEY,
                         nome_empresa VARCHAR(200) NOT NULL,
                         tipo_empresa VARCHAR(100) NOT NULL
);

-- Tabela ORGAO_ESTATUTARIO
CREATE TABLE ORGAO_ESTATUTARIO (
                                   id_orgao SERIAL PRIMARY KEY,
                                   id_empresa INT NOT NULL,
                                   nome_orgao VARCHAR(200) NOT NULL,
                                   duracao_mandato_anos INT,
                                   maximo_reconducoes INT,
                                   quantidade_maxima_membros INT,
                                   observacoes TEXT,
                                   FOREIGN KEY (id_empresa) REFERENCES EMPRESA(id_empresa) ON DELETE CASCADE
);

-- Tabela CARGO_ESTATUTARIO
CREATE TABLE CARGO_ESTATUTARIO (
                                   id_cargo SERIAL PRIMARY KEY,
                                   id_orgao INT NOT NULL,
                                   nome_cargo VARCHAR(200) NOT NULL,
                                   tipo_cargo VARCHAR(50) NOT NULL,
                                   origem_representacao VARCHAR(100),
                                   situacao_cargo VARCHAR(50) NOT NULL,
                                   FOREIGN KEY (id_orgao) REFERENCES ORGAO_ESTATUTARIO(id_orgao) ON DELETE CASCADE
);

-- Tabela PESSOA
CREATE TABLE PESSOA (
                        id_pessoa SERIAL PRIMARY KEY,
                        nome VARCHAR(200) NOT NULL,
                        cpf CHAR(11) UNIQUE NOT NULL,
                        sexo CHAR(1),
                        cor_raca VARCHAR(50),
                        pcd CHAR(1) DEFAULT 'N',
                        telefone VARCHAR(20),
                        email VARCHAR(100)
);

-- Tabela MANDATO
CREATE TABLE MANDATO (
                         id_mandato SERIAL PRIMARY KEY,
                         id_pessoa INT NOT NULL,
                         id_cargo INT NOT NULL,
                         data_eleicao_nomeacao DATE NOT NULL,
                         data_posse DATE,
                         data_fim_mandato_prevista DATE,
                         data_fim_mandato_efetiva DATE,
                         quantidade_mandatos INT DEFAULT 1,
                         origem_indicacao VARCHAR(100),
                         FOREIGN KEY (id_pessoa) REFERENCES PESSOA(id_pessoa) ON DELETE CASCADE,
                         FOREIGN KEY (id_cargo) REFERENCES CARGO_ESTATUTARIO(id_cargo) ON DELETE CASCADE
);

-- Tabela PLEITO
CREATE TABLE PLEITO (
                        id_pleito SERIAL PRIMARY KEY,
                        id_empresa INT NOT NULL,
                        id_orgao INT NOT NULL,
                        codigo_pleito VARCHAR(50) UNIQUE NOT NULL,
                        tipo_pleito VARCHAR(100) NOT NULL,
                        data_protocolo_orgao_regulador DATE NOT NULL,
                        situacao_pleito VARCHAR(50) NOT NULL,
                        FOREIGN KEY (id_empresa) REFERENCES EMPRESA(id_empresa) ON DELETE CASCADE,
                        FOREIGN KEY (id_orgao) REFERENCES ORGAO_ESTATUTARIO(id_orgao) ON DELETE CASCADE
);

-- Tabela EVENTO_PLEITO
CREATE TABLE EVENTO_PLEITO (
                               id_evento SERIAL PRIMARY KEY,
                               id_pleito INT NOT NULL,
                               tipo_evento VARCHAR(100) NOT NULL,
                               data_evento DATE NOT NULL,
                               descricao_evento TEXT,
                               FOREIGN KEY (id_pleito) REFERENCES PLEITO(id_pleito) ON DELETE CASCADE
);

-- Tabela INDICACAO_PLEITO_PESSOA (Associativa N:N)
CREATE TABLE INDICACAO_PLEITO_PESSOA (
                                         id_pleito INT NOT NULL,
                                         id_pessoa INT NOT NULL,
                                         id_cargo INT NOT NULL,
                                         papel_no_pleito VARCHAR(100) NOT NULL,
                                         PRIMARY KEY (id_pleito, id_pessoa, id_cargo),
                                         FOREIGN KEY (id_pleito) REFERENCES PLEITO(id_pleito) ON DELETE CASCADE,
                                         FOREIGN KEY (id_pessoa) REFERENCES PESSOA(id_pessoa) ON DELETE CASCADE,
                                         FOREIGN KEY (id_cargo) REFERENCES CARGO_ESTATUTARIO(id_cargo) ON DELETE CASCADE
);