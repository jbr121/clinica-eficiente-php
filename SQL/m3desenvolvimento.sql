-- =====================================================================
-- PROJETO M3: BANCO DE DADOS - CLÍNICA EFICIENTE
-- =====================================================================

-- -----------------------------------------------------
-- Criação do Banco de Dados
-- -----------------------------------------------------
CREATE DATABASE IF NOT EXISTS clinica_eficiente CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE clinica_eficiente;

-- -----------------------------------------------------
-- Tabela: especialidades
-- -----------------------------------------------------
CREATE TABLE especialidades (
    id_especialidade INT PRIMARY KEY AUTO_INCREMENT,
    nome_especialidade VARCHAR(100) NOT NULL UNIQUE
);

-- -----------------------------------------------------
-- Tabela: medicos
-- -----------------------------------------------------
CREATE TABLE medicos (
    id_medico INT PRIMARY KEY AUTO_INCREMENT,
    nome_medico VARCHAR(255) NOT NULL,
    crm VARCHAR(20) NOT NULL UNIQUE,
    id_especialidade INT NOT NULL,
    FOREIGN KEY (id_especialidade) REFERENCES especialidades(id_especialidade) ON DELETE RESTRICT ON UPDATE CASCADE
);

-- -----------------------------------------------------
-- Tabela: pacientes
-- -----------------------------------------------------
CREATE TABLE pacientes (
    id_paciente INT PRIMARY KEY AUTO_INCREMENT,
    nome_paciente VARCHAR(255) NOT NULL,
    data_nascimento DATE NOT NULL,
    telefone VARCHAR(20)
);

-- -----------------------------------------------------
-- Tabela: consultas
-- -----------------------------------------------------
CREATE TABLE consultas (
    id_consulta INT PRIMARY KEY AUTO_INCREMENT,
    data_consulta DATE NOT NULL,
    hora_consulta TIME NOT NULL,
    observacoes TEXT,
    id_paciente INT NOT NULL,
    id_medico INT NOT NULL,
    FOREIGN KEY (id_paciente) REFERENCES pacientes(id_paciente) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_medico) REFERENCES medicos(id_medico) ON DELETE RESTRICT ON UPDATE CASCADE,
    UNIQUE KEY `idx_unique_agenda_medico` (data_consulta, hora_consulta, id_medico)
);

-- =====================================================================
-- Populando as Tabelas (INSERTs)
-- =====================================================================

-- -----------------------------------------------------
-- Inserir dados na tabela `especialidades`
-- -----------------------------------------------------
INSERT INTO especialidades (nome_especialidade) VALUES
('Cardiologia'),
('Dermatologia'),
('Ortopedia'),
('Pediatria');

-- -----------------------------------------------------
-- Inserir dados na tabela `medicos`
-- -----------------------------------------------------
INSERT INTO medicos (nome_medico, crm, id_especialidade) VALUES
('Dr. Carlos Andrade', 'CRM/SC 12345', 1),
('Dra. Beatriz Lima', 'CRM/SC 54321', 2),
('Dr. Fernando Costa', 'CRM/SC 67890', 3),
('Dra. Juliana Souza', 'CRM/SP 98765', 1);

-- -----------------------------------------------------
-- Inserir dados na tabela `pacientes`
-- -----------------------------------------------------
INSERT INTO pacientes (nome_paciente, data_nascimento, telefone) VALUES
('Ana Clara Borges', '1988-05-15', '(48) 99988-7766'),
('Marcos Vinicius Dias', '1995-11-20', '(47) 98877-6655'),
('Luiza Pereira', '2001-02-10', '(48) 99123-4567'),
('Rafael Oliveira', '1975-09-30', NULL);

-- -----------------------------------------------------
-- Inserir dados na tabela `consultas`
-- -----------------------------------------------------
INSERT INTO consultas (id_paciente, id_medico, data_consulta, hora_consulta, observacoes) VALUES
(1, 1, '2025-06-10', '09:30:00', 'Paciente relata dor no peito. Solicitar eletrocardiograma.'),
(2, 2, '2025-06-10', '11:00:00', 'Avaliação de mancha na pele.'),
(3, 3, '2025-06-11', '14:00:00', 'Retorno para avaliação de fratura no punho.'),
(1, 4, '2025-06-12', '10:00:00', 'Consulta de rotina. Aferir pressão arterial.'),
(4, 2, '2025-06-12', '15:30:00', 'Queixa de acne persistente.');