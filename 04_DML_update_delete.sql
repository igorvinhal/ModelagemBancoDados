-- ============================================
-- SCRIPT 4: DML - UPDATE e DELETE
-- Comandos de atualização e exclusão com condições
-- ============================================

-- UPDATE 1: Atualizar situação de pleito após homologação
UPDATE PLEITO
SET situacao_pleito = 'Deferido'
WHERE codigo_pleito = 'EL25001'
  AND situacao_pleito = 'Em Andamento';

-- UPDATE 2: Registrar data efetiva de fim de mandato (renúncia/destituição)
UPDATE MANDATO
SET data_fim_mandato_efetiva = '2025-03-31'
WHERE id_mandato = 8
  AND data_fim_mandato_efetiva IS NULL;

-- UPDATE 3: Atualizar cargo de vago para ativo após nomeação
UPDATE CARGO_ESTATUTARIO
SET situacao_cargo = 'Ativo'
WHERE id_cargo = 7
  AND situacao_cargo = 'Vago';

-- UPDATE 4: Corrigir informações de contato de uma pessoa
UPDATE PESSOA
SET telefone = '61988887777',
    email = 'ana.rodrigues.novo@bancocerrado.com.br'
WHERE cpf = '45678901234';

-- UPDATE 5: Incrementar contador de mandatos após recondução
UPDATE MANDATO
SET quantidade_mandatos = quantidade_mandatos + 1,
    data_fim_mandato_prevista = data_fim_mandato_prevista + INTERVAL '3 years'
WHERE id_pessoa = 5
  AND id_cargo = 5
  AND data_fim_mandato_efetiva IS NULL;

-- DELETE 1: Remover evento de pleito duplicado ou registrado incorretamente
DELETE FROM EVENTO_PLEITO
WHERE id_evento = 16
  AND tipo_evento = 'Protocolo'
  AND data_evento > CURRENT_DATE;

-- DELETE 2: Remover indicação de pleito cancelado antes da conclusão
DELETE FROM INDICACAO_PLEITO_PESSOA
WHERE id_pleito = 7
  AND id_pessoa = 11
  AND papel_no_pleito = 'Indicado';

-- DELETE 3: Excluir pessoa que foi cadastrada por engano (sem mandatos ou pleitos)
DELETE FROM PESSOA
WHERE cpf = '99999999999'
  AND id_pessoa NOT IN (SELECT id_pessoa FROM MANDATO)
  AND id_pessoa NOT IN (SELECT id_pessoa FROM INDICACAO_PLEITO_PESSOA);

-- DELETE 4: Remover pleito arquivado há mais de 5 anos (limpeza de dados históricos)
DELETE FROM PLEITO
WHERE situacao_pleito = 'Arquivado'
  AND data_protocolo_orgao_regulador < CURRENT_DATE - INTERVAL '5 years';

-- DELETE 5: Excluir cargo extinto que não possui mandatos associados
DELETE FROM CARGO_ESTATUTARIO
WHERE situacao_cargo = 'Extinto'
  AND id_cargo NOT IN (SELECT id_cargo FROM MANDATO);

-- DELETE 6: Remover empresa do grupo que foi vendida/encerrada (CASCADE remove dependências)
DELETE FROM EMPRESA
WHERE id_empresa = 5
  AND tipo_empresa = 'Consórcio'
  AND nome_empresa = 'Cerrado Consórcio';