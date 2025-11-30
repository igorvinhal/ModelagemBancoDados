-- ============================================
-- SCRIPT 3: DML - SELECT (CONSULTAS)
-- Consultas variadas com WHERE, ORDER BY, LIMIT, JOIN
-- ============================================

-- CONSULTA 1: Listar todos os membros ativos com seus cargos e empresas
-- Utiliza múltiplos JOINs para relacionar pessoa, mandato, cargo, órgão e empresa
SELECT
    p.nome AS Nome_Membro,
    p.cpf AS CPF,
    c.nome_cargo AS Cargo,
    o.nome_orgao AS Orgao,
    e.nome_empresa AS Empresa,
    m.data_posse AS Data_Posse,
    m.data_fim_mandato_prevista AS Fim_Mandato,
    m.quantidade_mandatos AS Numero_Mandatos
FROM MANDATO m
         INNER JOIN PESSOA p ON m.id_pessoa = p.id_pessoa
         INNER JOIN CARGO_ESTATUTARIO c ON m.id_cargo = c.id_cargo
         INNER JOIN ORGAO_ESTATUTARIO o ON c.id_orgao = o.id_orgao
         INNER JOIN EMPRESA e ON o.id_empresa = e.id_empresa
WHERE m.data_fim_mandato_efetiva IS NULL
ORDER BY e.nome_empresa, o.nome_orgao, c.nome_cargo;

-- CONSULTA 2: Pleitos em andamento com detalhes dos últimos eventos
-- Mostra pleitos não finalizados e o último evento registrado
SELECT
    pl.codigo_pleito AS Codigo,
    pl.tipo_pleito AS Tipo,
    e.nome_empresa AS Empresa,
    o.nome_orgao AS Orgao,
    pl.situacao_pleito AS Situacao,
    pl.data_protocolo_orgao_regulador AS Data_Protocolo,
    ep.tipo_evento AS Ultimo_Evento,
    ep.data_evento AS Data_Ultimo_Evento
FROM PLEITO pl
         INNER JOIN EMPRESA e ON pl.id_empresa = e.id_empresa
         INNER JOIN ORGAO_ESTATUTARIO o ON pl.id_orgao = o.id_orgao
         LEFT JOIN EVENTO_PLEITO ep ON pl.id_pleito = ep.id_pleito
WHERE pl.situacao_pleito IN ('Em Andamento', 'Em Análise')
ORDER BY pl.data_protocolo_orgao_regulador DESC;

-- CONSULTA 3: Cargos vagos por empresa
-- Identifica posições que precisam ser preenchidas
SELECT
    e.nome_empresa AS Empresa,
    o.nome_orgao AS Orgao,
    c.nome_cargo AS Cargo,
    c.tipo_cargo AS Tipo,
    c.origem_representacao AS Origem
FROM CARGO_ESTATUTARIO c
         INNER JOIN ORGAO_ESTATUTARIO o ON c.id_orgao = o.id_orgao
         INNER JOIN EMPRESA e ON o.id_empresa = e.id_empresa
WHERE c.situacao_cargo = 'Vago'
ORDER BY e.nome_empresa, o.nome_orgao;

-- CONSULTA 4: Membros com mandatos próximos ao vencimento (próximos 6 meses)
-- Importante para planejamento de sucessão
SELECT
    p.nome AS Nome,
    e.nome_empresa AS Empresa,
    c.nome_cargo AS Cargo,
    m.data_fim_mandato_prevista AS Vencimento,
    m.quantidade_mandatos AS Mandato_Atual,
    o.maximo_reconducoes AS Max_Reconducoes
FROM MANDATO m
         INNER JOIN PESSOA p ON m.id_pessoa = p.id_pessoa
         INNER JOIN CARGO_ESTATUTARIO c ON m.id_cargo = c.id_cargo
         INNER JOIN ORGAO_ESTATUTARIO o ON c.id_orgao = o.id_orgao
         INNER JOIN EMPRESA e ON o.id_empresa = e.id_empresa
WHERE m.data_fim_mandato_efetiva IS NULL
  AND m.data_fim_mandato_prevista BETWEEN CURRENT_DATE AND CURRENT_DATE + INTERVAL '6 months'
ORDER BY m.data_fim_mandato_prevista;

-- CONSULTA 5: Estatísticas de diversidade por empresa
-- Análise de composição dos quadros estatutários
SELECT
    e.nome_empresa AS Empresa,
    COUNT(DISTINCT p.id_pessoa) AS Total_Membros,
    COUNT(CASE WHEN p.sexo = 'F' THEN 1 END) AS Mulheres,
    COUNT(CASE WHEN p.sexo = 'M' THEN 1 END) AS Homens,
    COUNT(CASE WHEN p.pcd = 'S' THEN 1 END) AS PCD,
    ROUND(COUNT(CASE WHEN p.sexo = 'F' THEN 1 END) * 100.0 / COUNT(DISTINCT p.id_pessoa), 2) AS Percentual_Mulheres
FROM MANDATO m
         INNER JOIN PESSOA p ON m.id_pessoa = p.id_pessoa
         INNER JOIN CARGO_ESTATUTARIO c ON m.id_cargo = c.id_cargo
         INNER JOIN ORGAO_ESTATUTARIO o ON c.id_orgao = o.id_orgao
         INNER JOIN EMPRESA e ON o.id_empresa = e.id_empresa
WHERE m.data_fim_mandato_efetiva IS NULL
GROUP BY e.nome_empresa
ORDER BY e.nome_empresa;