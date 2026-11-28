# Esquema Relacional

O esquema relacional apresenta a estrutura lógica do banco de dados do Sistema de Gestão de Estacionamento, identificando suas relações (tabelas), atributos, chaves primárias e chaves estrangeiras.

## Notação utilizada

- **PK (Primary Key):** identifica unicamente cada registro de uma relação.
- **FK (Foreign Key):** estabelece o relacionamento entre relações por meio da referência a uma chave de outra tabela.
- **UNIQUE:** garante que determinado atributo ou conjunto de atributos não possua valores repetidos.
- **NULL:** indica que o preenchimento do atributo é opcional.

## Relações

As relações do banco de dados são representadas a seguir:

```text
MARCA (
    cod_marca PK,
    nome NOT NULL UNIQUE
)

MODELO (
    cod_modelo PK,
    nome NOT NULL,
    carroceria NOT NULL,
    cod_marca FK → MARCA(cod_marca)
)

VEICULO (
    placa NOT NULL PK,
    cod_modelo NOT NULL FK → MODELO(cod_modelo),
    cod_cliente FK → CLIENTE(cod_cliente)
)

CLIENTE (
    cod_cliente PK,
    nome NOT NULL,
    email UNIQUE
)

CLIENTE_TELEFONE (
    cod_telefone PK,
    cod_cliente NOT NULL FK → CLIENTE(cod_cliente),
    telefone NOT NULL
)

FUNCIONARIO (
    cod_funcionario PK,
    nome NOT NULL
)

ESTACIONAMENTO (
    cod_estacionamento PK,
    nome,
    endereco NOT NULL,
    capacidade_maxima NOT NULL
)

CONTRATO (
    cod_contrato PK,
    cod_cliente NOT NULL FK → CLIENTE(cod_cliente),
    placa NOT NULL FK → VEICULO(placa),
    data_inicio NOT NULL,
    data_fim NOT NULL,
    valor_mensal NOT NULL
)

MENSALIDADE (
    cod_mensalidade PK,
    cod_contrato NOT NULL FK → CONTRATO(cod_contrato),
    mes NOT NULL,
    ano NOT NULL,
    data_vencimento NOT NULL,
    data_pagamento,
    UNIQUE(cod_contrato, mes, ano)
)

ESTADIA (
    cod_estadia PK,
    placa NOT NULL FK → VEICULO(placa),
    cod_funcionario NOT NULL FK → FUNCIONARIO(cod_funcionario),
    cod_estacionamento NOT NULL FK → ESTACIONAMENTO(cod_estacionamento),
    cod_loja FK → LOJA_CONVENIADA(cod_loja),
    cod_tarifa FK → TARIFA(cod_tarifa),
    data_hora_entrada NOT NULL,
    data_hora_saida
)

LOJA_CONVENIADA (
    cod_loja PK,
    nome NOT NULL UNIQUE
)

TARIFA (
    cod_tarifa PK,
    valor_hora NOT NULL,
    inicio_vigencia NOT NULL UNIQUE,
    fim_vigencia
)

PAGAMENTO (
    cod_pagamento PK,
    cod_estadia FK → ESTADIA(cod_estadia) NOT NULL UNIQUE,
    cod_funcionario FK → FUNCIONARIO(cod_funcionario) NOT NULL,
    forma_pagamento NOT NULL,
    valor NOT NULL
)

OCORRENCIA (
    cod_ocorrencia PK,
    cod_estadia NOT NULL FK → ESTADIA(cod_estadia),
    cod_funcionario NOT NULL FK → FUNCIONARIO(cod_funcionario),
    data_hora NOT NULL,
    tipo NOT NULL,
    descricao NOT NULL
)
```
