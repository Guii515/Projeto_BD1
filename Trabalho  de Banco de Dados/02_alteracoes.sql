
-- Descricao: Alteracoes estruturais executadas uma unica vez apos 01_estrutura.sql.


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


/*
\d cliente 
                                             Tabela "public.cliente"
    Coluna     |          Tipo          | OrdenaþÒo | Pode ser nulo |                   PadrÒo
---------------+------------------------+-----------+---------------+---------------------------------------------
 id_cliente    | integer                |           | not null      | nextval('cliente_id_cliente_seq'::regclass)
 nome          | character varying(120) |           | not null      |
 tipo_pessoa   | character(2)           |           | not null      |
 documento     | character varying(18)  |           | not null      |
 telefone      | character varying(20)  |           | not null      |
 email         | character varying(120) |           |               |
 cidade        | character varying(80)  |           | not null      |
 data_cadastro | date                   |           | not null      | CURRENT_DATE



\d equipamento

                                                 Tabela "public.equipamento"
      Coluna       |          Tipo          | OrdenaþÒo | Pode ser nulo |                       PadrÒo                  
-------------------+------------------------+-----------+---------------+-----------------------------------------------------
 id_equipamento    | integer                |           | not null      | nextval('equipamento_id_equipamento_seq'::regclass)
 codigo_patrimonio | character varying(20)  |           | not null      |
 nome              | character varying(100) |           | not null      |
 marca             | character varying(60)  |           | not null      |
 valor_diaria      | numeric(10,2)          |           | not null      |
 status            | character varying(20)  |           | not null      | 'DISPONIVEL'::character varying
 data_aquisicao    | date                   |           | not null      |
 id_categoria      | integer                |           | not null      |
 valor_caucao      | numeric(10,2)          |           | not null      | 0.00




\d locacao
                                               Tabela "public.locacao"
     Coluna      |          Tipo          | OrdenaþÒo | Pode ser nulo |                   PadrÒo
-----------------+------------------------+-----------+---------------+---------------------------------------------
 id_locacao      | integer                |           | not null      | nextval('locacao_id_locacao_seq'::regclass)
 id_cliente      | integer                |           | not null      |
 data_retirada   | date                   |           | not null      |
 status          | character varying(20)  |           | not null      | 'ABERTA'::character varying
 forma_pagamento | character varying(20)  |           | not null      |
 observacao      | character varying(250) |           |               |



\d item_locacao

                             Tabela "public.item_locacao"
         Coluna          |         Tipo          | OrdenaþÒo | Pode ser nulo | PadrÒo
-------------------------+-----------------------+-----------+---------------+--------
 id_locacao              | integer               |           | not null      |
 id_equipamento          | integer               |           | not null      |
 valor_diaria_cobrado    | numeric(10,2)         |           | not null      |
 data_devolucao_prevista | date                  |           | not null      |
 data_devolucao_efetiva  | date                  |           |               |
 estado_devolucao        | character varying(20) |           |               |


\d categoria

                                              Tabela "public.categoria"
    Coluna    |          Tipo          | OrdenaþÒo | Pode ser nulo |                     PadrÒo
--------------+------------------------+-----------+---------------+-------------------------------------------------
 id_categoria | integer                |           | not null      | nextval('categoria_id_categoria_seq'::regclass)
 nome         | character varying(60)  |           | not null      |
 descricao    | character varying(200) |           |               |
*/

