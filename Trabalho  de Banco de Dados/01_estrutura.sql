
-- Descricao: Criacao das tabelas, chaves primarias, chaves estrangeiras e
--            restricoes iniciais do banco de dados.


CREATE TABLE categoria (
    id_categoria SERIAL PRIMARY KEY,
    nome VARCHAR(60) NOT NULL UNIQUE,
    descricao VARCHAR(200)
);

CREATE TABLE equipamento (
    id_equipamento SERIAL PRIMARY KEY,
    codigo_patrimonio VARCHAR(20) NOT NULL UNIQUE,
    nome VARCHAR(100) NOT NULL,
    marca VARCHAR(60) NOT NULL,
    valor_diaria NUMERIC(10, 2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'DISPONIVEL',
    data_aquisicao DATE NOT NULL,
    id_categoria INTEGER NOT NULL,
    CONSTRAINT fk_equipamento_categoria
        FOREIGN KEY (id_categoria)
        REFERENCES categoria (id_categoria)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT chk_equipamento_valor_diaria
        CHECK (valor_diaria > 0),
    CONSTRAINT chk_equipamento_status
        CHECK (status IN ('DISPONIVEL', 'ALUGADO', 'MANUTENCAO', 'INATIVO'))
);

CREATE TABLE cliente (
    id_cliente SERIAL PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    tipo_pessoa CHAR(2) NOT NULL,
    documento VARCHAR(18) NOT NULL UNIQUE,
    telefone VARCHAR(15) NOT NULL,
    email VARCHAR(120) UNIQUE,
    cidade VARCHAR(80) NOT NULL,
    data_cadastro DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT chk_cliente_tipo_pessoa
        CHECK (tipo_pessoa IN ('PF', 'PJ'))
);

CREATE TABLE locacao (
    id_locacao SERIAL PRIMARY KEY,
    id_cliente INTEGER NOT NULL,
    data_retirada DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'ABERTA',
    forma_pagamento VARCHAR(20) NOT NULL,
    observacao VARCHAR(250),
    CONSTRAINT fk_locacao_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente (id_cliente)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT chk_locacao_status
        CHECK (status IN ('ABERTA', 'FINALIZADA', 'ATRASADA', 'CANCELADA')),
    CONSTRAINT chk_locacao_forma_pagamento
        CHECK (forma_pagamento IN ('PIX', 'CARTAO', 'BOLETO', 'DINHEIRO'))
);

CREATE TABLE item_locacao (
    id_locacao INTEGER NOT NULL,
    id_equipamento INTEGER NOT NULL,
    valor_diaria_cobrado NUMERIC(10, 2) NOT NULL,
    data_devolucao_prevista DATE NOT NULL,
    data_devolucao_efetiva DATE,
    estado_devolucao VARCHAR(20),
    CONSTRAINT pk_item_locacao
        PRIMARY KEY (id_locacao, id_equipamento),
    CONSTRAINT fk_item_locacao_locacao
        FOREIGN KEY (id_locacao)
        REFERENCES locacao (id_locacao)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_item_locacao_equipamento
        FOREIGN KEY (id_equipamento)
        REFERENCES equipamento (id_equipamento)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT chk_item_estado_devolucao
        CHECK (estado_devolucao IS NULL OR estado_devolucao IN ('BOM', 'AVARIADO', 'SUJO'))
);


/*
\dt
               List of tables
 Esquema |     Nome     |  Tipo  |   Dono
---------+--------------+--------+----------
 public  | categoria    | tabela | postgres
 public  | cliente      | tabela | postgres
 public  | equipamento  | tabela | postgres
 public  | item_locacao | tabela | postgres
 public  | locacao      | tabela | postgres
(5 linhas)
*/
