-- ============================================
-- SCRIPT 2: DML - INSERT (POVOAMENTO)
-- Inserção de dados nas tabelas
-- ============================================

-- Inserindo EMPRESAS
INSERT INTO EMPRESA (nome_empresa, tipo_empresa) VALUES
                                                     ('Banco Cerrado S.A.', 'Banco'),
                                                     ('Cerrado DTVM', 'DTVM'),
                                                     ('Cerrado Seguros', 'Seguros'),
                                                     ('Cerrado Previdência', 'Previdência'),
                                                     ('Cerrado Consórcio', 'Consórcio');

-- Inserindo ÓRGÃOS ESTATUTÁRIOS
INSERT INTO ORGAO_ESTATUTARIO (id_empresa, nome_orgao, duracao_mandato_anos, maximo_reconducoes, quantidade_maxima_membros, observacoes) VALUES
                                                                                                                                             (1, 'Conselho de Administração', 3, 4, 9, 'Órgão deliberativo máximo'),
                                                                                                                                             (1, 'Diretoria Colegiada', 3, 3, 7, 'Órgão executivo'),
                                                                                                                                             (1, 'Conselho Fiscal', 2, NULL, 5, 'Órgão de fiscalização'),
                                                                                                                                             (2, 'Diretoria Executiva', 3, 2, 5, NULL),
                                                                                                                                             (3, 'Conselho de Administração', 3, 3, 7, NULL),
                                                                                                                                             (3, 'Diretoria Colegiada', 3, 2, 5, NULL),
                                                                                                                                             (4, 'Diretoria Executiva', 3, 3, 6, NULL),
                                                                                                                                             (5, 'Diretoria Colegiada', 2, 2, 4, NULL);

-- Inserindo CARGOS ESTATUTÁRIOS
INSERT INTO CARGO_ESTATUTARIO (id_orgao, nome_cargo, tipo_cargo, origem_representacao, situacao_cargo) VALUES
                                                                                                           (1, 'Presidente do Conselho', 'Titular', 'Acionistas Controladores', 'Ativo'),
                                                                                                           (1, 'Conselheiro', 'Titular', 'Acionistas Controladores', 'Ativo'),
                                                                                                           (1, 'Conselheiro', 'Titular', 'Acionistas Minoritários', 'Ativo'),
                                                                                                           (1, 'Conselheiro Independente', 'Titular', 'Processo Seletivo', 'Ativo'),
                                                                                                           (2, 'Diretor-Presidente', 'Titular', 'Conselho de Administração', 'Ativo'),
                                                                                                           (2, 'Diretor Executivo de Gestão de Pessoas', 'Titular', 'Conselho de Administração', 'Ativo'),
                                                                                                           (2, 'Diretor Executivo de Varejo', 'Titular', 'Conselho de Administração', 'Vago'),
                                                                                                           (2, 'Diretor Executivo de Tecnologia', 'Titular', 'Conselho de Administração', 'Ativo'),
                                                                                                           (3, 'Conselheiro Fiscal', 'Titular', 'Acionistas Minoritários', 'Ativo'),
                                                                                                           (3, 'Conselheiro Fiscal', 'Suplente', 'Acionistas Minoritários', 'Ativo'),
                                                                                                           (4, 'Diretor-Presidente', 'Titular', 'Conselho de Administração', 'Ativo'),
                                                                                                           (5, 'Presidente do Conselho', 'Titular', 'Acionistas Controladores', 'Ativo'),
                                                                                                           (6, 'Diretor-Presidente', 'Titular', 'Conselho de Administração', 'Ativo'),
                                                                                                           (7, 'Diretor-Presidente', 'Titular', 'Conselho de Administração', 'Ativo'),
                                                                                                           (8, 'Diretor-Presidente', 'Titular', 'Conselho de Administração', 'Ativo');

-- Inserindo PESSOAS
INSERT INTO PESSOA (nome, cpf, sexo, cor_raca, pcd, telefone, email) VALUES
                                                                         ('João Silva Santos', '12345678901', 'M', 'Branca', 'N', '61999887766', 'joao.silva@bancocerrado.com.br'),
                                                                         ('Maria Oliveira Costa', '23456789012', 'F', 'Parda', 'N', '61988776655', 'maria.oliveira@bancocerrado.com.br'),
                                                                         ('Carlos Augusto Pereira', '34567890123', 'M', 'Branca', 'N', '61977665544', 'carlos.pereira@bancocerrado.com.br'),
                                                                         ('Ana Paula Rodrigues', '45678901234', 'F', 'Negra', 'N', '61966554433', 'ana.rodrigues@bancocerrado.com.br'),
                                                                         ('Roberto Alves Lima', '56789012345', 'M', 'Branca', 'S', '61955443322', 'roberto.lima@bancocerrado.com.br'),
                                                                         ('Fernanda Souza Martins', '67890123456', 'F', 'Parda', 'N', '61944332211', 'fernanda.martins@bancocerrado.com.br'),
                                                                         ('Paulo Henrique Dias', '78901234567', 'M', 'Branca', 'N', '61933221100', 'paulo.dias@bancocerrado.com.br'),
                                                                         ('Juliana Ferreira Gomes', '89012345678', 'F', 'Amarela', 'N', '61922110099', 'juliana.gomes@bancocerrado.com.br'),
                                                                         ('Ricardo Mendes Barbosa', '90123456789', 'M', 'Parda', 'N', '61911009988', 'ricardo.barbosa@bancocerrado.com.br'),
                                                                         ('Carla Beatriz Nunes', '01234567890', 'F', 'Negra', 'N', '61900998877', 'carla.nunes@bancocerrado.com.br'),
                                                                         ('Eduardo Santos Rocha', '11234567891', 'M', 'Branca', 'N', '61899887766', 'eduardo.rocha@bancocerrado.com.br'),
                                                                         ('Patrícia Lima Cardoso', '22345678902', 'F', 'Parda', 'N', '61888776655', 'patricia.cardoso@bancocerrado.com.br');

-- Inserindo MANDATOS
INSERT INTO MANDATO (id_pessoa, id_cargo, data_eleicao_nomeacao, data_posse, data_fim_mandato_prevista, data_fim_mandato_efetiva, quantidade_mandatos, origem_indicacao) VALUES
                                                                                                                                                                             (1, 1, '2023-03-15', '2023-04-01', '2026-03-31', NULL, 1, 'Acionistas Controladores'),
                                                                                                                                                                             (2, 2, '2023-03-15', '2023-04-01', '2026-03-31', NULL, 2, 'Acionistas Controladores'),
                                                                                                                                                                             (3, 3, '2023-03-15', '2023-04-01', '2026-03-31', NULL, 1, 'Acionistas Minoritários'),
                                                                                                                                                                             (4, 4, '2024-01-10', '2024-02-01', '2027-01-31', NULL, 1, 'Processo Seletivo'),
                                                                                                                                                                             (5, 5, '2022-11-20', '2022-12-01', '2025-11-30', NULL, 2, 'Conselho de Administração'),
                                                                                                                                                                             (6, 6, '2023-05-10', '2023-06-01', '2026-05-31', NULL, 1, 'Conselho de Administração'),
                                                                                                                                                                             (7, 8, '2024-02-15', '2024-03-01', '2027-02-28', NULL, 1, 'Conselho de Administração'),
                                                                                                                                                                             (8, 9, '2023-08-20', '2023-09-01', '2025-08-31', NULL, 1, 'Acionistas Minoritários'),
                                                                                                                                                                             (9, 11, '2023-06-10', '2023-07-01', '2026-06-30', NULL, 1, 'Conselho de Administração'),
                                                                                                                                                                             (10, 12, '2024-01-15', '2024-02-01', '2027-01-31', NULL, 1, 'Acionistas Controladores'),
                                                                                                                                                                             (11, 13, '2023-09-20', '2023-10-01', '2026-09-30', NULL, 2, 'Conselho de Administração'),
                                                                                                                                                                             (12, 14, '2024-03-10', '2024-04-01', '2027-03-31', NULL, 1, 'Conselho de Administração');

-- Inserindo PLEITOS
INSERT INTO PLEITO (id_empresa, id_orgao, codigo_pleito, tipo_pleito, data_protocolo_orgao_regulador, situacao_pleito) VALUES
                                                                                                                           (1, 1, 'EL25001', 'Eleição/Nomeação', '2025-01-15', 'Em Andamento'),
                                                                                                                           (1, 2, 'EL25002', 'Recondução', '2025-02-10', 'Deferido'),
                                                                                                                           (2, 4, 'EL25003', 'Eleição/Nomeação', '2025-01-20', 'Deferido'),
                                                                                                                           (3, 5, 'EL25004', 'Eleição/Nomeação', '2025-03-05', 'Em Andamento'),
                                                                                                                           (1, 3, 'EL24015', 'Renúncia', '2024-11-10', 'Arquivado'),
                                                                                                                           (4, 7, 'EL25005', 'Recondução', '2025-02-25', 'Deferido'),
                                                                                                                           (5, 8, 'EL25006', 'Eleição/Nomeação', '2025-03-15', 'Em Análise');

-- Inserindo EVENTOS DE PLEITO
INSERT INTO EVENTO_PLEITO (id_pleito, tipo_evento, data_evento, descricao_evento) VALUES
                                                                                      (1, 'Protocolo', '2025-01-15', 'Pleito protocolado junto ao Banco Central'),
                                                                                      (1, 'Exigência', '2025-02-01', 'Solicitação de documentação complementar'),
                                                                                      (2, 'Protocolo', '2025-02-10', 'Pleito de recondução protocolado'),
                                                                                      (2, 'Homologação', '2025-03-05', 'Pleito homologado pelo órgão regulador'),
                                                                                      (2, 'Registro', '2025-03-10', 'Registro realizado na Junta Comercial'),
                                                                                      (2, 'Arquivamento', '2025-03-15', 'Processo arquivado - conclusão'),
                                                                                      (3, 'Protocolo', '2025-01-20', 'Pleito protocolado junto ao Banco Central'),
                                                                                      (3, 'Homologação', '2025-02-15', 'Pleito homologado'),
                                                                                      (3, 'Registro', '2025-02-20', 'Registro na Junta Comercial'),
                                                                                      (4, 'Protocolo', '2025-03-05', 'Pleito protocolado junto à SUSEP'),
                                                                                      (5, 'Protocolo', '2024-11-10', 'Comunicação de renúncia'),
                                                                                      (5, 'Homologação', '2024-11-25', 'Renúncia homologada'),
                                                                                      (5, 'Arquivamento', '2024-12-01', 'Processo arquivado'),
                                                                                      (6, 'Protocolo', '2025-02-25', 'Pleito de recondução protocolado'),
                                                                                      (6, 'Homologação', '2025-03-20', 'Pleito homologado pela PREVIC'),
                                                                                      (7, 'Protocolo', '2025-03-15', 'Pleito protocolado junto ao Banco Central');

-- Inserindo INDICAÇÕES (Tabela Associativa)
INSERT INTO INDICACAO_PLEITO_PESSOA (id_pleito, id_pessoa, id_cargo, papel_no_pleito) VALUES
                                                                                          (1, 4, 4, 'Indicado'),
                                                                                          (2, 5, 5, 'Reconduzido'),
                                                                                          (3, 9, 11, 'Indicado'),
                                                                                          (4, 10, 12, 'Indicado'),
                                                                                          (5, 8, 9, 'Renunciante'),
                                                                                          (6, 12, 14, 'Reconduzido'),
                                                                                          (7, 11, 15, 'Indicado');