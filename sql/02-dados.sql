-- A3 | Modelagem de Software | 02-dados.sql
-- Dados integralmente ficticios para testes do estacionamento.
-- Executar depois de 00-base-fornecida.sql e 01-schema.sql.
-- Datas em ISO; tarifas por DIA de entrada: inicio inclusivo, fim exclusivo.
-- Os pagamentos rotativos encerrados foram calculados com horas arredondadas para cima.
PRAGMA foreign_keys = ON;

BEGIN TRANSACTION;

-- RN03: uma unidade, capacidade de 80 vagas.
INSERT INTO estacionamento (cod_estacionamento, nome, endereco, capacidade_maxima) VALUES
    (1, 'Estacionamento das Palmeiras', 'Av. das Palmeiras, 1200 - Centro, Jundiaí/SP', 80);

-- 3 funcionarios
INSERT INTO funcionario (cod_funcionario, nome) VALUES
    (1, 'Davi Nogueira'),
    (2, 'Bruna Farias'),
    (3, 'Caio Martins');

-- 5 clientes
INSERT INTO cliente (cod_cliente, nome, email) VALUES
    (1, 'Ana Ribeiro', 'ana.ribeiro@gmail.com'),
    (2, 'Bruno Almeida', 'bruno.almeida@gmail.com'),
    (3, 'Clara Monteiro', 'clara.monteiro@yahoo.com.br'),
    (4, 'Diego Azevedo', 'diego.azevedo@outlook.com'),
    (5, 'Elisa Costa', 'elisa.costa@gmail.com');

-- Atributo multivalorado: cliente 1 tem dois telefones ficticios.
INSERT INTO cliente_telefone (cod_telefone, cod_cliente, telefone) VALUES
    (1, 1, '11980024701'),
    (2, 1, '11913501846'),
    (3, 2, '11937696742'),
    (4, 3, '11906930225'),
    (5, 4, '11912950163'),
    (6, 5, '11901506982');

-- RN01/RN02: 15 placas ficticias, 15 modelos, diversas marcas e 3 sem cliente.
INSERT INTO veiculo (placa, cod_modelo, cod_cliente) VALUES
    ('TXT1D05', 1, 1),
    ('TFT5H02', 2, 2),
    ('TSF8R07', 3, 3),
    ('AST9K04', 9, 4),
    ('FST9Y08', 10, 5),
    ('TST2K06', 15, 1),
    ('TGJ3H09', 18, 2),
    ('BOY1G08', 35, 3),
    ('TKL1H08', 36, 4),
    ('TSA7L13', 44, 5),
    ('TAH6K12', 46, 1),
    ('VEY3J11', 53, 2),
    ('KIA1H13', 54, NULL),
    ('AFF4B12', 7, NULL),
    ('TST6A12', 21, NULL);

-- 3 lojas; a loja 3 nao tera estadias vinculadas.
INSERT INTO loja_conveniada (cod_loja, nome) VALUES
    (1, 'Papelaria Horizonte'),
    (2, 'Cafeteria Central'),
    (3, 'Livraria Aurora');

-- RN08/RN09: faixas sem sobreposicao; 05/03/2024 tem valor R$ 10/h.
INSERT INTO tarifa (cod_tarifa, valor_hora, inicio_vigencia, fim_vigencia) VALUES
    (1, 10, '2024-01-01', '2025-01-01'),
    (2, 12, '2025-01-01', '2026-01-01'),
    (3, 15, '2026-01-01', NULL);

-- RN12/RN14: 3 contratos de 3 clientes, sem sobreposicao; dois ja encerrados.
INSERT INTO contrato (cod_contrato, cod_cliente, placa, data_inicio, data_fim, valor_mensal) VALUES
    (1, 1, 'TXT1D05', '2024-01-01', '2024-06-30', 240),
    (2, 2, 'TFT5H02', '2025-01-01', '2025-12-31', 270),
    (3, 3, 'TSF8R07', '2026-01-01', '2026-12-31', 320);

-- RN13: 8 mensalidades; 5 pagas e 3 pendentes 
INSERT INTO mensalidade (cod_mensalidade, cod_contrato, mes, ano, data_vencimento, data_pagamento) VALUES
    (1, 1, 1, 2024, '2024-01-10', '2024-01-09'),
    (2, 1, 2, 2024, '2024-02-10', '2024-02-10'),
    (3, 1, 3, 2024, '2024-03-10', NULL),
    (4, 2, 1, 2025, '2025-01-10', '2025-01-09'),
    (5, 2, 2, 2025, '2025-02-10', NULL),
    (6, 3, 1, 2026, '2026-01-10', '2026-01-10'),
    (7, 3, 2, 2026, '2026-02-10', NULL),
    (8, 3, 3, 2026, '2026-03-10', '2026-03-11');

-- RN04-RN11: 30 estadias, 6 mensalistas encerradas, 21 rotativas encerradas e 3 abertas.
INSERT INTO estadia (cod_estadia, placa, cod_funcionario, cod_estacionamento, cod_loja, cod_tarifa, data_hora_entrada, data_hora_saida) VALUES
    (1, 'TXT1D05', 1, 1, NULL, NULL, '2024-01-15 08:00:00', '2024-01-15 18:00:00'),
    (2, 'TXT1D05', 2, 1, NULL, NULL, '2024-03-05 07:30:00', '2024-03-05 17:30:00'),
    (3, 'TFT5H02', 1, 1, NULL, NULL, '2025-02-08 09:00:00', '2025-02-08 14:00:00'),
    (4, 'TFT5H02', 3, 1, NULL, NULL, '2025-11-12 10:00:00', '2025-11-12 19:00:00'),
    (5, 'TSF8R07', 2, 1, NULL, NULL, '2026-03-06 08:00:00', '2026-03-06 12:00:00'),
    (6, 'TSF8R07', 1, 1, NULL, NULL, '2026-10-19 13:00:00', '2026-10-19 17:00:00'),
    (7, 'AST9K04', 1, 1, 1, 1, '2024-03-05 08:00:00', '2024-03-05 10:30:00'),
    (8, 'FST9Y08', 2, 1, 2, 1, '2024-03-05 09:15:00', '2024-03-05 10:00:00'),
    (9, 'TST2K06', 3, 1, NULL, 1, '2024-03-05 10:00:00', '2024-03-05 12:10:00'),
    (10, 'TGJ3H09', 1, 1, 1, 1, '2024-03-06 11:00:00', '2024-03-06 12:40:00'),
    (11, 'BOY1G08', 2, 1, NULL, 1, '2024-04-12 14:00:00', '2024-04-12 17:00:00'),
    (12, 'TKL1H08', 3, 1, 2, 1, '2024-06-21 09:40:00', '2024-06-21 11:10:00'),
    (13, 'TSA7L13', 1, 1, NULL, 1, '2024-10-03 15:00:00', '2024-10-03 16:25:00'),
    (14, 'TAH6K12', 2, 1, NULL, 2, '2025-01-18 08:30:00', '2025-01-18 11:00:00'),
    (15, 'VEY3J11', 3, 1, 1, 2, '2025-02-20 10:00:00', '2025-02-20 13:15:00'),
    (16, 'KIA1H13', 1, 1, NULL, 2, '2025-04-07 09:00:00', '2025-04-07 09:30:00'),
    (17, 'AFF4B12', 2, 1, NULL, 2, '2025-07-29 17:00:00', '2025-07-29 19:00:00'),
    (18, 'TST6A12', 3, 1, 2, 2, '2025-08-17 11:10:00', '2025-08-17 14:00:00'),
    (19, 'AST9K04', 1, 1, NULL, 2, '2025-12-14 08:05:00', '2025-12-14 10:00:00'),
    (20, 'FST9Y08', 2, 1, 1, 3, '2026-02-09 13:00:00', '2026-02-09 14:01:00'),
    (21, 'TST2K06', 3, 1, NULL, 3, '2026-03-05 09:00:00', '2026-03-05 12:30:00'),
    (22, 'TGJ3H09', 1, 1, 2, 3, '2026-05-11 10:00:00', '2026-05-11 12:00:00'),
    (23, 'BOY1G08', 2, 1, NULL, 3, '2026-06-22 11:00:00', '2026-06-22 13:45:00'),
    (24, 'TKL1H08', 3, 1, NULL, 3, '2026-07-19 07:00:00', '2026-07-19 08:10:00'),
    (25, 'TSA7L13', 1, 1, 1, 3, '2026-08-03 12:00:00', '2026-08-03 15:00:00'),
    (26, 'TAH6K12', 2, 1, NULL, 3, '2026-09-15 14:00:00', '2026-09-15 18:30:00'),
    (27, 'VEY3J11', 3, 1, 2, 3, '2026-11-20 08:00:00', '2026-11-20 09:50:00'),
    (28, 'KIA1H13', 1, 1, NULL, 3, '2026-11-27 08:00:00', NULL),
    (29, 'AFF4B12', 2, 1, NULL, 3, '2026-11-27 09:00:00', NULL),
    (30, 'TST6A12', 3, 1, NULL, 3, '2026-11-27 10:00:00', NULL);

-- RN10: 1 pagamento por cada uma das 21 rotativas ENCERRADAS; 4 formas.
INSERT INTO pagamento (cod_pagamento, cod_estadia, cod_funcionario, forma_pagamento, valor) VALUES
    (1, 7, 2, 'Dinheiro', 30),
    (2, 8, 3, 'Débito', 10),
    (3, 9, 1, 'Crédito', 30),
    (4, 10, 2, 'PIX', 20),
    (5, 11, 3, 'Dinheiro', 30),
    (6, 12, 1, 'Débito', 20),
    (7, 13, 2, 'Crédito', 20),
    (8, 14, 3, 'PIX', 36),
    (9, 15, 1, 'Dinheiro', 48),
    (10, 16, 2, 'Débito', 12),
    (11, 17, 3, 'Crédito', 24),
    (12, 18, 1, 'PIX', 36),
    (13, 19, 2, 'Dinheiro', 24),
    (14, 20, 3, 'Débito', 30),
    (15, 21, 1, 'Crédito', 60),
    (16, 22, 2, 'PIX', 30),
    (17, 23, 3, 'Dinheiro', 45),
    (18, 24, 1, 'Débito', 30),
    (19, 25, 2, 'Crédito', 45),
    (20, 26, 3, 'PIX', 75),
    (21, 27, 1, 'Dinheiro', 30);

-- RN15: 5 ocorrencias, 3 tipos, com funcionarios e estadias.
INSERT INTO ocorrencia (cod_ocorrencia, cod_estadia, cod_funcionario, data_hora, tipo, descricao) VALUES
    (1, 7, 1, '2024-03-05 08:45:00', 'Atendimento', 'Motorista solicitou orientacao para localizar o setor de saida.'),
    (2, 9, 3, '2024-03-05 11:30:00', 'Seguranca', 'Conferencia preventiva de identificacao do veiculo.'),
    (3, 15, 2, '2025-02-20 12:00:00', 'Atendimento', 'Cliente relatou dificuldade inicial na localizacao da entrada.'),
    (4, 21, 1, '2026-03-05 10:00:00', 'Manutencao', 'Sinalizacao interna necessitou reposicionamento.'),
    (5, 27, 3, '2026-11-20 09:00:00', 'Seguranca', 'Registro preventivo de objeto encontrado no corredor.');

COMMIT;
