-- ==========================================
-- SCRIPT INICIAL - CLINICA MEDICA (PostgreSQL)
-- ==========================================
-- Antes de rodar, crie o banco (comando separado) e conecte-se a ele:
--   CREATE DATABASE clinica_medica;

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
    -- AJUSTE 1: o status só aceita os valores permitidos
    status VARCHAR(20) NOT NULL DEFAULT 'AGENDADA'
        CHECK (status IN ('AGENDADA', 'REALIZADA', 'CANCELADA'))
);

CREATE TABLE pagamentos (
    pagamento_id SERIAL PRIMARY KEY,
    -- AJUSTE 2: UNIQUE garante no máximo 1 pagamento por consulta (relação 1 para 1 do DER)
    consulta_id INT NOT NULL UNIQUE REFERENCES consultas(consulta_id),
    valor_pago NUMERIC(10, 2) NOT NULL CHECK (valor_pago >= 0),
    forma_pagamento VARCHAR(30) NOT NULL,
    pago_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
