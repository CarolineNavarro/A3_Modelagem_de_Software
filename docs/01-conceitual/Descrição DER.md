# Diagrama de Entidade-Relacionamentos

### Descrição do Modelo Conceitual

O Diagrama Entidade-Relacionamento (DER) representa a estrutura conceitual do banco de dados do Sistema de Gestão de Estacionamento, contemplando as entidades, seus atributos, relacionamentos e respectivas cardinalidades, conforme as regras de negócio estabelecidas.

O modelo é composto por 13 entidades, responsáveis pela representação das informações relacionadas ao estacionamento, veículos, marcas, modelos, clientes, funcionários, estadias, tarifas, pagamentos, contratos, mensalidades, lojas conveniadas e ocorrências.

Durante a modelagem, foram considerados os seguintes elementos:

- **Entidade fraca — Mensalidade:** representa as cobranças vinculadas aos contratos de mensalistas. No modelo conceitual, sua identificação depende da entidade Contrato e da competência, composta por mês e ano. Na implementação lógica e física, foi adotada uma chave primária própria (`cod_mensalidade`), visando facilitar a identificação e a referência aos registros. Entretanto, a restrição `UNIQUE (cod_contrato, mes, ano)` foi mantida para preservar a unicidade da identificação conceitual, garantindo que um mesmo contrato não possua mensalidades duplicadas para a mesma competência.

- **Atributo Endereço:** associado à entidade Estacionamento, representa a localização do estabelecimento. Embora possa ser subdividido em logradouro, número, bairro, cidade, estado e CEP, optou-se por armazená-lo como um atributo simples no modelo implementado.

- **Competência:** representa o período de referência das mensalidades, sendo determinada pelos atributos Mês e Ano. No modelo conceitual, esses atributos compõem a identificação parcial da entidade fraca Mensalidade. No modelo físico, foram mantidos como campos individuais, permitindo a aplicação de restrições de integridade e unicidade.

- **Atributo multivalorado — Telefone:** associado à entidade Cliente, permite o registro de múltiplos números telefônicos para um mesmo cliente. Na conversão para os modelos lógico e físico, foi criada a tabela `cliente_telefone`, com identificador próprio e chave estrangeira para Cliente, garantindo a organização dos registros e evitando duplicidades por meio da restrição `UNIQUE (cod_cliente, telefone)`.

Os relacionamentos foram definidos por meio de cardinalidades mínimas e máximas, estabelecendo as condições de participação entre as entidades. Também foram consideradas restrições temporais, como a impossibilidade de um veículo possuir duas estadias abertas simultaneamente (RN05) e a proibição de contratos com períodos de vigência sobrepostos para o mesmo veículo (RN14).

As diferenças entre os níveis de modelagem, especialmente a adoção de identificadores próprios para Mensalidade e Telefone, representam decisões de implementação que preservam as regras de negócio e a integridade dos dados. Essas decisões são justificadas na documentação do projeto.

Dessa forma, o modelo conceitual estabelece uma representação estruturada das informações e regras do sistema, servindo como base para os modelos lógico e físico, mantendo a coerência entre as etapas de desenvolvimento e os requisitos estabelecidos.
