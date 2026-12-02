-- Descricao: 12 consultas DQL executadas sobre o estado de referencia
--            (logo apos a execucao de 01_estrutura.sql, 02_alteracoes.sql
--            e 03_dados.sql).


-- Q01 (Atende P01) - Filtros com comparacao, AND e BETWEEN
-- Pergunta: Quais equipamentos estao disponiveis para locacao com valor de diaria entre R$ 60,00 e R$ 150,00?
SELECT
    codigo_patrimonio,
    nome,
    marca,
    valor_diaria,
    valor_caucao
FROM equipamento
WHERE status = 'DISPONIVEL'
  AND valor_diaria BETWEEN 60.00 AND 150.00
ORDER BY valor_diaria;

/*
 codigo_patrimonio |             nome              |   marca   | valor_diaria | valor_caucao
-------------------+-------------------------------+-----------+--------------+--------------
 EQ-002            | Vibrador de Imersao 25mm      | Menegotti |        60.00 |       150.00
 EQ-004            | Martelete Perfurador SDS Plus | Makita    |        75.00 |       200.00
 EQ-008            | Serra Cortadora de Piso       | Husqvarna |       135.00 |       400.00
(3 linhas)
*/

-- Q02 - Filtros com ILIKE e OR
-- Pergunta: Quais equipamentos cadastrados sao marteletes ou geradores?
SELECT
    codigo_patrimonio,
    nome,
    marca,
    valor_diaria,
    status
FROM equipamento
WHERE nome ILIKE '%martelete%'
   OR nome ILIKE '%gerador%'
ORDER BY nome;

/*
 codigo_patrimonio |             nome              |  marca  | valor_diaria |   status
-------------------+-------------------------------+---------+--------------+------------
 EQ-006            | Gerador a Diesel 7.0 kVA      | Buffalo |       240.00 | ALUGADO
 EQ-005            | Gerador a Gasolina 3.5 kVA    | Toyama  |       160.00 | DISPONIVEL
 EQ-004            | Martelete Perfurador SDS Plus | Makita  |        75.00 | DISPONIVEL
 EQ-003            | Martelete Rompedor 10kg       | Bosch   |       110.00 | ALUGADO
(4 linhas)
*/

-- Q03 (Atende P02) - Filtro com IN
-- Pergunta: Quais locacoes estao atualmente com status ABERTA ou ATRASADA?
SELECT
    id_locacao,
    id_cliente,
    data_retirada,
    status,
    forma_pagamento,
    observacao
FROM locacao
WHERE status IN ('ABERTA', 'ATRASADA')
ORDER BY data_retirada;

/*
 id_locacao | id_cliente | data_retirada |  status  | forma_pagamento |                 observacao
------------+------------+---------------+----------+-----------------+--------------------------------------------
          6 |          5 | 2026-10-28    | ATRASADA | BOLETO          | Obra industrial - solicitada prorrogacao
          7 |          2 | 2026-11-10    | ABERTA   | PIX             | Retirada no balcao
(2 linhas)
*/

-- Q04 - Filtro com IS NULL
-- Pergunta: Quais itens de locacao ainda nao possuem data de devolucao efetiva registrada?
SELECT
    id_locacao,
    id_equipamento,
    valor_diaria_cobrado,
    data_devolucao_prevista
FROM item_locacao
WHERE data_devolucao_efetiva IS NULL
ORDER BY data_devolucao_prevista;

/*
 id_locacao | id_equipamento | valor_diaria_cobrado | data_devolucao_prevista
------------+----------------+----------------------+-------------------------
          5 |              7 |                45.00 | 2026-10-16
          6 |              6 |               240.00 | 2026-11-03
          6 |              3 |               110.00 | 2026-11-03
          7 |              1 |                85.00 | 2026-11-20
(4 linhas)
*/

-- Q05 - ORDER BY e LIMIT
-- Pergunta: Quais sao os 5 equipamentos com maior valor de diaria na locadora?
SELECT
    codigo_patrimonio,
    nome,
    marca,
    valor_diaria,
    status
FROM equipamento
ORDER BY valor_diaria DESC, nome ASC
LIMIT 5;

/*
 codigo_patrimonio |              nome              |   marca   | valor_diaria |   status
-------------------+--------------------------------+-----------+--------------+------------
 EQ-006            | Gerador a Diesel 7.0 kVA       | Buffalo   |       240.00 | ALUGADO
 EQ-005            | Gerador a Gasolina 3.5 kVA     | Toyama    |       160.00 | DISPONIVEL
 EQ-009            | Compactador de Solo Tipo Sapo  | Menegotti |       150.00 | MANUTENCAO
 EQ-008            | Serra Cortadora de Piso        | Husqvarna |       135.00 | DISPONIVEL
 EQ-003            | Martelete Rompedor 10kg        | Bosch     |       110.00 | ALUGADO
(5 linhas)
*/

-- Q06 - INNER JOIN (2 tabelas)
-- Pergunta: Qual e a lista de equipamentos acompanhada do nome de sua respectiva categoria?
SELECT
    e.codigo_patrimonio,
    e.nome AS equipamento,
    c.nome AS categoria,
    e.valor_diaria,
    e.status
FROM equipamento e
INNER JOIN categoria c ON e.id_categoria = c.id_categoria
ORDER BY c.nome, e.nome;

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

-- Q07 (Atende P03) - INNER JOIN (4 tabelas)
-- Pergunta: Quais clientes estao com equipamentos pendentes de devolucao em locacoes ativas ou atrasadas?
SELECT
    l.id_locacao,
    l.status AS status_locacao,
    cl.nome AS cliente,
    cl.telefone,
    e.codigo_patrimonio,
    e.nome AS equipamento,
    l.data_retirada,
    il.data_devolucao_prevista
FROM item_locacao il
INNER JOIN locacao l ON il.id_locacao = l.id_locacao
INNER JOIN cliente cl ON l.id_cliente = cl.id_cliente
INNER JOIN equipamento e ON il.id_equipamento = e.id_equipamento
WHERE il.data_devolucao_efetiva IS NULL
  AND l.status IN ('ABERTA', 'ATRASADA')
ORDER BY il.data_devolucao_prevista;

/*
 id_locacao | status_locacao |             cliente              |    telefone     | codigo_patrimonio |        equipamento        | data_retirada | data_devolucao_prevista
------------+----------------+----------------------------------+-----------------+-------------------+---------------------------+---------------+-------------------------
          6 | ATRASADA       | Engenharia Ribeiro & Filhos Ltda | (18) 3631-7780  | EQ-006            | Gerador a Diesel 7.0 kVA  | 2026-10-28    | 2026-11-03
          6 | ATRASADA       | Engenharia Ribeiro & Filhos Ltda | (18) 3631-7780  | EQ-003            | Martelete Rompedor 10kg   | 2026-10-28    | 2026-11-03
          7 | ABERTA         | Carlos Eduardo Mendes            | (18) 99711-2201 | EQ-001            | Betoneira 400L Monofasica | 2026-11-10    | 2026-11-20
(3 linhas)
*/

-- Q08 (Atende P04) - LEFT JOIN com registros sem correspondencia
-- Pergunta: Quais clientes cadastrados possuem ou nao locacoes registradas no sistema?
SELECT
    cl.id_cliente,
    cl.nome AS cliente,
    cl.cidade,
    l.id_locacao,
    l.data_retirada,
    l.status AS status_locacao
FROM cliente cl
LEFT JOIN locacao l ON cl.id_cliente = l.id_cliente
ORDER BY cl.id_cliente, l.data_retirada;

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
*/

-- Q09 - Funcoes de agregacao (COUNT, AVG, MIN, MAX) com GROUP BY
-- Pergunta: Qual e a quantidade de equipamentos e o resumo de valores de diaria (media, minimo e maximo) por categoria?
SELECT
    c.nome AS categoria,
    COUNT(e.id_equipamento) AS qtd_equipamentos,
    ROUND(AVG(e.valor_diaria), 2) AS media_diaria,
    MIN(e.valor_diaria) AS menor_diaria,
    MAX(e.valor_diaria) AS maior_diaria
FROM categoria c
INNER JOIN equipamento e ON c.id_categoria = e.id_categoria
GROUP BY c.id_categoria, c.nome
ORDER BY media_diaria DESC;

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
*/

-- Q10 (Atende P05) - Funcoes de agregacao (COUNT, SUM) com GROUP BY
-- Pergunta: Quantos itens cada cliente ja devolveu em locacoes finalizadas e qual o valor total de diarias movimentado?
SELECT
    cl.nome AS cliente,
    COUNT(il.id_equipamento) AS total_itens_finalizados,
    SUM(GREATEST(il.data_devolucao_efetiva - l.data_retirada, 1) * il.valor_diaria_cobrado) AS valor_total_diarias
FROM cliente cl
INNER JOIN locacao l ON cl.id_cliente = l.id_cliente
INNER JOIN item_locacao il ON l.id_locacao = il.id_locacao
WHERE l.status = 'FINALIZADA'
  AND il.data_devolucao_efetiva IS NOT NULL
GROUP BY cl.id_cliente, cl.nome
ORDER BY valor_total_diarias DESC;

/*
           cliente            | total_itens_finalizados | valor_total_diarias
------------------------------+-------------------------+---------------------
 Construtora Vale Verde Ltda  |                       5 |             1740.00
 Obras e Reformas Noroeste ME |                       2 |             1340.00
 Carlos Eduardo Mendes        |                       2 |              480.00
 Marcos Vinicius Pereira      |                       1 |              480.00
(4 linhas)
*/

-- Q11 (Atende P06) - GROUP BY com HAVING
-- Pergunta: Quais clientes ja alugaram 3 ou mais itens no historico (desconsiderando locacoes canceladas)?
SELECT
    cl.nome AS cliente,
    cl.tipo_pessoa,
    COUNT(il.id_equipamento) AS total_itens_alugados
FROM cliente cl
INNER JOIN locacao l ON cl.id_cliente = l.id_cliente
INNER JOIN item_locacao il ON l.id_locacao = il.id_locacao
WHERE l.status <> 'CANCELADA'
GROUP BY cl.id_cliente, cl.nome, cl.tipo_pessoa
HAVING COUNT(il.id_equipamento) >= 3
ORDER BY total_itens_alugados DESC, cl.nome;

/*
           cliente           | tipo_pessoa | total_itens_alugados
-----------------------------+-------------+----------------------
 Construtora Vale Verde Ltda | PJ          |                    5
 Carlos Eduardo Mendes       | PF          |                    3
(2 linhas)
*/

-- Q12 - Consulta elaborada com subconsulta escalar
-- Pergunta: Quais equipamentos possuem valor de diaria acima da media geral da locadora?
SELECT
    e.codigo_patrimonio,
    e.nome AS equipamento,
    c.nome AS categoria,
    e.valor_diaria,
    ROUND(e.valor_diaria - (SELECT AVG(valor_diaria) FROM equipamento), 2) AS diferenca_acima_media
FROM equipamento e
INNER JOIN categoria c ON e.id_categoria = c.id_categoria
WHERE e.valor_diaria > (SELECT AVG(valor_diaria) FROM equipamento)
ORDER BY e.valor_diaria DESC;

/*
 codigo_patrimonio |          equipamento          |     categoria      | valor_diaria | diferenca_acima_media
-------------------+-------------------------------+--------------------+--------------+-----------------------
 EQ-006            | Gerador a Diesel 7.0 kVA      | Energia            |       240.00 |                127.00
 EQ-005            | Gerador a Gasolina 3.5 kVA    | Energia            |       160.00 |                 47.00
 EQ-009            | Compactador de Solo Tipo Sapo | Compactacao        |       150.00 |                 37.00
 EQ-008            | Serra Cortadora de Piso       | Corte e Acabamento |       135.00 |                 22.00
(4 linhas)
*/
