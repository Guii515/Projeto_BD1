-- ============================================================================
-- Projeto Final - Banco de Dados I
-- Arquivo: 02_alteracoes.sql
-- Descricao: Alteracoes estruturais executadas uma unica vez apos 01_estrutura.sql.
-- ============================================================================

-- 1) Adicionar coluna valor_caucao na tabela equipamento com valor padrao e validacao
ALTER TABLE equipamento
    ADD COLUMN valor_caucao NUMERIC(10, 2) NOT NULL DEFAULT 0.00;

ALTER TABLE equipamento
    ADD CONSTRAINT chk_equipamento_valor_caucao
    CHECK (valor_caucao >= 0);

-- 2) Ampliar o tamanho da coluna telefone na tabela cliente para suportar formatacao completa
ALTER TABLE cliente
    ALTER COLUMN telefone TYPE VARCHAR(20);

-- 3) Adicionar restricao CHECK para impedir diaria cobrada menor ou igual a zero em item_locacao
ALTER TABLE item_locacao
    ADD CONSTRAINT chk_item_valor_diaria_cobrado
    CHECK (valor_diaria_cobrado > 0);
