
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
 codigo_patrimonio |             nome              |   marca   | valor_diaria | valor_caucao
-------------------+-------------------------------+-----------+--------------+--------------
 EQ-002            | Vibrador de Imersao 25mm      | Menegotti |        60.00 |       150.00
 EQ-004            | Martelete Perfurador SDS Plus | Makita    |        75.00 |       200.00
 EQ-008            | Serra Cortadora de Piso       | Husqvarna |       135.00 |       400.00
(3 linhas)

*/

-- Conferencia DEPOIS (UPDATE 1)
SELECT l.id_locacao, l.status AS status_locacao, il.id_equipamento,
       il.data_devolucao_efetiva, il.estado_devolucao, e.status AS status_equipamento
FROM locacao l
INNER JOIN item_locacao il ON l.id_locacao = il.id_locacao
INNER JOIN equipamento e ON il.id_equipamento = e.id_equipamento
WHERE l.id_locacao = 7 AND il.id_equipamento = 1;

/*
codigo_patrimonio |             nome              |  marca  | valor_diaria |   status
-------------------+-------------------------------+---------+--------------+------------
 EQ-006            | Gerador a Diesel 7.0 kVA      | Buffalo |       240.00 | ALUGADO
 EQ-005            | Gerador a Gasolina 3.5 kVA    | Toyama  |       160.00 | DISPONIVEL
 EQ-004            | Martelete Perfurador SDS Plus | Makita  |        75.00 | DISPONIVEL
 EQ-003            | Martelete Rompedor 10kg       | Bosch   |       110.00 | ALUGADO
(4 linhas)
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
id_locacao | id_cliente | data_retirada |  status  | forma_pagamento |                observacao
------------+------------+---------------+----------+-----------------+------------------------------------------
          6 |          5 | 2026-10-28    | ATRASADA | BOLETO          | Obra industrial - solicitada prorrogacao
          7 |          2 | 2026-11-10    | ABERTA   | PIX             | Retirada no balcao
(2 linhas)
*/

UPDATE equipamento
SET status = 'MANUTENCAO'
WHERE id_categoria IN (1, 2)
  AND data_aquisicao < '2024-06-01'
  AND status = 'DISPONIVEL';

-- Conferencia DEPOIS (UPDATE 2)
SELECT id_equipamento, codigo_patrimonio, nome, data_aquisicao, status
FROM equipamento
WHERE id_categoria IN (1, 2)
  AND data_aquisicao < '2024-06-01';
/*
id_locacao | id_equipamento | valor_diaria_cobrado | data_devolucao_prevista
------------+----------------+----------------------+-------------------------
          5 |              7 |                45.00 | 2026-10-16
          6 |              6 |               240.00 | 2026-11-03
          6 |              3 |               110.00 | 2026-11-03
          7 |              1 |                85.00 | 2026-11-20
(4 linhas)
*/

-- UPDATE 3: Alteracao com expressao/calculo
-- Objetivo: Reajustar em 10% o valor da diaria dos equipamentos da categoria Energia (id_categoria = 3)
--           e recalcular o valor de caucao para o equivalente a 3 diarias.

-- Conferencia ANTES (UPDATE 3)
SELECT id_equipamento, codigo_patrimonio, nome, valor_diaria, valor_caucao
FROM equipamento
WHERE id_categoria = 3;
/*
codigo_patrimonio |             nome              |   marca   | valor_diaria |   status
-------------------+-------------------------------+-----------+--------------+------------
 EQ-006            | Gerador a Diesel 7.0 kVA      | Buffalo   |       240.00 | ALUGADO
 EQ-005            | Gerador a Gasolina 3.5 kVA    | Toyama    |       160.00 | DISPONIVEL
 EQ-009            | Compactador de Solo Tipo Sapo | Menegotti |       150.00 | MANUTENCAO
 EQ-008            | Serra Cortadora de Piso       | Husqvarna |       135.00 | DISPONIVEL
 EQ-003            | Martelete Rompedor 10kg       | Bosch     |       110.00 | ALUGADO
(5 linhas)
*/

UPDATE equipamento
SET valor_diaria = ROUND(valor_diaria * 1.10, 2),
    valor_caucao = ROUND((valor_diaria * 1.10) * 3, 2)
WHERE id_categoria = 3;

-- Conferencia DEPOIS (UPDATE 3)
SELECT id_equipamento, codigo_patrimonio, nome, valor_diaria, valor_caucao
FROM equipamento
WHERE id_categoria = 3;
/*
codigo_patrimonio |            equipamento            |     categoria      | valor_diaria |   status
-------------------+-----------------------------------+--------------------+--------------+------------
 EQ-007            | Torre de Andaime Tubular 4m       | Acesso e Altura    |        45.00 | DISPONIVEL
 EQ-009            | Compactador de Solo Tipo Sapo     | Compactacao        |       150.00 | MANUTENCAO
 EQ-001            | Betoneira 400L Monofasica         | Concretagem        |        85.00 | ALUGADO
 EQ-002            | Vibrador de Imersao 25mm          | Concretagem        |        60.00 | DISPONIVEL
 EQ-010            | Lixadeira de Parede com Aspiracao | Corte e Acabamento |        70.00 | INATIVO
 EQ-008            | Serra Cortadora de Piso           | Corte e Acabamento |       135.00 | DISPONIVEL
 EQ-004            | Martelete Perfurador SDS Plus     | Demolicao          |        75.00 | DISPONIVEL
 EQ-003            | Martelete Rompedor 10kg           | Demolicao          |       110.00 | ALUGADO
 EQ-006            | Gerador a Diesel 7.0 kVA          | Energia            |       240.00 | ALUGADO
 EQ-005            | Gerador a Gasolina 3.5 kVA        | Energia            |       160.00 | DISPONIVEL
(10 linhas)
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
 id_locacao | status_locacao |             cliente              |    telefone     | codigo_patrimonio |        equipamento        | data_retirada | data_devolucao_prevista
------------+----------------+----------------------------------+-----------------+-------------------+---------------------------+---------------+-------------------------
          6 | ATRASADA       | Engenharia Ribeiro & Filhos Ltda | (18) 3631-7780  | EQ-006            | Gerador a Diesel 7.0 kVA  | 2026-10-28    | 2026-11-03
          6 | ATRASADA       | Engenharia Ribeiro & Filhos Ltda | (18) 3631-7780  | EQ-003            | Martelete Rompedor 10kg   | 2026-10-28    | 2026-11-03
          7 | ABERTA         | Carlos Eduardo Mendes            | (18) 99711-2201 | EQ-001            | Betoneira 400L Monofasica | 2026-11-10    | 2026-11-20
(3 linhas)

id_locacao | id_cliente |  status
------------+------------+-----------
          5 |          4 | CANCELADA
(1 linha)
*/

SELECT id_locacao, id_equipamento, valor_diaria_cobrado FROM item_locacao WHERE id_locacao = 5;
/*
id_cliente |             cliente              |  cidade   | id_locacao | data_retirada | status_locacao
------------+----------------------------------+-----------+------------+---------------+----------------
          1 | Construtora Vale Verde Ltda      | Birigui   |          1 | 2026-09-02    | FINALIZADA
          1 | Construtora Vale Verde Ltda      | Birigui   |          4 | 2026-10-05    | FINALIZADA
          2 | Carlos Eduardo Mendes            | Birigui   |          2 | 2026-09-10    | FINALIZADA
          2 | Carlos Eduardo Mendes            | Birigui   |          7 | 2026-11-10    | ABERTA
          3 | Obras e Reformas Noroeste ME     | Aracatuba |          3 | 2026-09-18    | FINALIZADA
          4 | Juliana Aparecida Rocha          | Birigui   |          5 | 2026-10-14    | CANCELADA
          5 | Engenharia Ribeiro & Filhos Ltda | Aracatuba |          6 | 2026-10-28    | ATRASADA
          6 | Marcos Vinicius Pereira          | Penapolis |          8 | 2026-11-12    | FINALIZADA
          7 | Fernanda Cristina Costa          | Birigui   |            |               |
(9 linhas)

d_locacao | id_equipamento | valor_diaria_cobrado
------------+----------------+----------------------
          5 |              7 |                45.00
(1 linha)
*/

DELETE FROM locacao
WHERE id_locacao = 5
  AND status = 'CANCELADA';

-- Conferencia DEPOIS (DELETE 1)
SELECT id_locacao, id_cliente, status FROM locacao WHERE id_locacao = 5;
/*
categoria      | qtd_equipamentos | media_diaria | menor_diaria | maior_diaria
--------------------+------------------+--------------+--------------+--------------
 Energia            |                2 |       200.00 |       160.00 |       240.00
 Compactacao        |                1 |       150.00 |       150.00 |       150.00
 Corte e Acabamento |                2 |       102.50 |        70.00 |       135.00
 Demolicao          |                2 |        92.50 |        75.00 |       110.00
 Concretagem        |                2 |        72.50 |        60.00 |        85.00
 Acesso e Altura    |                1 |        45.00 |        45.00 |        45.00
(6 linhas)

 id_locacao | id_cliente | status
------------+------------+--------
(0 linha)
*/

SELECT id_locacao, id_equipamento, valor_diaria_cobrado FROM item_locacao WHERE id_locacao = 5;

/*
cliente            | total_itens_finalizados | valor_total_diarias
------------------------------+-------------------------+---------------------
 Construtora Vale Verde Ltda  |                       5 |             1740.00
 Obras e Reformas Noroeste ME |                       2 |             1340.00
 Carlos Eduardo Mendes        |                       2 |              480.00
 Marcos Vinicius Pereira      |                       1 |              480.00
(4 linhas)

SELECT id_locacao, id_equipamento, valor_diaria_cobrado FROM item_locacao WHERE id_locacao = 5;
 id_locacao | id_equipamento | valor_diaria_cobrado
------------+----------------+----------------------
(0 linha)
*/


-- DELETE 2: Exclusao de equipamento inativo sem historico de locacoes
-- Objetivo: Remover do cadastro o equipamento inativo EQ-010 (id_equipamento = 10),
--           que nunca participou de nenhuma locacao.

-- Conferencia ANTES (DELETE 2)
SELECT id_equipamento, codigo_patrimonio, nome, status

       
       /*
 cliente           | tipo_pessoa | total_itens_alugados
-----------------------------+-------------+----------------------
 Construtora Vale Verde Ltda | PJ          |                    5
 Carlos Eduardo Mendes       | PF          |                    3
(2 linhas)
*/
       
FROM equipamento
WHERE codigo_patrimonio = 'EQ-010';

DELETE FROM equipamento

/*
id_equipamento | codigo_patrimonio |               nome                | status
----------------+-------------------+-----------------------------------+---------
             10 | EQ-010            | Lixadeira de Parede com Aspiracao | INATIVO
(1 linha)
       
       id_equipamento | codigo_patrimonio | nome | status
----------------+-------------------+------+--------
(0 linha)
*/

WHERE codigo_patrimonio = 'EQ-010'
  AND status = 'INATIVO';

-- Conferencia DEPOIS (DELETE 2)
SELECT id_equipamento, codigo_patrimonio, nome, status
       /*
codigo_patrimonio |          equipamento          |     categoria      | valor_diaria | diferenca_acima_media
-------------------+-------------------------------+--------------------+--------------+-----------------------
 EQ-006            | Gerador a Diesel 7.0 kVA      | Energia            |       240.00 |                127.00
 EQ-005            | Gerador a Gasolina 3.5 kVA    | Energia            |       160.00 |                 47.00
 EQ-009            | Compactador de Solo Tipo Sapo | Compactacao        |       150.00 |                 37.00
 EQ-008            | Serra Cortadora de Piso       | Corte e Acabamento |       135.00 |                 22.00
(4 linhas)
*/
       
FROM equipamento
WHERE codigo_patrimonio = 'EQ-010';


-- DELETE 3: Exclusao de cliente sem locacoes vinculadas
-- Objetivo: Remover o cadastro da cliente Fernanda Cristina Costa (id_cliente = 7),
--           que nao possui locacoes associadas.

-- Conferencia ANTES (DELETE 3)
SELECT id_cliente, nome, documento
       /*
id_locacao | status_locacao | id_equipamento | data_devolucao_efetiva | estado_devolucao | status_equipamento
------------+----------------+----------------+------------------------+------------------+--------------------
          7 | ABERTA         |              1 |                        |                  | ALUGADO
(1 linha)
*/
/*
       id_cliente |          nome           |   documento
------------+-------------------------+----------------
          7 | Fernanda Cristina Costa | 444.555.666-04
(1 linha)
       */
       
FROM cliente
WHERE id_cliente = 7;

DELETE FROM cliente
WHERE id_cliente = 7;

/*

id_cliente | nome | documento
------------+------+-----------
(0 linha)
*/
-- Conferencia DEPOIS (DELETE 3)
SELECT id_cliente, nome, documento

       */
       id_locacao | status_locacao | id_equipamento | data_devolucao_efetiva | estado_devolucao | status_equipamento
------------+----------------+----------------+------------------------+------------------+--------------------
          7 | FINALIZADA     |              1 | 2026-11-18             | BOM              | DISPONIVEL
(1 linha)
       */
       
FROM cliente
WHERE id_cliente = 7;
