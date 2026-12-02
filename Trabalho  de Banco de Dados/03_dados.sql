
-- Descricao: Carga inicial de dados ficticios (estado de referencia para DQL).


-- Categorias (6 registros)
INSERT INTO categoria (nome, descricao) VALUES
('Concretagem', 'Equipamentos para mistura, vibracao e acabamento de concreto'),
('Demolicao', 'Marteletes e rompedores eletricos para quebra de alvenaria e concreto'),
('Energia', 'Geradores portateis e transformadores para obras sem rede eletrica'),
('Acesso e Altura', 'Andaimes tubulares, escadas extensivas e plataformas'),
('Corte e Acabamento', 'Serras circulares, cortadoras de piso e lixadeiras'),
('Compactacao', 'Compactadores de solo tipo sapo e placas vibratorias');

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
*/

-- Equipamentos (10 registros)
-- Nota: EQ-009 (status MANUTENCAO) e EQ-010 (status INATIVO) nao possuem locacoes na carga inicial.
INSERT INTO equipamento (codigo_patrimonio, nome, marca, valor_diaria, valor_caucao, status, data_aquisicao, id_categoria) VALUES
('EQ-001', 'Betoneira 400L Monofasica', 'CSM', 85.00, 250.00, 'ALUGADO', '2024-03-10', 1),
('EQ-002', 'Vibrador de Imersao 25mm', 'Menegotti', 60.00, 150.00, 'DISPONIVEL', '2024-05-22', 1),
('EQ-003', 'Martelete Rompedor 10kg', 'Bosch', 110.00, 300.00, 'ALUGADO', '2024-07-15', 2),
('EQ-004', 'Martelete Perfurador SDS Plus', 'Makita', 75.00, 200.00, 'DISPONIVEL', '2025-01-12', 2),
('EQ-005', 'Gerador a Gasolina 3.5 kVA', 'Toyama', 160.00, 500.00, 'DISPONIVEL', '2024-09-04', 3),
('EQ-006', 'Gerador a Diesel 7.0 kVA', 'Buffalo', 240.00, 700.00, 'ALUGADO', '2025-02-18', 3),
('EQ-007', 'Torre de Andaime Tubular 4m', 'Metalpama', 45.00, 120.00, 'DISPONIVEL', '2024-06-01', 4),
('EQ-008', 'Serra Cortadora de Piso', 'Husqvarna', 135.00, 400.00, 'DISPONIVEL', '2025-04-09', 5),
('EQ-009', 'Compactador de Solo Tipo Sapo', 'Menegotti', 150.00, 450.00, 'MANUTENCAO', '2024-11-20', 6),
('EQ-010', 'Lixadeira de Parede com Aspiracao', 'Vonder', 70.00, 180.00, 'INATIVO', '2023-08-14', 5);

/*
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
*/

-- Clientes (7 registros)
-- Nota: Cliente 7 (Fernanda Costa) ainda nao realizou locacoes (usado no LEFT JOIN).
INSERT INTO cliente (nome, tipo_pessoa, documento, telefone, email, cidade, data_cadastro) VALUES
('Construtora Vale Verde Ltda', 'PJ', '11.222.333/0001-01', '(18) 3642-1100', 'compras@valeverde.example', 'Birigui', '2025-01-15'),
('Carlos Eduardo Mendes', 'PF', '111.222.333-01', '(18) 99711-2201', 'carlos.mendes@example.com', 'Birigui', '2025-02-10'),
('Obras e Reformas Noroeste ME', 'PJ', '22.333.444/0001-02', '(18) 3621-4400', 'contato@noroesteobras.example', 'Aracatuba', '2025-03-05'),
('Juliana Aparecida Rocha', 'PF', '222.333.444-02', '(18) 99644-3312', 'juliana.rocha@example.com', 'Birigui', '2025-04-18'),
('Engenharia Ribeiro & Filhos Ltda', 'PJ', '33.444.555/0001-03', '(18) 3631-7780', 'obras@ribeirofilhos.example', 'Aracatuba', '2025-05-22'),
('Marcos Vinicius Pereira', 'PF', '333.444.555-03', '(18) 99123-8890', NULL, 'Penapolis', '2025-08-03'),
('Fernanda Cristina Costa', 'PF', '444.555.666-04', '(18) 99855-1020', 'fernanda.costa@example.com', 'Birigui', '2026-10-12');

/*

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

*/

-- Locacoes (8 registros)
INSERT INTO locacao (id_cliente, data_retirada, status, forma_pagamento, observacao) VALUES
(1, '2026-09-02', 'FINALIZADA', 'BOLETO', 'Obra residencial bairro Silvares'),
(2, '2026-09-10', 'FINALIZADA', 'PIX', 'Reforma de muro e calcada'),
(3, '2026-09-18', 'FINALIZADA', 'BOLETO', 'Manutencao em galpao comercial'),
(1, '2026-10-05', 'FINALIZADA', 'BOLETO', 'Concretagem de laje'),
(4, '2026-10-14', 'CANCELADA', 'CARTAO', 'Cliente cancelou por mudanca no cronograma'),
(5, '2026-10-28', 'ATRASADA', 'BOLETO', 'Obra industrial - solicitada prorrogacao'),
(2, '2026-11-10', 'ABERTA', 'PIX', 'Retirada no balcao'),
(6, '2026-11-12', 'FINALIZADA', 'DINHEIRO', 'Uso em chacara rural');

/*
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


*/

-- Itens de locacao (14 registros)
INSERT INTO item_locacao (id_locacao, id_equipamento, valor_diaria_cobrado, data_devolucao_prevista, data_devolucao_efetiva, estado_devolucao) VALUES
-- Locacao 1 (finalizada)
(1, 1, 80.00, '2026-09-07', '2026-09-07', 'BOM'),
(1, 2, 60.00, '2026-09-07', '2026-09-07', 'SUJO'),
(1, 7, 45.00, '2026-09-09', '2026-09-09', 'BOM'),
-- Locacao 2 (finalizada)
(2, 3, 110.00, '2026-09-13', '2026-09-13', 'BOM'),
(2, 4, 75.00, '2026-09-12', '2026-09-12', 'BOM'),
-- Locacao 3 (finalizada)
(3, 5, 160.00, '2026-09-22', '2026-09-23', 'BOM'),
(3, 8, 135.00, '2026-09-22', '2026-09-22', 'AVARIADO'),
-- Locacao 4 (finalizada)
(4, 1, 85.00, '2026-10-10', '2026-10-10', 'SUJO'),
(4, 2, 60.00, '2026-10-10', '2026-10-10', 'BOM'),
-- Locacao 5 (cancelada - mantem itens para demonstrar ON DELETE CASCADE em 05_manipulacao.sql)
(5, 7, 45.00, '2026-10-16', NULL, NULL),
-- Locacao 6 (atrasada - ainda sem devolucao efetiva)
(6, 6, 240.00, '2026-11-03', NULL, NULL),
(6, 3, 110.00, '2026-11-03', NULL, NULL),
-- Locacao 7 (aberta - ainda sem devolucao efetiva)
(7, 1, 85.00, '2026-11-20', NULL, NULL),
-- Locacao 8 (finalizada)
(8, 5, 160.00, '2026-11-15', '2026-11-15', 'BOM');

/*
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
