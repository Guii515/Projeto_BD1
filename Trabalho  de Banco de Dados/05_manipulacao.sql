-- Descricao: Operacoes de atualizacao (UPDATE) e exclusao (DELETE),
--            sempre acompanhadas de consultas de conferencia antes e depois.
-- UPDATE 1: Alteracao individual
-- Objetivo: Registrar a devolucao efetiva do equipamento 1 (Betoneira 400L)
--           na locacao 7 e atualizar o status da locacao e do equipamento.

-- Conferencia ANTES (UPDATE 1)
SELECT l.id_locacao, l.status AS status_locacao, il.id_equipamento,
       il.data_devolucao_efetiva, il.estado_devolucao, e.status AS status_equipamento
FROM locacao l
INNER JOIN item_locacao il ON l.id_locacao = il.id_locacao
INNER JOIN equipamento e ON il.id_equipamento = e.id_equipamento
WHERE l.id_locacao = 7 AND il.id_equipamento = 1;

/*
 id_locacao | status_locacao | id_equipamento | data_devolucao_efetiva | estado_devolucao | status_equipamento
------------+----------------+----------------+------------------------+------------------+--------------------
          7 | ABERTA         |              1 |                        |                  | ALUGADO
(1 linha)
*/

UPDATE item_locacao
SET data_devolucao_efetiva = '2026-11-18',
    estado_devolucao = 'BOM'
WHERE id_locacao = 7
  AND id_equipamento = 1;

UPDATE locacao
SET status = 'FINALIZADA'
WHERE id_locacao = 7;

UPDATE equipamento
SET status = 'DISPONIVEL'
WHERE id_equipamento = 1;

/*
UPDATE 1
UPDATE 1
UPDATE 1
*/

-- Conferencia DEPOIS (UPDATE 1)
SELECT l.id_locacao, l.status AS status_locacao, il.id_equipamento,
       il.data_devolucao_efetiva, il.estado_devolucao, e.status AS status_equipamento
FROM locacao l
INNER JOIN item_locacao il ON l.id_locacao = il.id_locacao
INNER JOIN equipamento e ON il.id_equipamento = e.id_equipamento
WHERE l.id_locacao = 7 AND il.id_equipamento = 1;

/*
 id_locacao | status_locacao | id_equipamento | data_devolucao_efetiva | estado_devolucao | status_equipamento
------------+----------------+----------------+------------------------+------------------+--------------------
          7 | FINALIZADA     |              1 | 2026-11-18             | BOM              | DISPONIVEL
(1 linha)
*/


-- UPDATE 2: Alteracao de varios registros por condicao
-- Objetivo: Atualizar o status de equipamentos da categoria Concretagem (id_categoria = 1)
--           ou Demolicao (id_categoria = 2) adquiridos antes de 2024-06-01 para revisao preventiva (MANUTENCAO),
--           desde que estejam disponiveis.

-- Conferencia ANTES (UPDATE 2)
SELECT id_equipamento, codigo_patrimonio, nome, data_aquisicao, status
FROM equipamento
WHERE id_categoria IN (1, 2)
  AND data_aquisicao < '2024-06-01'
  AND status = 'DISPONIVEL';

/*
 id_equipamento | codigo_patrimonio |           nome            | data_aquisicao |   status
----------------+-------------------+---------------------------+----------------+------------
              1 | EQ-001            | Betoneira 400L Monofasica | 2024-03-10     | DISPONIVEL
              2 | EQ-002            | Vibrador de Imersao 25mm  | 2024-05-22     | DISPONIVEL
(2 linhas)
*/

UPDATE equipamento
SET status = 'MANUTENCAO'
WHERE id_categoria IN (1, 2)
  AND data_aquisicao < '2024-06-01'
  AND status = 'DISPONIVEL';

/*
UPDATE 2
*/

-- Conferencia DEPOIS (UPDATE 2)
SELECT id_equipamento, codigo_patrimonio, nome, data_aquisicao, status
FROM equipamento
WHERE id_categoria IN (1, 2)
  AND data_aquisicao < '2024-06-01';

/*
 id_equipamento | codigo_patrimonio |           nome            | data_aquisicao |   status
----------------+-------------------+---------------------------+----------------+------------
              1 | EQ-001            | Betoneira 400L Monofasica | 2024-03-10     | MANUTENCAO
              2 | EQ-002            | Vibrador de Imersao 25mm  | 2024-05-22     | MANUTENCAO
(2 linhas)
*/


-- UPDATE 3: Alteracao com expressao/calculo
-- Objetivo: Reajustar em 10% o valor da diaria dos equipamentos da categoria Energia (id_categoria = 3)
--           e recalcular o valor de caucao para o equivalente a 3 diarias.

-- Conferencia ANTES (UPDATE 3)
SELECT id_equipamento, codigo_patrimonio, nome, valor_diaria, valor_caucao
FROM equipamento
WHERE id_categoria = 3;

/*
 id_equipamento | codigo_patrimonio |            nome            | valor_diaria | valor_caucao
----------------+-------------------+----------------------------+--------------+--------------
              5 | EQ-005            | Gerador a Gasolina 3.5 kVA |       160.00 |       500.00
              6 | EQ-006            | Gerador a Diesel 7.0 kVA   |       240.00 |       700.00
(2 linhas)
*/

UPDATE equipamento
SET valor_diaria = ROUND(valor_diaria * 1.10, 2),
    valor_caucao = ROUND((valor_diaria * 1.10) * 3, 2)
WHERE id_categoria = 3;

/*
UPDATE 2
*/

-- Conferencia DEPOIS (UPDATE 3)
SELECT id_equipamento, codigo_patrimonio, nome, valor_diaria, valor_caucao
FROM equipamento
WHERE id_categoria = 3;

/*
 id_equipamento | codigo_patrimonio |            nome            | valor_diaria | valor_caucao
----------------+-------------------+----------------------------+--------------+--------------
              5 | EQ-005            | Gerador a Gasolina 3.5 kVA |       176.00 |       528.00
              6 | EQ-006            | Gerador a Diesel 7.0 kVA   |       264.00 |       792.00
(2 linhas)
*/


-- ============================================================================
-- OPERACOES DE DELETE
-- ============================================================================

-- DELETE 1: Exclusao demonstrando tratamento de dependencias (ON DELETE CASCADE)
-- Objetivo: Excluir a locacao cancelada (id_locacao = 5) e verificar que os registros
--           vinculados em item_locacao sao removidos automaticamente pela cascata.

-- Conferencia ANTES (DELETE 1)
SELECT id_locacao, id_cliente, status FROM locacao WHERE id_locacao = 5;

/*
 id_locacao | id_cliente |  status
------------+------------+-----------
          5 |          4 | CANCELADA
(1 linha)
*/

SELECT id_locacao, id_equipamento, valor_diaria_cobrado FROM item_locacao WHERE id_locacao = 5;

/*
 id_locacao | id_equipamento | valor_diaria_cobrado
------------+----------------+----------------------
          5 |              7 |                45.00
(1 linha)
*/

DELETE FROM locacao
WHERE id_locacao = 5
  AND status = 'CANCELADA';

/*
DELETE 1
*/

-- Conferencia DEPOIS (DELETE 1)
SELECT id_locacao, id_cliente, status FROM locacao WHERE id_locacao = 5;

/*
 id_locacao | id_cliente | status
------------+------------+--------
(0 linha)
*/

SELECT id_locacao, id_equipamento, valor_diaria_cobrado FROM item_locacao WHERE id_locacao = 5;

/*
 id_locacao | id_equipamento | valor_diaria_cobrado
------------+----------------+----------------------
(0 linha)
*/


-- DELETE 2: Exclusao de equipamento inativo sem historico de locacoes
-- Objetivo: Remover do cadastro o equipamento inativo EQ-010 (id_equipamento = 10),
--           que nunca participou de nenhuma locacao.

-- Conferencia ANTES (DELETE 2)
SELECT id_equipamento, codigo_patrimonio, nome, status
FROM equipamento
WHERE codigo_patrimonio = 'EQ-010';

/*
 id_equipamento | codigo_patrimonio |               nome                | status
----------------+-------------------+-----------------------------------+---------
             10 | EQ-010            | Lixadeira de Parede com Aspiracao | INATIVO
(1 linha)
*/

DELETE FROM equipamento
WHERE codigo_patrimonio = 'EQ-010'
  AND status = 'INATIVO';

/*
DELETE 1
*/

-- Conferencia DEPOIS (DELETE 2)
SELECT id_equipamento, codigo_patrimonio, nome, status
FROM equipamento
WHERE codigo_patrimonio = 'EQ-010';

/*
 id_equipamento | codigo_patrimonio | nome | status
----------------+-------------------+------+--------
(0 linha)
*/


-- DELETE 3: Exclusao de cliente sem locacoes vinculadas
-- Objetivo: Remover o cadastro da cliente Fernanda Cristina Costa (id_cliente = 7),
--           que nao possui locacoes associadas.

-- Conferencia ANTES (DELETE 3)
SELECT id_cliente, nome, documento
FROM cliente
WHERE id_cliente = 7;

/*
 id_cliente |          nome           |   documento
------------+-------------------------+----------------
          7 | Fernanda Cristina Costa | 444.555.666-04
(1 linha)
*/

DELETE FROM cliente
WHERE id_cliente = 7;

/*
DELETE 1
*/

-- Conferencia DEPOIS (DELETE 3)
SELECT id_cliente, nome, documento
FROM cliente
WHERE id_cliente = 7;

/*
 id_cliente | nome | documento
------------+------+-----------
(0 linha)
*/
