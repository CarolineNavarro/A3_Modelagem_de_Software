# Decisões de Modelagem

## 1. Identificação das entidades

Foram adotados atributos identificadores para as entidades do sistema, incluindo a placa como identificador natural de Veículo. No modelo conceitual, Mensalidade foi representada como entidade fraca, cuja identificação depende da entidade Contrato e da competência (mês e ano).

**Justificativa:** garantir a identificação das entidades e preservar a coerência entre os modelos conceitual, lógico e físico, respeitando as particularidades de cada nível de abstração.

## 2. Entidade fraca Mensalidade

No modelo conceitual, Mensalidade foi representada como entidade fraca, identificada pela combinação do contrato ao qual pertence e de sua competência, composta por mês e ano.

Durante a transformação para os modelos lógico e físico, optou-se pela utilização de um identificador próprio, `cod_mensalidade`, como chave primária. Entretanto, foi mantida a restrição `UNIQUE (cod_contrato, mes, ano)`, preservando a identificação conceitual e impedindo a existência de cobranças duplicadas para uma mesma competência.

**Justificativa:** a adoção de uma chave primária própria simplifica a identificação e a referência aos registros de mensalidades, enquanto a restrição de unicidade mantém a integridade das cobranças e o vínculo obrigatório com o contrato.

## 3. Representação dos atributos

O endereço do estacionamento foi representado como atributo simples, armazenando as informações de localização em um único campo.

A competência da entidade Mensalidade é determinada pela combinação dos atributos mês e ano, que constituem sua identificação parcial no modelo conceitual.

O telefone do cliente foi considerado um atributo multivalorado, permitindo que um mesmo cliente possua diferentes números de contato. Na implementação lógica e física, esse atributo foi convertido na tabela `cliente_telefone`, com identificador próprio e chave estrangeira para Cliente.

**Justificativa:** as decisões adotadas permitem representar as informações necessárias ao sistema, respeitando as características dos atributos e sua transformação para o modelo relacional, sem comprometer a organização e a integridade dos dados.

## 4. Associação entre clientes e veículos
Um veículo pode existir sem cliente associado. Um cliente pode estar associado a vários veículos, enquanto cada veículo pode estar associado a, no máximo, um cliente no cadastro.

**Justificativa:** permitir o cadastro de veículos avulsos e a posterior associação a clientes mensalistas, conforme a RN02.

## 5. Estadias em aberto
Foi estabelecido que um veículo não pode possuir mais de uma estadia em aberto simultaneamente.

**Justificativa:** atender à RN05 e preservar a consistência dos registros de entrada e saída.

## 6. Vigência dos contratos
Um veículo pode possuir vários contratos ao longo do tempo, desde que seus períodos de vigência não se sobreponham.

**Justificativa:** atender à RN14, permitindo o histórico de contratos sem vigências simultâneas.

## 7. Classificação das estadias
A classificação como mensalista ou rotativa será determinada pela existência de contrato vigente na data e hora de entrada do veículo.

**Justificativa:** cumprir a RN07, evitando que a classificação dependa exclusivamente da associação atual do veículo a um cliente.

## 8. Aplicação das tarifas
Cada estadia rotativa utiliza a tarifa vigente na data e hora da entrada. O cálculo considera o arredondamento das frações de hora para a próxima hora inteira.

**Justificativa:** atender às RN08 e RN09 e permitir a reprodução dos valores históricos de cobrança.

## 9. Pagamentos
O relacionamento entre Estadia e Pagamento é opcional no modelo geral, pois estadias de mensalistas não geram pagamento por estadia. Toda estadia rotativa encerrada deve possuir um único pagamento.

**Justificativa:** atender à RN10 e diferenciar as condições de cobrança das estadias rotativas e mensalistas.

## 10. Capacidade do estacionamento
A disponibilidade será calculada pela diferença entre a capacidade máxima cadastrada e a quantidade de estadias sem registro de saída.

**Justificativa:** atender às RN03 e RN04, considerando que veículos rotativos e mensalistas compartilham a mesma capacidade.

## 11. Regras Omissas

### Decisão RN14 – Múltiplos contratos por veículo e controle de sobreposição

**Regra:** Um mesmo veículo não poderá possuir dois ou mais contratos com períodos de vigência sobrepostos.

**Decisão adotada:** Foi estabelecido que um veículo poderá possuir múltiplos contratos ao longo do tempo, desde que os respectivos períodos de vigência sejam distintos e não apresentem qualquer sobreposição. Dessa forma, é permitida a celebração de novos contratos após o encerramento dos anteriores, preservando o histórico contratual do veículo.

**Justificativa:** Essa decisão permite contemplar situações de renovação ou recontratação dos serviços de estacionamento, sem comprometer a integridade dos dados. Além disso, possibilita manter o histórico dos vínculos contratuais, garantindo que cada período de utilização mensalista esteja associado a um único contrato vigente, em conformidade com a RN14.

**Critério de interpretação das datas:** As datas de início e término da vigência são consideradas inclusivas. Portanto, caso um contrato termine em 31/03, um novo contrato para o mesmo veículo poderá iniciar em 01/04, mas não em 31/03, pois isso caracterizaria sobreposição de períodos.

---

### Decisão RN09 – Controle de vigência das tarifas

**Regra:** As tarifas de estacionamento podem sofrer alterações ao longo do tempo, sendo necessário identificar o valor aplicável em cada período.

**Decisão adotada:** Foi definido que cada tarifa possuirá um período de vigência, determinado pelas datas de início e término. Quando o campo `fim_vigencia` apresentar valor `NULL`, será considerado que a tarifa permanece ativa, sem data de encerramento previamente estabelecida.

**Justificativa:** Essa abordagem permite registrar o histórico de alterações tarifárias e identificar corretamente o valor aplicável a cada estadia, considerando a data de entrada do veículo. A utilização de um término de vigência nulo também permite representar tarifas com validade indeterminada.

**Critério de interpretação das datas:** A data de início da vigência é considerada inclusiva, enquanto a data de término é exclusiva. Dessa forma, uma tarifa com vigência de 01/01/2024 até 01/01/2025 será válida até 31/12/2024. Esse critério permite estabelecer períodos consecutivos sem sobreposição nas datas de transição.

**Controle de sobreposição:** Foi definido que as vigências das tarifas não deverão apresentar sobreposição, garantindo a existência de uma única tarifa aplicável em cada data. Essa condição será respeitada nos dados de teste e poderá ser verificada por consultas de auditoria, não sendo integralmente bloqueada pelas restrições do modelo físico.

### Decisão RN10 – Formas de pagamento

**Decisão adotada:** As formas de pagamento foram representadas como um atributo da entidade Pagamento, utilizando uma restrição `CHECK` para limitar os valores permitidos a Dinheiro, Débito, Crédito e PIX.

**Justificativa:** Como as formas de pagamento são previamente definidas e não possuem atributos adicionais, optou-se por não criar uma entidade específica, simplificando a estrutura e preservando a normalização do banco de dados.

---

### Decisão RN13 – Identificação e unicidade das mensalidades

**Decisão adotada:** Cada mensalidade possui um identificador próprio (`cod_mensalidade`) e está vinculada obrigatoriamente a um contrato. A combinação de contrato, mês e ano deve ser única.

**Justificativa:** Essa estrutura permite identificar individualmente as mensalidades e impede a duplicidade de cobranças referentes à mesma competência, mantendo a relação com a entidade Contrato.

---

### Decisão RN05 e RN14 – Verificação das restrições temporais

**Decisão adotada:** A existência de múltiplas estadias abertas para o mesmo veículo e a sobreposição de vigências contratuais serão verificadas por meio de consultas SQL de auditoria.

**Justificativa:** Conforme previsto no enunciado, essas restrições devem ser verificáveis pelo modelo, não sendo obrigatório seu bloqueio automático. As consultas 16 e 17 foram desenvolvidas para identificar possíveis inconsistências e deverão retornar resultados vazios quando os dados estiverem corretos.
