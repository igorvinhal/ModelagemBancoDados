-- ============================================
-- SCRIPT UPDATE E DELETE - MANIPULACAO DE DADOS
-- Sistema de Gestao e Controle de Pleitos Regulatorios
-- ============================================

-- ============================================
-- COMANDOS UPDATE
-- ============================================

-- UPDATE 1: Atualizar situacao de um pleito para 'Deferido' apos homologacao
UPDATE PLEITO
SET situacao_pleito = 'Deferido',
    data_protocolo_orgao_regulador = '2025-07-01'
WHERE codigo_pleito = 'EL250007'
  AND situacao_pleito = 'Em Andamento';

-- Verificar atualizacao
SELECT codigo_pleito, situacao_pleito, data_protocolo_orgao_regulador
FROM PLEITO
WHERE codigo_pleito = 'EL250007';


-- UPDATE 2: Atualizar data de fim efetivo de mandato para membros que encerraram
UPDATE MANDATO
SET data_fim_mandato_efetiva = '2025-06-30'
WHERE id_pessoa IN (
    SELECT p.id_pessoa
    FROM PESSOA p
    WHERE p.nome IN ('Lucas Costa', 'Mariana Oliveira')
)
  AND data_fim_mandato_efetiva IS NULL;

-- Verificar atualizacao
SELECT p.nome, m.data_fim_mandato_prevista, m.data_fim_mandato_efetiva
FROM MANDATO m
         INNER JOIN PESSOA p ON m.id_pessoa = p.id_pessoa
WHERE p.nome IN ('Lucas Costa', 'Mariana Oliveira');


-- UPDATE 3: Atualizar situacao de cargo de 'Vago' para 'Ativo' apos preenchimento
UPDATE CARGO_ESTATUTARIO
SET situacao_cargo = 'Ativo',
    origem_representacao = 'Controlador'
WHERE nome_cargo = 'Diretor Executivo de Varejo'
  AND id_orgao IN (
    SELECT o.id_orgao
    FROM ORGAO_ESTATUTARIO o
             INNER JOIN EMPRESA e ON o.id_empresa = e.id_empresa
    WHERE e.nome_empresa = 'Cerrado'
      AND o.nome_orgao = 'Diretoria Executiva'
)
  AND situacao_cargo = 'Vago';

-- Verificar atualizacao
SELECT c.nome_cargo, c.situacao_cargo, c.origem_representacao, e.nome_empresa
FROM CARGO_ESTATUTARIO c
         INNER JOIN ORGAO_ESTATUTARIO o ON c.id_orgao = o.id_orgao
         INNER JOIN EMPRESA e ON o.id_empresa = e.id_empresa
WHERE c.nome_cargo = 'Diretor Executivo de Varejo'
  AND e.nome_empresa = 'Cerrado';


-- UPDATE 4: Atualizar informacoes de contato de uma pessoa
UPDATE PESSOA
SET telefone = '61-99999-8888',
    email = 'lucas.lima@cerrado.com.br'
WHERE cpf = '67386930000';

-- Verificar atualizacao
SELECT nome, cpf, telefone, email
FROM PESSOA
WHERE cpf = '67386930000';


-- UPDATE 5: Incrementar quantidade de mandatos para reconducao
UPDATE MANDATO
SET quantidade_mandatos = quantidade_mandatos + 1,
    data_eleicao_nomeacao = '2025-11-15',
    data_posse = '2026-01-10'
WHERE id_pessoa = (SELECT id_pessoa FROM PESSOA WHERE cpf = '53691100000')
  AND id_cargo IN (
    SELECT id_cargo
    FROM CARGO_ESTATUTARIO
    WHERE nome_cargo = 'Presidente'
);

-- Verificar atualizacao
SELECT p.nome, m.quantidade_mandatos, m.data_eleicao_nomeacao, m.data_posse
FROM MANDATO m
         INNER JOIN PESSOA p ON m.id_pessoa = p.id_pessoa
WHERE p.cpf = '53691100000';


-- ============================================
-- COMANDOS DELETE
-- ============================================

-- DELETE 1: Remover eventos de pleito de um pleito cancelado
-- (Primeiro remove os eventos, depois o pleito devido a integridade referencial)
DELETE FROM EVENTO_PLEITO
WHERE id_pleito IN (
    SELECT id_pleito
    FROM PLEITO
    WHERE codigo_pleito = 'EL250010'
      AND situacao_pleito = 'Deferido'
);

-- Verificar remocao
SELECT COUNT(*) AS eventos_restantes
FROM EVENTO_PLEITO
WHERE id_pleito IN (
    SELECT id_pleito FROM PLEITO WHERE codigo_pleito = 'EL250010'
);


-- DELETE 2: Remover indicacoes de pessoas em pleitos arquivados
DELETE FROM INDICACAO_PLEITO_PESSOA
WHERE id_pleito IN (
    SELECT id_pleito
    FROM PLEITO
    WHERE situacao_pleito = 'Arquivado'
      AND data_protocolo_orgao_regulador < '2023-01-01'
);

-- Verificar remocao
SELECT COUNT(*) AS indicacoes_restantes
FROM INDICACAO_PLEITO_PESSOA ipp
         INNER JOIN PLEITO pl ON ipp.id_pleito = pl.id_pleito
WHERE pl.situacao_pleito = 'Arquivado'
  AND pl.data_protocolo_orgao_regulador < '2023-01-01';


-- DELETE 3: Remover mandatos antigos sem data de posse registrada
DELETE FROM MANDATO
WHERE data_posse IS NULL
  AND data_eleicao_nomeacao < '2020-01-01';

-- Verificar remocao
SELECT COUNT(*) AS mandatos_sem_posse
FROM MANDATO
WHERE data_posse IS NULL
  AND data_eleicao_nomeacao < '2020-01-01';


-- DELETE 4: Remover cargos extintos de orgaos desativados
DELETE FROM CARGO_ESTATUTARIO
WHERE situacao_cargo = 'Extinto'
  AND id_orgao IN (
    SELECT id_orgao
    FROM ORGAO_ESTATUTARIO
    WHERE observacoes LIKE '%desativado%'
);

-- Verificar remocao
SELECT COUNT(*) AS cargos_extintos_restantes
FROM CARGO_ESTATUTARIO
WHERE situacao_cargo = 'Extinto';


-- DELETE 5: Remover pessoas duplicadas (mantendo apenas o primeiro registro)
-- Este comando remove duplicatas baseadas no CPF
DELETE FROM PESSOA
WHERE id_pessoa NOT IN (
    SELECT MIN(id_pessoa)
    FROM PESSOA
    GROUP BY cpf
)
  AND cpf IN (
    SELECT cpf
    FROM PESSOA
    GROUP BY cpf
    HAVING COUNT(*) > 1
);

-- Verificar remocao de duplicatas
SELECT cpf, COUNT(*) as quantidade
FROM PESSOA
GROUP BY cpf
HAVING COUNT(*) > 1;


-- ============================================
-- COMANDOS ADICIONAIS DE MANUTENCAO
-- ============================================

-- UPDATE 6: Corrigir controle GEPER para orgaos especificos
UPDATE MANDATO
SET controle_geper = 'NAO'
WHERE id_cargo IN (
    SELECT c.id_cargo
    FROM CARGO_ESTATUTARIO c
             INNER JOIN ORGAO_ESTATUTARIO o ON c.id_orgao = o.id_orgao
    WHERE o.nome_orgao LIKE 'Comite%'
);


-- DELETE 6: Limpar eventos sem descricao de pleitos antigos
DELETE FROM EVENTO_PLEITO
WHERE descricao_evento IS NULL
  AND data_evento < '2023-01-01';


-- UPDATE 7: Atualizar tipo de empresa para padronizacao
UPDATE EMPRESA
SET tipo_empresa = 'Instituicao Financeira'
WHERE tipo_empresa IN ('Banco', 'Financeira', 'DTVM')
  AND nome_empresa LIKE 'Cerrado%';


-- ============================================
-- VERIFICACOES FINAIS
-- ============================================

-- Verificar integridade referencial
SELECT
    'MANDATO sem PESSOA' AS tipo_erro,
    COUNT(*) AS quantidade
FROM MANDATO m
         LEFT JOIN PESSOA p ON m.id_pessoa = p.id_pessoa
WHERE p.id_pessoa IS NULL

UNION ALL


SELECT
    'MANDATO sem CARGO' AS tipo_erro,
    COUNT(*) AS quantidade
FROM MANDATO m
         LEFT JOIN CARGO_ESTATUTARIO c ON m.id_cargo = c.id_cargo
WHERE c.id_cargo IS NULL

UNION ALL

SELECT
    'PLEITO sem EMPRESA' AS tipo_erro,
    COUNT(*) AS quantidade
FROM PLEITO pl
         LEFT JOIN EMPRESA e ON pl.id_empresa = e.id_empresa
WHERE e.id_empresa IS NULL;
