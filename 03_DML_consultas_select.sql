-- ============================================================
-- SCRIPT SELECT - CONSULTAS DO SISTEMA
-- Sistema de Gestão e Controle de Pleitos Regulatórios
-- ============================================================

-- ============================================================
-- CONSULTAS BÁSICAS - LISTAGENS SIMPLES
-- ============================================================

-- 1. Listar todas as empresas do conglomerado
SELECT
    id_empresa,
    nome_empresa,
    tipo_empresa
FROM EMPRESA
ORDER BY nome_empresa;

-- 2. Listar todos os órgãos estatutários por empresa
SELECT
    e.nome_empresa,
    oe.nome_orgao,
    oe.duracao_mandato_anos,
    oe.maximo_reconducoes,
    oe.quantidade_maxima_membros
FROM ORGAO_ESTATUTARIO oe
         JOIN EMPRESA e ON oe.id_empresa = e.id_empresa
ORDER BY e.nome_empresa, oe.nome_orgao;

-- 3. Listar todas as pessoas cadastradas
SELECT
    id_pessoa,
    nome,
    cpf,
    sexo,
    pcd
FROM PESSOA
ORDER BY nome;

-- 4. Listar todos os cargos estatutários
SELECT
    ce.id_cargo,
    e.nome_empresa,
    oe.nome_orgao,
    ce.nome_cargo,
    ce.tipo_cargo,
    ce.origem_representacao,
    ce.situacao_cargo
FROM CARGO_ESTATUTARIO ce
         JOIN ORGAO_ESTATUTARIO oe ON ce.id_orgao = oe.id_orgao
         JOIN EMPRESA e ON oe.id_empresa = e.id_empresa
ORDER BY e.nome_empresa, oe.nome_orgao, ce.nome_cargo;

-- ============================================================
-- CONSULTAS DE MANDATOS
-- ============================================================

-- 5. Listar todos os mandatos ativos
SELECT
    m.id_mandato,
    p.nome AS nome_pessoa,
    e.nome_empresa,
    oe.nome_orgao,
    ce.nome_cargo,
    m.data_eleicao_nomeacao,
    m.data_posse,
    m.data_fim_mandato_prevista,
    m.quantidade_mandatos,
    m.origem_indicacao
FROM MANDATO m
         JOIN PESSOA p ON m.id_pessoa = p.id_pessoa
         JOIN CARGO_ESTATUTARIO ce ON m.id_cargo = ce.id_cargo
         JOIN ORGAO_ESTATUTARIO oe ON ce.id_orgao = oe.id_orgao
         JOIN EMPRESA e ON oe.id_empresa = e.id_empresa
ORDER BY e.nome_empresa, oe.nome_orgao, p.nome;

-- 6. Mandatos por empresa específica (exemplo: Cerrado)
SELECT
    p.nome AS nome_pessoa,
    oe.nome_orgao,
    ce.nome_cargo,
    m.data_posse,
    m.data_fim_mandato_prevista,
    m.quantidade_mandatos
FROM MANDATO m
         JOIN PESSOA p ON m.id_pessoa = p.id_pessoa
         JOIN CARGO_ESTATUTARIO ce ON m.id_cargo = ce.id_cargo
         JOIN ORGAO_ESTATUTARIO oe ON ce.id_orgao = oe.id_orgao
         JOIN EMPRESA e ON oe.id_empresa = e.id_empresa
WHERE e.nome_empresa = 'Cerrado'
ORDER BY oe.nome_orgao, p.nome;

-- 7. Mandatos que vencem em 2026
SELECT
    p.nome AS nome_pessoa,
    e.nome_empresa,
    oe.nome_orgao,
    ce.nome_cargo,
    m.data_posse,
    m.data_fim_mandato_prevista,
    m.quantidade_mandatos
FROM MANDATO m
         JOIN PESSOA p ON m.id_pessoa = p.id_pessoa
         JOIN CARGO_ESTATUTARIO ce ON m.id_cargo = ce.id_cargo
         JOIN ORGAO_ESTATUTARIO oe ON ce.id_orgao = oe.id_orgao
         JOIN EMPRESA e ON oe.id_empresa = e.id_empresa
WHERE m.data_fim_mandato_prevista BETWEEN '2026-01-01' AND '2026-12-31'
ORDER BY m.data_fim_mandato_prevista, e.nome_empresa;

-- 8. Pessoas com múltiplos mandatos (acumulação de cargos)
SELECT
    p.nome AS nome_pessoa,
    p.cpf,
    COUNT(m.id_mandato) AS total_mandatos_ativos,
    STRING_AGG(DISTINCT e.nome_empresa, ', ') AS empresas,
    STRING_AGG(DISTINCT oe.nome_orgao, ', ') AS orgaos
FROM PESSOA p
         JOIN MANDATO m ON p.id_pessoa = m.id_pessoa
         JOIN CARGO_ESTATUTARIO ce ON m.id_cargo = ce.id_cargo
         JOIN ORGAO_ESTATUTARIO oe ON ce.id_orgao = oe.id_orgao
         JOIN EMPRESA e ON oe.id_empresa = e.id_empresa
GROUP BY p.id_pessoa, p.nome, p.cpf
HAVING COUNT(m.id_mandato) > 1
ORDER BY total_mandatos_ativos DESC, p.nome;

-- 9. Mandatos próximos do vencimento (ano atual e próximo ano)
SELECT
    m.id_mandato,
    p.nome AS nome_pessoa,
    e.nome_empresa,
    oe.nome_orgao,
    ce.nome_cargo,
    m.data_posse,
    m.data_fim_mandato_prevista,
    CASE
        WHEN m.data_fim_mandato_prevista < CURRENT_DATE THEN 'VENCIDO'
        WHEN m.data_fim_mandato_prevista <= CURRENT_DATE + INTERVAL '6 months' THEN 'VENCE EM 6 MESES'
        WHEN m.data_fim_mandato_prevista <= CURRENT_DATE + INTERVAL '1 year' THEN 'VENCE EM 1 ANO'
        ELSE 'VIGENTE'
        END AS status_vencimento
FROM MANDATO m
         JOIN PESSOA p ON m.id_pessoa = p.id_pessoa
         JOIN CARGO_ESTATUTARIO ce ON m.id_cargo = ce.id_cargo
         JOIN ORGAO_ESTATUTARIO oe ON ce.id_orgao = oe.id_orgao
         JOIN EMPRESA e ON oe.id_empresa = e.id_empresa
WHERE m.data_fim_mandato_prevista <= CURRENT_DATE + INTERVAL '1 year'
ORDER BY m.data_fim_mandato_prevista;

-- 10. Verificar limite de recondução por pessoa/órgão
SELECT
    p.nome AS nome_pessoa,
    e.nome_empresa,
    oe.nome_orgao,
    m.quantidade_mandatos AS mandatos_cumpridos,
    oe.maximo_reconducoes AS limite_reconducoes,
    CASE
        WHEN m.quantidade_mandatos >= oe.maximo_reconducoes THEN 'LIMITE ATINGIDO'
        WHEN m.quantidade_mandatos = oe.maximo_reconducoes - 1 THEN 'PENÚLTIMO MANDATO'
        ELSE 'PODE SER RECONDUZIDO'
        END AS situacao_reconducao
FROM MANDATO m
         JOIN PESSOA p ON m.id_pessoa = p.id_pessoa
         JOIN CARGO_ESTATUTARIO ce ON m.id_cargo = ce.id_cargo
         JOIN ORGAO_ESTATUTARIO oe ON ce.id_orgao = oe.id_orgao
         JOIN EMPRESA e ON oe.id_empresa = e.id_empresa
ORDER BY e.nome_empresa, oe.nome_orgao, p.nome;

-- ============================================================
-- CONSULTAS DE PLEITOS
-- ============================================================

-- 11. Listar todos os pleitos
SELECT
    pl.id_pleito,
    e.nome_empresa,
    oe.nome_orgao,
    pl.codigo_pleito,
    pl.tipo_pleito,
    pl.data_protocolo_orgao_regulador,
    pl.situacao_pleito
FROM PLEITO pl
         JOIN EMPRESA e ON pl.id_empresa = e.id_empresa
         JOIN ORGAO_ESTATUTARIO oe ON pl.id_orgao = oe.id_orgao
ORDER BY pl.data_protocolo_orgao_regulador DESC;

-- 12. Pleitos em andamento
SELECT
    pl.id_pleito,
    e.nome_empresa,
    oe.nome_orgao,
    pl.codigo_pleito,
    pl.tipo_pleito,
    pl.data_protocolo_orgao_regulador,
    pl.situacao_pleito
FROM PLEITO pl
         JOIN EMPRESA e ON pl.id_empresa = e.id_empresa
         JOIN ORGAO_ESTATUTARIO oe ON pl.id_orgao = oe.id_orgao
WHERE pl.situacao_pleito = 'Em Andamento'
ORDER BY pl.data_protocolo_orgao_regulador;

-- 13. Pleitos deferidos em 2024
SELECT
    pl.id_pleito,
    e.nome_empresa,
    oe.nome_orgao,
    pl.codigo_pleito,
    pl.data_protocolo_orgao_regulador,
    pl.situacao_pleito
FROM PLEITO pl
         JOIN EMPRESA e ON pl.id_empresa = e.id_empresa
         JOIN ORGAO_ESTATUTARIO oe ON pl.id_orgao = oe.id_orgao
WHERE pl.situacao_pleito = 'Deferido'
  AND EXTRACT(YEAR FROM pl.data_protocolo_orgao_regulador) = 2024
ORDER BY pl.data_protocolo_orgao_regulador DESC;

-- 14. Histórico de eventos por pleito
SELECT
    pl.codigo_pleito,
    e.nome_empresa,
    oe.nome_orgao,
    ep.tipo_evento,
    ep.data_evento,
    ep.descricao_evento
FROM EVENTO_PLEITO ep
         JOIN PLEITO pl ON ep.id_pleito = pl.id_pleito
         JOIN EMPRESA e ON pl.id_empresa = e.id_empresa
         JOIN ORGAO_ESTATUTARIO oe ON pl.id_orgao = oe.id_orgao
ORDER BY pl.codigo_pleito, ep.data_evento;

-- 15. Tempo médio de tramitação de pleitos (protocolo até homologação)
SELECT
    pl.codigo_pleito,
    e.nome_empresa,
    ep_protocolo.data_evento AS data_protocolo,
    ep_homologacao.data_evento AS data_homologacao,
    (ep_homologacao.data_evento - ep_protocolo.data_evento) AS dias_tramitacao
FROM PLEITO pl
         JOIN EMPRESA e ON pl.id_empresa = e.id_empresa
         LEFT JOIN EVENTO_PLEITO ep_protocolo ON pl.id_pleito = ep_protocolo.id_pleito
    AND ep_protocolo.tipo_evento = 'Protocolo'
         LEFT JOIN EVENTO_PLEITO ep_homologacao ON pl.id_pleito = ep_homologacao.id_pleito
    AND ep_homologacao.tipo_evento = 'Homologacao'
WHERE ep_protocolo.data_evento IS NOT NULL
  AND ep_homologacao.data_evento IS NOT NULL
ORDER BY dias_tramitacao DESC;

-- ============================================================
-- CONSULTAS DE INDICAÇÕES
-- ============================================================

-- 16. Pessoas indicadas por pleito
SELECT
    pl.codigo_pleito,
    e.nome_empresa,
    oe.nome_orgao,
    p.nome AS nome_indicado,
    ce.nome_cargo,
    ipp.papel_no_pleito,
    pl.situacao_pleito
FROM INDICACAO_PLEITO_PESSOA ipp
         JOIN PLEITO pl ON ipp.id_pleito = pl.id_pleito
         JOIN PESSOA p ON ipp.id_pessoa = p.id_pessoa
         JOIN CARGO_ESTATUTARIO ce ON ipp.id_cargo = ce.id_cargo
         JOIN ORGAO_ESTATUTARIO oe ON pl.id_orgao = oe.id_orgao
         JOIN EMPRESA e ON pl.id_empresa = e.id_empresa
ORDER BY pl.codigo_pleito, p.nome;

-- 17. Histórico de indicações por pessoa
SELECT
    p.nome AS nome_pessoa,
    p.cpf,
    COUNT(*) AS total_indicacoes,
    STRING_AGG(DISTINCT pl.codigo_pleito, ', ') AS pleitos,
    STRING_AGG(DISTINCT e.nome_empresa, ', ') AS empresas
FROM PESSOA p
         JOIN INDICACAO_PLEITO_PESSOA ipp ON p.id_pessoa = ipp.id_pessoa
         JOIN PLEITO pl ON ipp.id_pleito = pl.id_pleito
         JOIN EMPRESA e ON pl.id_empresa = e.id_empresa
GROUP BY p.id_pessoa, p.nome, p.cpf
ORDER BY total_indicacoes DESC, p.nome;


-- ============================================================
-- CONSULTAS ANALÍTICAS E ESTATÍSTICAS
-- ============================================================

-- 18. Distribuição de gênero por órgão
SELECT
    e.nome_empresa,
    oe.nome_orgao,
    COUNT(CASE WHEN p.sexo = 'M' THEN 1 END) AS total_masculino,
    COUNT(CASE WHEN p.sexo = 'F' THEN 1 END) AS total_feminino,
    COUNT(m.id_mandato) AS total_membros,
    ROUND(COUNT(CASE WHEN p.sexo = 'F' THEN 1 END)::NUMERIC /
          NULLIF(COUNT(m.id_mandato), 0) * 100, 2) AS percentual_feminino
FROM MANDATO m
         JOIN PESSOA p ON m.id_pessoa = p.id_pessoa
         JOIN CARGO_ESTATUTARIO ce ON m.id_cargo = ce.id_cargo
         JOIN ORGAO_ESTATUTARIO oe ON ce.id_orgao = oe.id_orgao
         JOIN EMPRESA e ON oe.id_empresa = e.id_empresa
GROUP BY e.nome_empresa, oe.nome_orgao
ORDER BY e.nome_empresa, oe.nome_orgao;

-- 19. Ocupação de vagas por órgão
SELECT
    e.nome_empresa,
    oe.nome_orgao,
    oe.quantidade_maxima_membros AS vagas_totais,
    COUNT(m.id_mandato) AS vagas_ocupadas,
    (oe.quantidade_maxima_membros - COUNT(m.id_mandato)) AS vagas_disponiveis,
    ROUND(COUNT(m.id_mandato)::NUMERIC /
          NULLIF(oe.quantidade_maxima_membros, 0) * 100, 2) AS percentual_ocupacao
FROM ORGAO_ESTATUTARIO oe
         JOIN EMPRESA e ON oe.id_empresa = e.id_empresa
         LEFT JOIN CARGO_ESTATUTARIO ce ON oe.id_orgao = ce.id_orgao
         LEFT JOIN MANDATO m ON ce.id_cargo = m.id_cargo
GROUP BY e.nome_empresa, oe.nome_orgao, oe.quantidade_maxima_membros
ORDER BY percentual_ocupacao DESC;

-- 20. Cargos vagos por empresa
SELECT
    e.nome_empresa,
    oe.nome_orgao,
    ce.nome_cargo,
    ce.tipo_cargo,
    ce.origem_representacao,
    ce.situacao_cargo
FROM CARGO_ESTATUTARIO ce
         JOIN ORGAO_ESTATUTARIO oe ON ce.id_orgao = oe.id_orgao
         JOIN EMPRESA e ON oe.id_empresa = e.id_empresa
WHERE ce.situacao_cargo = 'Vago'
ORDER BY e.nome_empresa, oe.nome_orgao;

-- 21. Pessoas com PCD
SELECT
    p.nome AS nome_pessoa,
    p.cpf,
    p.sexo,
    p.pcd,
    e.nome_empresa,
    oe.nome_orgao,
    ce.nome_cargo
FROM PESSOA p
         JOIN MANDATO m ON p.id_pessoa = m.id_pessoa
         JOIN CARGO_ESTATUTARIO ce ON m.id_cargo = ce.id_cargo
         JOIN ORGAO_ESTATUTARIO oe ON ce.id_orgao = oe.id_orgao
         JOIN EMPRESA e ON oe.id_empresa = e.id_empresa
WHERE p.pcd = 'S' OR p.pcd = 'SIM'
ORDER BY p.nome;

-- 22. Representação por origem (Controlador, Minoritário, Empregados, etc.)
SELECT
    e.nome_empresa,
    oe.nome_orgao,
    ce.origem_representacao,
    COUNT(m.id_mandato) AS total_membros
FROM MANDATO m
         JOIN CARGO_ESTATUTARIO ce ON m.id_cargo = ce.id_cargo
         JOIN ORGAO_ESTATUTARIO oe ON ce.id_orgao = oe.id_orgao
         JOIN EMPRESA e ON oe.id_empresa = e.id_empresa
GROUP BY e.nome_empresa, oe.nome_orgao, ce.origem_representacao
ORDER BY e.nome_empresa, oe.nome_orgao, ce.origem_representacao;

-- 23. Pleitos por empresa (quantidade)
SELECT
    e.nome_empresa,
    COUNT(pl.id_pleito) AS total_pleitos,
    COUNT(CASE WHEN pl.situacao_pleito = 'Deferido' THEN 1 END) AS pleitos_deferidos,
    COUNT(CASE WHEN pl.situacao_pleito = 'Em Andamento' THEN 1 END) AS pleitos_em_andamento,
    COUNT(CASE WHEN pl.situacao_pleito = 'Indeferido' THEN 1 END) AS pleitos_indeferidos
FROM EMPRESA e
         LEFT JOIN PLEITO pl ON e.id_empresa = pl.id_empresa
GROUP BY e.nome_empresa
ORDER BY total_pleitos DESC;

-- 24. Mandatos sob controle GEPER
SELECT
    e.nome_empresa,
    oe.nome_orgao,
    p.nome AS nome_pessoa,
    ce.nome_cargo,
    m.controle_geper,
    m.data_posse,
    m.data_fim_mandato_prevista
FROM MANDATO m
         JOIN PESSOA p ON m.id_pessoa = p.id_pessoa
         JOIN CARGO_ESTATUTARIO ce ON m.id_cargo = ce.id_cargo
         JOIN ORGAO_ESTATUTARIO oe ON ce.id_orgao = oe.id_orgao
         JOIN EMPRESA e ON oe.id_empresa = e.id_empresa
WHERE m.controle_geper = 'SIM'
ORDER BY e.nome_empresa, oe.nome_orgao, p.nome;

-- 25. Resumo executivo do sistema
SELECT
    (SELECT COUNT(*) FROM EMPRESA) AS total_empresas,
    (SELECT COUNT(*) FROM ORGAO_ESTATUTARIO) AS total_orgaos,
    (SELECT COUNT(*) FROM PESSOA) AS total_pessoas,
    (SELECT COUNT(*) FROM CARGO_ESTATUTARIO) AS total_cargos,
    (SELECT COUNT(*) FROM MANDATO) AS total_mandatos_ativos,
    (SELECT COUNT(*) FROM PLEITO) AS total_pleitos,
    (SELECT COUNT(*) FROM PLEITO WHERE situacao_pleito = 'Em Andamento') AS pleitos_em_andamento,
    (SELECT COUNT(*) FROM CARGO_ESTATUTARIO WHERE situacao_cargo = 'Vago') AS cargos_vagos;

-- ============================================================
-- FIM DO SCRIPT
-- ============================================================