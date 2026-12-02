
-- Descricao: Testes intencionalmente invalidos para validar as restricoes
--            do banco de dados. Executar cada comando INDIVIDUALMENTE.
--            Nao executar este arquivo em lote na sequencia normal.


-- TESTE 1: Violacao de UNIQUE (duplicidade de codigo_patrimonio)
-- Regra testada: RN01 / UNIQUE em equipamento(codigo_patrimonio)
-- Resultado esperado: Rejeicao por violacao da restricao de unicidade.
INSERT INTO equipamento (codigo_patrimonio, nome, marca, valor_diaria, valor_caucao, status, data_aquisicao, id_categoria)
VALUES ('EQ-001', 'Betoneira Teste Duplicada', 'CSM', 90.00, 200.00, 'DISPONIVEL', '2026-11-01', 1);

/*
ERRO:  duplicar valor da chave viola a restrição de unicidade "equipamento_codigo_patrimonio_key"
DETALHE:  Chave (codigo_patrimonio)=(EQ-001) já existe.
*/

-- TESTE 2: Violacao de FOREIGN KEY (referencia a registro inexistente)
-- Regra testada: RN03 / FK fk_locacao_cliente em locacao(id_cliente)
-- Resultado esperado: Rejeicao por chave estrangeira inexistente na tabela cliente.
INSERT INTO locacao (id_cliente, data_retirada, status, forma_pagamento)
VALUES (999, '2026-11-15', 'ABERTA', 'PIX');

/*
ERRO:  inserção ou atualização em tabela "locacao" viola restrição de chave estrangeira "fk_locacao_cliente"
DETALHE:  Chave (id_cliente)=(999) não está presente na tabela "cliente".
*/

-- TESTE 3: Violacao de NOT NULL (ausencia de valor obrigatorio)
-- Regra testada: Obrigatoriedade do campo nome em cliente
-- Resultado esperado: Rejeicao por valor nulo em coluna NOT NULL.
INSERT INTO cliente (nome, tipo_pessoa, documento, telefone, cidade)
VALUES (NULL, 'PF', '555.666.777-05', '(18) 99999-0000', 'Birigui');
/*
ERRO:  o valor nulo na coluna "nome" da relação "cliente" viola a restrição de não-nulo
DETALHE:  Registro que falhou contém (8, null, PF, 555.666.777-05, (18) 99999-0000, null, Birigui, 2026-12-02).
*/

-- TESTE 4: Violacao de CHECK (valor de diaria negativo/zero)
-- Regra testada: RN02 / CHECK chk_equipamento_valor_diaria (valor_diaria > 0)
-- Resultado esperado: Rejeicao por violacao da restricao CHECK.
INSERT INTO equipamento (codigo_patrimonio, nome, marca, valor_diaria, valor_caucao, status, data_aquisicao, id_categoria)
VALUES ('EQ-999', 'Escada Extensiva Teste', 'Botafogo', -35.00, 100.00, 'DISPONIVEL', '2026-11-01', 4);

/*
ERRO:  a nova linha da relação "equipamento" viola a restrição de verificação "chk_equipamento_valor_diaria"
DETALHE:  Registro que falhou contém (12, EQ-999, Escada Extensiva Teste, Botafogo, -35.00, DISPONIVEL, 2026-11-01, 4, 100.00).
*/

-- TESTE 5 (Bonus): Violacao de ON DELETE RESTRICT (exclusao de cliente com locacoes)
-- Regra testada: RN07 / FK fk_locacao_cliente com ON DELETE RESTRICT
-- Resultado esperado: Rejeicao ao tentar excluir cliente que possui locacoes vinculadas.
DELETE FROM cliente
WHERE id_cliente = 1;

/*
ERRO:  update or delete on table "cliente" violates RESTRICT setting of foreign key constraint "fk_locacao_cliente" on table "locacao"
DETALHE:  Key (id_cliente)=(1) is referenced from table "locacao".
*/
