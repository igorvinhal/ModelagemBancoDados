-- ============================================
-- SCRIPT DDL - CRIACAO DAS TABELAS
-- Sistema de Gestao e Controle de Pleitos Regulatorios
-- e de Quadro de Membros Estatutarios do Banco Cerrado
-- ============================================

-- Tabela EMPRESA
CREATE TABLE EMPRESA (
                         id_empresa SERIAL PRIMARY KEY,
                         nome_empresa VARCHAR(100) NOT NULL,
                         tipo_empresa VARCHAR(50)
);

-- Tabela ORGAO_ESTATUTARIO
CREATE TABLE ORGAO_ESTATUTARIO (
                                   id_orgao SERIAL PRIMARY KEY,
                                   id_empresa INT NOT NULL,
                                   nome_orgao VARCHAR(100) NOT NULL,
                                   duracao_mandato_anos INT,
                                   maximo_reconducoes INT,
                                   quantidade_maxima_membros INT,
                                   observacoes TEXT,
                                   FOREIGN KEY (id_empresa) REFERENCES EMPRESA(id_empresa)
);

-- Tabela CARGO_ESTATUTARIO
CREATE TABLE CARGO_ESTATUTARIO (
                                   id_cargo SERIAL PRIMARY KEY,
                                   id_orgao INT NOT NULL,
                                   nome_cargo VARCHAR(100) NOT NULL,
                                   tipo_cargo VARCHAR(50),
                                   origem_representacao VARCHAR(100),
                                   situacao_cargo VARCHAR(50),
                                   FOREIGN KEY (id_orgao) REFERENCES ORGAO_ESTATUTARIO(id_orgao)
);

-- Tabela PESSOA
CREATE TABLE PESSOA (
                        id_pessoa SERIAL PRIMARY KEY,
                        nome VARCHAR(150) NOT NULL,
                        cpf VARCHAR(14) UNIQUE NOT NULL,
                        sexo CHAR(1),
                        cor_raca VARCHAR(50),
                        pcd CHAR(1),
                        telefone VARCHAR(20),
                        email VARCHAR(100)
);

-- Tabela MANDATO
CREATE TABLE MANDATO (
                         id_mandato SERIAL PRIMARY KEY,
                         id_pessoa INT NOT NULL,
                         id_cargo INT NOT NULL,
                         data_eleicao_nomeacao DATE,
                         data_posse DATE,
                         data_fim_mandato_prevista DATE,
                         data_fim_mandato_efetiva DATE,
                         quantidade_mandatos INT,
                         origem_indicacao VARCHAR(100),
                         controle_geper VARCHAR(10),
                         FOREIGN KEY (id_pessoa) REFERENCES PESSOA(id_pessoa),
                         FOREIGN KEY (id_cargo) REFERENCES CARGO_ESTATUTARIO(id_cargo)
);


-- Tabela PLEITO
CREATE TABLE PLEITO (
                        id_pleito SERIAL PRIMARY KEY,
                        id_empresa INT NOT NULL,
                        id_orgao INT,
                        codigo_pleito VARCHAR(20) UNIQUE,
                        tipo_pleito VARCHAR(100),
                        data_protocolo_orgao_regulador DATE,
                        situacao_pleito VARCHAR(50),
                        FOREIGN KEY (id_empresa) REFERENCES EMPRESA(id_empresa),
                        FOREIGN KEY (id_orgao) REFERENCES ORGAO_ESTATUTARIO(id_orgao)
);

-- Tabela EVENTO_PLEITO
CREATE TABLE EVENTO_PLEITO (
                               id_evento SERIAL PRIMARY KEY,
                               id_pleito INT NOT NULL,
                               tipo_evento VARCHAR(100) NOT NULL,
                               data_evento DATE,
                               descricao_evento TEXT,
                               FOREIGN KEY (id_pleito) REFERENCES PLEITO(id_pleito)
);

-- Tabela INDICACAO_PLEITO_PESSOA (Associativa N:N)
CREATE TABLE INDICACAO_PLEITO_PESSOA (
                                         id_pleito INT NOT NULL,
                                         id_pessoa INT NOT NULL,
                                         id_cargo INT NOT NULL,
                                         papel_no_pleito VARCHAR(100),
                                         PRIMARY KEY (id_pleito, id_pessoa, id_cargo),
                                         FOREIGN KEY (id_pleito) REFERENCES PLEITO(id_pleito),
                                         FOREIGN KEY (id_pessoa) REFERENCES PESSOA(id_pessoa),
                                         FOREIGN KEY (id_cargo) REFERENCES CARGO_ESTATUTARIO(id_cargo)
);

-- Indices para melhorar performance
CREATE INDEX idx_orgao_empresa ON ORGAO_ESTATUTARIO(id_empresa);
CREATE INDEX idx_cargo_orgao ON CARGO_ESTATUTARIO(id_orgao);
CREATE INDEX idx_mandato_pessoa ON MANDATO(id_pessoa);
CREATE INDEX idx_mandato_cargo ON MANDATO(id_cargo);
CREATE INDEX idx_pleito_empresa ON PLEITO(id_empresa);
CREATE INDEX idx_evento_pleito ON EVENTO_PLEITO(id_pleito);
CREATE INDEX idx_pessoa_cpf ON PESSOA(cpf);
