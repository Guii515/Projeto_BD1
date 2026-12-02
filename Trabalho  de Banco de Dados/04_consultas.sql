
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
SELECT * FROM categoria;
 id_categoria |        nome        |                               descricao
--------------+--------------------+-----------------------------------------------------------------------
            1 | Concretagem        | Equipamentos para mistura, vibracao e acabamento de concreto
            2 | Demolicao          | Marteletes e rompedores eletricos para quebra de alvenaria e concreto
            3 | Energia            | Geradores portateis e transformadores para obras sem rede eletrica
            4 | Acesso e Altura    | Andaimes tubulares, escadas extensivas e plataformas
            5 | Corte e Acabamento | Serras circulares, cortadoras de piso e lixadeiras
            6 | Compactacao        | Compactadores de solo tipo sapo e placas vibratorias
(6 linhas)


SELECT * FROM cliente;
 id_cliente |               nome               | tipo_pessoa |     documento      |    telefone     |             email             |  cidade   | data_cadastro
------------+----------------------------------+-------------+--------------------+-----------------+-------------------------------+-----------+---------------
          1 | Construtora Vale Verde Ltda      | PJ          | 11.222.333/0001-01 | (18) 3642-1100  | compras@valeverde.example     | Birigui   | 2025-01-15
          2 | Carlos Eduardo Mendes            | PF          | 111.222.333-01     | (18) 99711-2201 | carlos.mendes@example.com     | Birigui   | 2025-02-10
          3 | Obras e Reformas Noroeste ME     | PJ          | 22.333.444/0001-02 | (18) 3621-4400  | contato@noroesteobras.example | Aracatuba | 2025-03-05
          4 | Juliana Aparecida Rocha          | PF          | 222.333.444-02     | (18) 99644-3312 | juliana.rocha@example.com     | Birigui   | 2025-04-18
          5 | Engenharia Ribeiro & Filhos Ltda | PJ          | 33.444.555/0001-03 | (18) 3631-7780  | obras@ribeirofilhos.example   | Aracatuba | 2025-05-22
          6 | Marcos Vinicius Pereira          | PF          | 333.444.555-03     | (18) 99123-8890 |                               | Penapolis | 2025-08-03
          7 | Fernanda Cristina Costa          | PF          | 444.555.666-04     | (18) 99855-1020 | fernanda.costa@example.com    | Birigui   | 2026-10-12
(7 linhas)

SELECT * FROM equipamento;
 id_equipamento | codigo_patrimonio |               nome                |   marca   | valor_diaria |   status   | data_aquisicao | id_categoria | valor_caucao
----------------+-------------------+-----------------------------------+-----------+--------------+------------+----------------+--------------+--------------
              1 | EQ-001            | Betoneira 400L Monofasica         | CSM       |        85.00 | ALUGADO    | 2024-03-10     |            1 |       250.00
              2 | EQ-002            | Vibrador de Imersao 25mm          | Menegotti |        60.00 | DISPONIVEL | 2024-05-22     |            1 |       150.00
              3 | EQ-003            | Martelete Rompedor 10kg           | Bosch     |       110.00 | ALUGADO    | 2024-07-15     |            2 |       300.00
              4 | EQ-004            | Martelete Perfurador SDS Plus     | Makita    |        75.00 | DISPONIVEL | 2025-01-12     |            2 |       200.00
              5 | EQ-005            | Gerador a Gasolina 3.5 kVA        | Toyama    |       160.00 | DISPONIVEL | 2024-09-04     |            3 |       500.00
              6 | EQ-006            | Gerador a Diesel 7.0 kVA          | Buffalo   |       240.00 | ALUGADO    | 2025-02-18     |            3 |       700.00
              7 | EQ-007            | Torre de Andaime Tubular 4m       | Metalpama |        45.00 | DISPONIVEL | 2024-06-01     |            4 |       120.00
              8 | EQ-008            | Serra Cortadora de Piso           | Husqvarna |       135.00 | DISPONIVEL | 2025-04-09     |            5 |       400.00
              9 | EQ-009            | Compactador de Solo Tipo Sapo     | Menegotti |       150.00 | MANUTENCAO | 2024-11-20     |            6 |       450.00
             10 | EQ-010            | Lixadeira de Parede com Aspiracao | Vonder    |        70.00 | INATIVO    | 2023-08-14     |            5 |       180.00
(10 linhas)

SELECT * FROM locacao;
 id_locacao | id_cliente | data_retirada |   status   | forma_pagamento |                 observacao
------------+------------+---------------+------------+-----------------+--------------------------------------------
          1 |          1 | 2026-09-02    | FINALIZADA | BOLETO          | Obra residencial bairro Silvares
          2 |          2 | 2026-09-10    | FINALIZADA | PIX             | Reforma de muro e calcada
          3 |          3 | 2026-09-18    | FINALIZADA | BOLETO          | Manutencao em galpao comercial
          4 |          1 | 2026-10-05    | FINALIZADA | BOLETO          | Concretagem de laje
          5 |          4 | 2026-10-14    | CANCELADA  | CARTAO          | Cliente cancelou por mudanca no cronograma
          6 |          5 | 2026-10-28    | ATRASADA   | BOLETO          | Obra industrial - solicitada prorrogacao
          7 |          2 | 2026-11-10    | ABERTA     | PIX             | Retirada no balcao
          8 |          6 | 2026-11-12    | FINALIZADA | DINHEIRO        | Uso em chacara rural
(8 linhas)

SELECT * FROM item_locacao;
 id_locacao | id_equipamento | valor_diaria_cobrado | data_devolucao_prevista | data_devolucao_efetiva | estado_devolucao
------------+----------------+----------------------+-------------------------+------------------------+------------------
          1 |              1 |                80.00 | 2026-09-07              | 2026-09-07             | BOM
          1 |              2 |                60.00 | 2026-09-07              | 2026-09-07             | SUJO
          1 |              7 |                45.00 | 2026-09-09              | 2026-09-09             | BOM
          2 |              3 |               110.00 | 2026-09-13              | 2026-09-13             | BOM
          2 |              4 |                75.00 | 2026-09-12              | 2026-09-12             | BOM
          3 |              5 |               160.00 | 2026-09-22              | 2026-09-23             | BOM
          3 |              8 |               135.00 | 2026-09-22              | 2026-09-22             | AVARIADO
          4 |              1 |                85.00 | 2026-10-10              | 2026-10-10             | SUJO
          4 |              2 |                60.00 | 2026-10-10              | 2026-10-10             | BOM
          5 |              7 |                45.00 | 2026-10-16              |                        |
          6 |              6 |               240.00 | 2026-11-03              |                        |
          6 |              3 |               110.00 | 2026-11-03              |                        |
          7 |              1 |                85.00 | 2026-11-20              |                        |
          8 |              5 |               160.00 | 2026-11-15              | 2026-11-15             | BOM
(14 linhas)

*/

