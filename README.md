# Projeto Final: Sistema de Gestão para Clínica Médica

## 1. Equipe e Escopo Inicial

- **Integrantes do grupo:**
  - [Integrante 1]
  - [Integrante 2]
  - [Integrante 3]

- **Tema escolhido:** Sistema de Clínica Médica (foco no cadastro de pacientes e médicos, agendamento de consultas e registro de pagamentos).

- **Requisitos Funcionais (RF):**
  - **RF01:** Cadastrar e consultar pacientes (nome, CPF e contato).
  - **RF02:** Cadastrar médicos e suas especialidades/CRM.
  - **RF03:** Agendar, consultar e cancelar consultas médicas vinculando paciente e médico.
  - **RF04:** Registrar o valor e o pagamento de cada consulta.
  - **RF05:** Listar o histórico de consultas de um paciente.

- **Requisitos Não-Funcionais (RNF):**
  - **RNF01 (Consistência e Integridade):** Dados de agendamentos e valores financeiros devem ser consistentes, impedindo valores negativos ou vínculos inválidos.
  - **RNF02 (Disponibilidade e Segurança):** O sistema deve estar disponível no horário comercial da clínica e proteger dados sensíveis de pacientes.

## 2. Entidades Principais e Relacionamentos

- **Paciente:** representa a pessoa atendida (`paciente_id`, `nome`, `cpf`, `telefone`).
- **Médico:** representa o profissional de saúde (`medico_id`, `nome`, `crm`, `especialidade`).
- **Consulta:** representa o atendimento agendado entre um paciente e um médico (`consulta_id`, `data_hora`, `valor_consulta`, `status`). Um paciente pode ter várias consultas e um médico pode atender várias consultas.
- **Pagamento:** representa a cobrança/pagamento vinculada a uma consulta (`pagamento_id`, `valor_pago`, `forma_pagamento`, `pago_em`).

## 3. Decisão Tecnológica e Justificativa

- **SGBD escolhido:** **PostgreSQL (Relacional)**.
- **Justificativa:** Escolhemos o PostgreSQL porque o sistema de clínica médica trabalha com dados estruturados e altamente relacionados entre si (pacientes, médicos, consultas e pagamentos), onde a integridade referencial (chaves estrangeiras) e as transações ACID são essenciais para evitar agendamentos inconsistentes e garantir que valores de consultas e pagamentos não sejam perdidos ou corrompidos.

## 4. Diagrama de Entidade-Relacionamento (DER)

```text
[PACIENTE] (1) ──────< (N) [CONSULTA] (N) >────── (1) [MEDICO]
                              │
                             (1)
                              │
                              ▼
                            (1)
                         [PAGAMENTO]

## 5. Reflexão: Escolha do SGBD vs. Preferência da Equipe

A escolha entre um banco de dados relacional (como PostgreSQL) e um NoSQL (como MongoDB) deve ser baseada nas necessidades reais do sistema — como o formato dos dados, a forma como serão consultados e o nível de consistência exigido — e não apenas na preferência ou familiaridade da equipe.

Quando uma escolha errada é feita no início do projeto, os problemas aparecem conforme o sistema cresce: surgem gargalos de lentidão nas consultas, dificuldade para manter a integridade dos dados, retrabalho pesado para refazer a modelagem e custos desnecessários de infraestrutura.
