-- ============================================
-- SCRIPT INSERT - POVOAMENTO DAS TABELAS
-- Sistema de Gestao e Controle de Pleitos Regulatorios
-- ============================================


-- Inserir EMPRESAS
INSERT INTO EMPRESA (nome_empresa, tipo_empresa) VALUES
                                                     ('Cerrado', 'Banco'),
                                                     ('Cerrado Financeira', 'Financeira'),
                                                     ('Cerrado DTVM', 'DTVM'),
                                                     ('Cerrado Cartoes', 'Administradora de Cartoes'),
                                                     ('Cerrado Servicos', 'Servicos'),
                                                     ('Cerrado Seguros', 'Seguradora'),
                                                     ('Instituto Cerrado', 'Instituto'),
                                                     ('Cerrado Previdencia', 'Previdencia'),
                                                     ('Cerrado Saude', 'Saude');

-- Inserir ORGAOS ESTATUTARIOS
INSERT INTO ORGAO_ESTATUTARIO (id_empresa, nome_orgao, duracao_mandato_anos, maximo_reconducoes, quantidade_maxima_membros) VALUES
                                                                                                                                (1, 'Diretoria Executiva', 2, 4, 10),
                                                                                                                                (1, 'Conselho de Administracao', 2, 4, 9),
                                                                                                                                (1, 'Conselho Fiscal', 2, 3, 10),
                                                                                                                                (1, 'Comite de Auditoria', 3, 2, 3),
                                                                                                                                (1, 'Comite de Remuneracao', 3, 2, 3),
                                                                                                                                (1, 'Comite de Elegibilidade', 2, 2, 3),
                                                                                                                                (1, 'Comite de Riscos', 2, 3, 3),
                                                                                                                                (1, 'Comite de Correicao', 4, 2, 3),
                                                                                                                                (2, 'Diretoria Executiva', 2, 3, 5),
                                                                                                                                (2, 'Conselho Fiscal', 2, 3, 6),
                                                                                                                                (3, 'Diretoria Executiva', 2, 2, 5),
                                                                                                                                (3, 'Conselho Fiscal', 1, 4, 6),
                                                                                                                                (4, 'Diretoria Executiva', 2, 3, 5),
                                                                                                                                (4, 'Conselho de Administracao', 2, 5, 7),
                                                                                                                                (4, 'Conselho Fiscal', 2, 3, 10),
                                                                                                                                (6, 'Diretoria Executiva', 2, 2, 5),
                                                                                                                                (6, 'Conselho de Administracao', 3, 2, 5),
                                                                                                                                (6, 'Conselho Fiscal', 3, 2, 6),
                                                                                                                                (8, 'Diretoria Executiva', 4, 2, 3),
                                                                                                                                (8, 'Conselho Deliberativo', 4, 2, 8);

-- Inserir PESSOAS
INSERT INTO PESSOA (nome, cpf, sexo, pcd) VALUES
                                              ('Lucas Lima', '67386930000', 'M', 'N'),
                                              ('Daniel Melo', '43633160000', 'M', 'N'),
                                              ('Patricia Fernandes', '88641350000', 'F', 'N'),
                                              ('Igor Barbosa', '91736700000', 'M', 'N'),
                                              ('Fernanda Nascimento', '66477100000', 'F', 'N'),
                                              ('Eduardo Araujo', '77592300000', 'M', 'N'),
                                              ('Rafael Souza', '99234600000', 'M', 'N'),
                                              ('Lucas Rodrigues', '53691100000', 'M', 'N'),
                                              ('Sofia Pereira', '83863300000', 'F', 'N'),
                                              ('Mariana Souza', '39792400000', 'F', 'N'),
                                              ('Gabriel Lima', '10563000000', 'M', 'N'),
                                              ('Lucas Costa', '03395060000', 'M', 'N'),
                                              ('Mariana Oliveira', '35044100000', 'F', 'N'),
                                              ('Lucas Barbosa', '65672200000', 'M', 'N'),
                                              ('Sofia Lima', '23822600000', 'F', 'N'),
                                              ('Nicolas Costa', '76929900000', 'M', 'N'),
                                              ('Rafael Almeida', '06746960000', 'M', 'N'),
                                              ('Igor Silva', '30352100000', 'M', 'N'),
                                              ('Juliana Souza', '87551800000', 'F', 'N'),
                                              ('Rafael Souza', '97493500000', 'M', 'N'),
                                              ('Fernanda Araujo', '92789400000', 'F', 'N'),
                                              ('Juliana Oliveira', '84478400000', 'F', 'N'),
                                              ('Helena Pereira', '63047600000', 'F', 'N'),
                                              ('Juliana Barbosa', '25523500000', 'F', 'N'),
                                              ('Sofia Costa', '56887100000', 'F', 'N'),
                                              ('Sofia Barbosa', '97825000000', 'F', 'N'),
                                              ('Mariana Martins', '14505500000', 'F', 'N'),
                                              ('Gabriel Rodrigues', '76828500000', 'M', 'N'),
                                              ('Ana Souza', '90864500000', 'F', 'N'),
                                              ('Bruno Fernandes', '37038600000', 'M', 'N');

-- Inserir CARGOS ESTATUTARIOS
INSERT INTO CARGO_ESTATUTARIO (id_orgao, nome_cargo, tipo_cargo, origem_representacao, situacao_cargo) VALUES
                                                                                                           (1, 'Presidente', 'Titular', 'Controlador', 'Ativo'),
                                                                                                           (1, 'Diretor Executivo de Gestao de Pessoas', 'Titular', 'Controlador', 'Ativo'),
                                                                                                           (1, 'Diretor Executivo de Financas e Controladoria', 'Titular', 'Controlador', 'Ativo'),
                                                                                                           (1, 'Diretor Executivo de Varejo', 'Titular', 'Controlador', 'Vago'),
                                                                                                           (1, 'Diretor Executivo de Controle e Riscos', 'Titular', 'Controlador', 'Ativo'),
                                                                                                           (1, 'Diretor Executivo de Tecnologia', 'Titular', 'Controlador', 'Ativo'),
                                                                                                           (1, 'Diretor Executivo de Atacado e Governo', 'Titular', 'Controlador', 'Ativo'),
                                                                                                           (1, 'Diretor Juridico', 'Titular', 'Controlador', 'Ativo'),
                                                                                                           (2, 'Presidente', 'Titular', 'Controlador', 'Ativo'),
                                                                                                           (2, 'Membro', 'Titular', 'Controlador', 'Ativo'),
                                                                                                           (2, 'Membro Representante dos Acionistas Minoritarios', 'Titular', 'Acionista Minoritario', 'Ativo'),
                                                                                                           (2, 'Membro Representante dos Empregados', 'Titular', 'Empregados', 'Ativo'),
                                                                                                           (2, 'Membro Independente', 'Titular', 'Controlador', 'Ativo'),
                                                                                                           (3, 'Presidente', 'Titular', 'Controlador', 'Ativo'),
                                                                                                           (3, 'Efetivo', 'Titular', 'Controlador', 'Ativo'),
                                                                                                           (3, 'Efetivo', 'Titular', 'Acionista Minoritario', 'Ativo'),
                                                                                                           (3, 'Efetivo', 'Titular', 'Acionista Preferencialista', 'Ativo'),
                                                                                                           (3, 'Suplente', 'Suplente', 'Controlador', 'Ativo'),
                                                                                                           (4, 'Presidente', 'Titular', 'Controlador', 'Ativo'),
                                                                                                           (4, 'Membro', 'Titular', 'Controlador', 'Vago');

-- Inserir MANDATOS
INSERT INTO MANDATO (id_pessoa, id_cargo, data_eleicao_nomeacao, data_posse, data_fim_mandato_prevista, quantidade_mandatos, origem_indicacao, controle_geper) VALUES
                                                                                                                                                                   (1, 1, '2024-10-17', '2025-05-14', '2026-12-31', 4, 'Controlador', 'SIM'),
                                                                                                                                                                   (2, 2, '2024-10-17', '2025-02-05', '2026-12-31', 4, 'Controlador', 'SIM'),
                                                                                                                                                                   (3, 3, '2024-10-17', '2025-02-05', '2026-12-31', 4, 'Controlador', 'SIM'),
                                                                                                                                                                   (4, 5, '2024-10-17', '2025-02-05', '2026-12-31', 2, 'Controlador', 'SIM'),
                                                                                                                                                                   (5, 6, '2024-10-17', '2025-02-05', '2026-12-31', 2, 'Controlador', 'SIM'),
                                                                                                                                                                   (6, 7, '2024-10-17', '2025-02-05', '2026-12-31', 2, 'Controlador', 'SIM'),
                                                                                                                                                                   (7, 8, '2024-08-16', '2024-12-02', '2026-12-31', 2, 'Controlador', 'SIM'),
                                                                                                                                                                   (8, 9, '2024-11-14', '2025-02-04', '2026-04-30', 4, 'Controlador', 'SIM'),
                                                                                                                                                                   (1, 10, '2024-11-14', '2025-05-14', '2026-04-30', 4, 'Controlador', 'SIM'),
                                                                                                                                                                   (9, 11, '2024-11-14', '2025-02-04', '2026-04-30', 1, 'Acionista Minoritario', 'SIM'),
                                                                                                                                                                   (10, 12, '2024-11-14', '2025-02-04', '2026-04-30', 1, 'Empregados', 'SIM'),
                                                                                                                                                                   (11, 13, '2024-11-14', '2025-02-04', '2026-04-30', 4, 'Controlador', 'SIM'),
                                                                                                                                                                   (12, 10, '2024-11-14', '2025-02-04', '2026-04-30', 3, 'Controlador', 'SIM'),
                                                                                                                                                                   (13, 13, '2024-11-14', '2025-02-04', '2026-04-30', 2, 'Controlador', 'SIM'),
                                                                                                                                                                   (14, 10, '2024-11-14', '2025-02-04', '2026-04-30', 1, 'Controlador', 'SIM'),
                                                                                                                                                                   (15, 14, '2024-11-14', '2025-02-04', '2026-04-30', 3, 'Controlador', 'SIM'),
                                                                                                                                                                   (16, 15, '2024-11-14', '2025-02-04', '2026-04-30', 1, 'Controlador', 'SIM'),
                                                                                                                                                                   (17, 16, '2024-11-14', '2025-02-04', '2026-04-30', 1, 'Acionista Minoritario', 'SIM'),
                                                                                                                                                                   (18, 17, '2024-11-14', '2025-02-04', '2026-04-30', 2, 'Acionista Preferencialista', 'SIM'),
                                                                                                                                                                   (19, 18, '2024-11-14', '2025-02-04', '2026-04-30', 3, 'Controlador', 'SIM');

-- Inserir PLEITOS
INSERT INTO PLEITO (id_empresa, id_orgao, codigo_pleito, tipo_pleito, data_protocolo_orgao_regulador, situacao_pleito) VALUES
                                                                                                                           (1, 1, 'EL250001', 'Eleicao/Nomeacao de Membros Estatutarios', '2024-10-17', 'Deferido'),
                                                                                                                           (1, 2, 'EL250002', 'Eleicao/Nomeacao de Membros Estatutarios', '2024-11-14', 'Deferido'),
                                                                                                                           (1, 3, 'EL250003', 'Eleicao/Nomeacao de Membros Estatutarios', '2024-11-14', 'Deferido'),
                                                                                                                           (1, 4, 'EL250004', 'Eleicao/Nomeacao de Membros Estatutarios', '2025-02-28', 'Deferido'),
                                                                                                                           (2, 9, 'EL250005', 'Eleicao/Nomeacao de Membros Estatutarios', '2023-04-28', 'Deferido'),
                                                                                                                           (3, 11, 'EL250006', 'Eleicao/Nomeacao de Membros Estatutarios', '2022-04-29', 'Deferido'),
                                                                                                                           (4, 13, 'EL250007', 'Eleicao/Nomeacao de Membros Estatutarios', '2025-06-30', 'Em Andamento'),
                                                                                                                           (6, 16, 'EL250008', 'Eleicao/Nomeacao de Membros Estatutarios', '2023-12-28', 'Deferido'),
                                                                                                                           (6, 17, 'EL250009', 'Eleicao/Nomeacao de Membros Estatutarios', '2025-04-17', 'Deferido'),
                                                                                                                           (8, 19, 'EL250010', 'Eleicao/Nomeacao de Membros Estatutarios', '2022-11-18', 'Deferido');

-- Inserir EVENTOS DE PLEITO
INSERT INTO EVENTO_PLEITO (id_pleito, tipo_evento, data_evento, descricao_evento) VALUES
                                                                                      (1, 'Protocolo', '2024-10-17', 'Protocolo inicial do pleito junto ao orgao regulador'),
                                                                                      (1, 'Homologacao', '2024-11-15', 'Pleito homologado pelo Banco Central'),
                                                                                      (1, 'Registro', '2024-11-17', 'Registro realizado na Junta Comercial'),
                                                                                      (1, 'Arquivamento', '2024-11-28', 'Processo arquivado - conclusao'),
                                                                                      (2, 'Protocolo', '2024-11-14', 'Protocolo inicial do pleito'),
                                                                                      (2, 'Homologacao', '2024-12-15', 'Pleito homologado'),
                                                                                      (2, 'Arquivamento', '2025-01-10', 'Processo concluido'),
                                                                                      (3, 'Protocolo', '2024-11-14', 'Protocolo inicial do pleito'),
                                                                                      (3, 'Homologacao', '2024-12-20', 'Pleito homologado'),
                                                                                      (4, 'Protocolo', '2025-02-28', 'Protocolo inicial do pleito'),
                                                                                      (4, 'Homologacao', '2025-03-20', 'Pleito homologado'),
                                                                                      (5, 'Protocolo', '2023-04-28', 'Protocolo inicial do pleito'),
                                                                                      (5, 'Homologacao', '2023-07-15', 'Pleito homologado'),
                                                                                      (5, 'Arquivamento', '2023-08-07', 'Processo concluido'),
                                                                                      (7, 'Protocolo', '2025-06-30', 'Protocolo inicial do pleito - Em analise');

-- Inserir INDICACOES (Tabela Associativa)
INSERT INTO INDICACAO_PLEITO_PESSOA (id_pleito, id_pessoa, id_cargo, papel_no_pleito) VALUES
                                                                                          (1, 1, 1, 'Indicado'),
                                                                                          (1, 2, 2, 'Indicado'),
                                                                                          (1, 3, 3, 'Indicado'),
                                                                                          (1, 4, 5, 'Indicado'),
                                                                                          (1, 5, 6, 'Indicado'),
                                                                                          (2, 8, 9, 'Indicado'),
                                                                                          (2, 1, 10, 'Indicado'),
                                                                                          (2, 9, 11, 'Indicado'),
                                                                                          (2, 10, 12, 'Indicado'),
                                                                                          (3, 15, 14, 'Indicado'),
                                                                                          (3, 16, 15, 'Indicado'),
                                                                                          (3, 17, 16, 'Indicado'),
                                                                                          (4, 8, 19, 'Indicado'),
                                                                                          (7, 27, 13, 'Indicado'),
                                                                                          (7, 28, 13, 'Indicado');
