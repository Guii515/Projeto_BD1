-- ============================================================================
-- Projeto Final - Banco de Dados I
-- Arquivo: 99_limpeza.sql
-- Descricao: SCRIPT OPCIONAL E DESTRUTIVO - RESTRITO AO AMBIENTE DE TESTES.
--            Remove todas as tabelas do projeto em ordem inversa de dependencia
--            para permitir reconstruir a base do zero.
--            NAO faz parte da execucao padrao de entrega.
-- ============================================================================

DROP TABLE IF EXISTS item_locacao;
DROP TABLE IF EXISTS locacao;
DROP TABLE IF EXISTS equipamento;
DROP TABLE IF EXISTS cliente;
DROP TABLE IF EXISTS categoria;
