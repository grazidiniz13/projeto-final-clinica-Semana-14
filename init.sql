-- ==========================================
-- SCRIPT INICIAL - CLINICA MEDICA (PostgreSQL)
-- ==========================================

CREATE TABLE pacientes (
    paciente_id SERIAL PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    telefone VARCHAR(20),
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE medicos (
    medico_id SERIAL PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    crm VARCHAR(25) UNIQUE NOT NULL,
    especialidade VARCHAR(80) NOT NULL
);

CREATE TABLE consultas (
    consulta_id SERIAL PRIMARY KEY,
    paciente_id INT NOT NULL REFERENCES pacientes(paciente_id),
    medico_id INT NOT NULL REFERENCES medicos(medico_id),
    data_hora TIMESTAMP NOT NULL,
    valor_consulta NUMERIC(10, 2) NOT NULL CHECK (valor_consulta >= 0),
    status VARCHAR(20) NOT NULL DEFAULT 'AGENDADA'
);

CREATE TABLE pagamentos (
    pagamento_id SERIAL PRIMARY KEY,
    consulta_id INT NOT NULL REFERENCES consultas(consulta_id),
    valor_pago NUMERIC(10, 2) NOT NULL CHECK (valor_pago >= 0),
    forma_pagamento VARCHAR(30) NOT NULL,
    pago_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
