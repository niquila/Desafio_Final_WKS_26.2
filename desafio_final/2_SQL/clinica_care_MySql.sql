
DROP DATABASE IF EXISTS clinica_care;
CREATE DATABASE clinica_care CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE clinica_care;

-- Tabela: Especialidades
CREATE TABLE especialidades (
    id_especialidade      INT AUTO_INCREMENT PRIMARY KEY,
    nome_especialidade    VARCHAR(100) NOT NULL,
    descricao_especialidade VARCHAR(255),
    nivel_complexidade    VARCHAR(50),
    valor_especialidade   DECIMAL(10,2) NOT NULL,
    duracao_consulta      INT COMMENT 'duração em minutos',
    faixa_etaria          VARCHAR(50),
    observacoes           VARCHAR(255)
);

-- Tabela: Medicos
CREATE TABLE medicos (
    CRM             VARCHAR(20) PRIMARY KEY,
    telefone        VARCHAR(20),
    nome            VARCHAR(100) NOT NULL,
    email           VARCHAR(100),
    endereco        VARCHAR(255),
    genero          VARCHAR(20),
    disponibilidade VARCHAR(100),
    data_nascimento DATE
);

-- Tabela associativa: Medico_Especialidade
CREATE TABLE medico_especialidade (
    CRM               VARCHAR(20) NOT NULL,
    id_especialidade  INT NOT NULL,
    PRIMARY KEY (CRM, id_especialidade),
    FOREIGN KEY (CRM) REFERENCES medicos(CRM)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (id_especialidade) REFERENCES especialidades(id_especialidade)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- Tabela: Pacientes
CREATE TABLE pacientes (
    cpf_paciente     VARCHAR(14) PRIMARY KEY,
    nome             VARCHAR(100) NOT NULL,
    telefone         VARCHAR(20),
    email            VARCHAR(100),
    data_nascimento  DATE,
    tipo_plano       VARCHAR(50) COMMENT 'particular, convenio_x, convenio_y',
    genero           VARCHAR(20),
    endereco         VARCHAR(255),
    data_cadastro    DATE DEFAULT (CURRENT_DATE)
);

-- Tabela: Consultas 
CREATE TABLE consultas (
    id_consulta       INT AUTO_INCREMENT PRIMARY KEY,
    cpf_paciente      VARCHAR(14) NOT NULL,
    valor_consulta    DECIMAL(10,2) NOT NULL,
    CRM               VARCHAR(20) NOT NULL,
    data_consulta     DATE NOT NULL,
    horario_consulta  TIME NOT NULL,
    status_consulta   VARCHAR(20) NOT NULL DEFAULT 'agendada',
    id_especialidade  INT NOT NULL,
    FOREIGN KEY (cpf_paciente) REFERENCES pacientes(cpf_paciente)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (CRM) REFERENCES medicos(CRM)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_especialidade) REFERENCES especialidades(id_especialidade)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- Tabela: Prontuarios 
CREATE TABLE prontuarios (
    id_prontuario       INT AUTO_INCREMENT PRIMARY KEY,
    data_registro       DATE,
    solicitacao_exame   VARCHAR(255),
    sintomas            VARCHAR(255),
    diagnostico         VARCHAR(255),
    descricao_paciente  VARCHAR(255),
    id_consulta         INT NOT NULL UNIQUE,
    anotacoes           VARCHAR(255),
    FOREIGN KEY (id_consulta) REFERENCES consultas(id_consulta)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- Tabela: Pagamentos 
CREATE TABLE pagamentos (
    id_consulta       INT NOT NULL UNIQUE,
    id_pagamento      INT AUTO_INCREMENT PRIMARY KEY,
    numero_recibo     VARCHAR(50),
    metodo_pagamento  VARCHAR(20),
    data_pagamento    DATE,
    valor_total       DECIMAL(10,2) NOT NULL,
    status_pagamento  VARCHAR(20) NOT NULL DEFAULT 'pendente',
    desconto          DECIMAL(10,2) DEFAULT 0,
    FOREIGN KEY (id_consulta) REFERENCES consultas(id_consulta)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- Tabela: Prescrições
CREATE TABLE prescricoes (
    dosagem                  VARCHAR(50),
    id_prescricao            INT AUTO_INCREMENT PRIMARY KEY,
    observacoes              VARCHAR(255),
    data_retorno             DATE,
    nome_medicamento         VARCHAR(100) NOT NULL,
    duracao_tratamento       VARCHAR(50),
    recorrencia_medicamento  VARCHAR(50),
    id_prontuario            INT NOT NULL,
    FOREIGN KEY (id_prontuario) REFERENCES prontuarios(id_prontuario)
        ON UPDATE CASCADE ON DELETE CASCADE
);


-- Registros de especialidades
INSERT INTO especialidades (nome_especialidade, descricao_especialidade, nivel_complexidade, valor_especialidade, duracao_consulta, faixa_etaria, observacoes) VALUES
('Cardiologia', 'Diagnóstico e tratamento de doenças cardiovasculares', 'Alta', 250.00, 40, 'Adultos', 'Requer eletrocardiograma prévio em alguns casos'),
('Pediatria', 'Cuidados médicos para crianças e adolescentes', 'Média', 180.00, 30, '0-12 anos', 'Acompanhamento de desenvolvimento infantil'),
('Dermatologia', 'Diagnóstico e tratamento de doenças de pele', 'Média', 200.00, 30, 'Todas', NULL),
('Ortopedia', 'Tratamento de lesões e doenças ósseas e articulares', 'Alta', 220.00, 40, 'Todas', 'Pode exigir exames de imagem'),
('Ginecologia', 'Saúde do sistema reprodutor feminino', 'Média', 210.00, 35, 'Adultas', NULL),
('Clínica Geral', 'Atendimento clínico geral e triagem inicial', 'Básica', 150.00, 25, 'Todas', 'Porta de entrada para encaminhamentos'),
('Psiquiatria', 'Diagnóstico e tratamento de transtornos mentais', 'Alta', 260.00, 50, 'Adultos', 'Consultas de acompanhamento mais longas'),
('Endocrinologia', 'Tratamento de distúrbios hormonais e metabólicos', 'Alta', 230.00, 40, 'Adultos', 'Inclui acompanhamento de diabetes'),
('Neurologia', 'Diagnóstico e tratamento de doenças neurológicas', 'Alta', 270.00, 45, 'Todas', NULL),
('Oftalmologia', 'Saúde ocular e da visão', 'Média', 190.00, 30, 'Todas', NULL),
('Otorrinolaringologia', 'Tratamento de ouvido, nariz e garganta', 'Média', 195.00, 30, 'Todas', NULL),
('Urologia', 'Tratamento do sistema urinário e reprodutor masculino', 'Média', 215.00, 35, 'Adultos', NULL);

-- Registros de médicos
INSERT INTO medicos (CRM, telefone, nome, email, endereco, genero, disponibilidade, data_nascimento) VALUES
('CRM-PB 10234', '(83)98765-1001', 'Dr. Carlos Eduardo Silva', 'carlos.silva@clinicacare.com', 'Rua Alberto de Brito 100, João Pessoa-PB', 'M', 'Seg a Qui, 08h-12h', '1975-03-14'),
('CRM-PB 10456', '(83)98765-1002', 'Dra. Fernanda Albuquerque Lima', 'fernanda.lima@clinicacare.com', 'Av. Nossa Senhora dos Navegantes 200, João Pessoa-PB', 'F', 'Seg a Sex, 13h-17h', '1980-07-22'),
('CRM-PB 10678', '(83)98765-1003', 'Dr. Ricardo Nogueira Costa', 'ricardo.costa@clinicacare.com', 'Rua Miguel Couto 55, João Pessoa-PB', 'M', 'Ter e Qui, 08h-16h', '1978-11-05'),
('CRM-PB 10890', '(83)98765-1004', 'Dra. Juliana Mendes Barros', 'juliana.barros@clinicacare.com', 'Av. Flávio Ribeiro Coutinho 320, João Pessoa-PB', 'F', 'Seg, Qua, Sex, 09h-13h', '1985-02-18'),
('CRM-PB 11023', '(83)98765-1005', 'Dr. André Luiz Farias', 'andre.farias@clinicacare.com', 'Rua Treze de Maio 88, João Pessoa-PB', 'M', 'Seg a Sex, 14h-18h', '1972-09-30'),
('CRM-PB 11245', '(83)98765-1006', 'Dra. Patrícia Souza Ramos', 'patricia.ramos@clinicacare.com', 'Rua Irineu Pinto 12, João Pessoa-PB', 'F', 'Qua a Sex, 08h-12h', '1983-05-12'),
('CRM-PB 11467', '(83)98765-1007', 'Dr. Marcelo Henrique Dias', 'marcelo.dias@clinicacare.com', 'Av. Governador Flávio Ribeiro 400, João Pessoa-PB', 'M', 'Seg a Qui, 09h-15h', '1977-12-25'),
('CRM-PB 11689', '(83)98765-1008', 'Dra. Camila Rocha Teixeira', 'camila.teixeira@clinicacare.com', 'Rua Cristóvão Colombo 77, João Pessoa-PB', 'F', 'Ter, Qui, 08h-14h', '1988-04-08'),
('CRM-PB 11901', '(83)98765-1009', 'Dr. Eduardo Pereira Gomes', 'eduardo.gomes@clinicacare.com', 'Av. Presidente Epitácio Pessoa 900, João Pessoa-PB', 'M', 'Seg a Sex, 08h-12h', '1974-08-17'),
('CRM-PB 12123', '(83)98765-1010', 'Dra. Larissa Cavalcanti Melo', 'larissa.melo@clinicacare.com', 'Rua Diogenes Chianca 150, João Pessoa-PB', 'F', 'Seg, Ter, Qui, 13h-17h', '1990-01-29'),
('CRM-PB 12345', '(83)98765-1011', 'Dr. Rafael Antunes Cardoso', 'rafael.cardoso@clinicacare.com', 'Av. Ruy Carneiro 250, João Pessoa-PB', 'M', 'Qua a Sex, 09h-13h', '1979-06-03'),
('CRM-PB 12567', '(83)98765-1012', 'Dra. Beatriz Amaral Duarte', 'beatriz.duarte@clinicacare.com', 'Rua João Suassuna 40, João Pessoa-PB', 'F', 'Seg a Sex, 08h-12h', '1986-10-21');

-- Medico_Especialidade
INSERT INTO medico_especialidade (CRM, id_especialidade) VALUES
('CRM-PB 10234', 1),   -- Dr. Carlos - Cardiologia
('CRM-PB 10234', 6),   -- Dr. Carlos - Clínica Geral
('CRM-PB 10456', 2),   -- Dra. Fernanda - Pediatria
('CRM-PB 10678', 4),   -- Dr. Ricardo - Ortopedia
('CRM-PB 10678', 6),   -- Dr. Ricardo - Clínica Geral
('CRM-PB 10890', 5),   -- Dra. Juliana - Ginecologia
('CRM-PB 11023', 3),   -- Dr. André - Dermatologia
('CRM-PB 11245', 7),   -- Dra. Patrícia - Psiquiatria
('CRM-PB 11467', 8),   -- Dr. Marcelo - Endocrinologia
('CRM-PB 11467', 6),   -- Dr. Marcelo - Clínica Geral
('CRM-PB 11689', 9),   -- Dra. Camila - Neurologia
('CRM-PB 11901', 10),  -- Dr. Eduardo - Oftalmologia
('CRM-PB 12123', 11),  -- Dra. Larissa - Otorrinolaringologia
('CRM-PB 12345', 12),  -- Dr. Rafael - Urologia
('CRM-PB 12345', 6),   -- Dr. Rafael - Clínica Geral
('CRM-PB 12567', 2);   -- Dra. Beatriz - Pediatria

-- Registros de pacientes
INSERT INTO pacientes (cpf_paciente, nome, telefone, email, data_nascimento, tipo_plano, genero, endereco, data_cadastro) VALUES
('111.222.333-01', 'Ana Beatriz Souza', '(83)99111-0001', 'ana.souza@email.com', '1990-05-14', 'convenio_x', 'F', 'Rua das Flores 123, João Pessoa-PB', '2024-01-10'),
('111.222.333-02', 'João Pedro Lima', '(83)99111-0002', 'joao.lima@email.com', '1985-08-22', 'particular', 'M', 'Av. Epitácio Pessoa 456, João Pessoa-PB', '2024-01-15'),
('111.222.333-03', 'Maria Clara Fernandes', '(83)99111-0003', 'maria.fernandes@email.com', '2015-03-09', 'convenio_y', 'F', 'Rua José de Alencar 78, João Pessoa-PB', '2024-02-01'),
('111.222.333-04', 'Pedro Henrique Alves', '(83)99111-0004', 'pedro.alves@email.com', '1978-11-30', 'particular', 'M', 'Rua Rio Grande do Norte 90, João Pessoa-PB', '2024-02-05'),
('111.222.333-05', 'Larissa Costa Martins', '(83)99111-0005', 'larissa.martins@email.com', '1995-02-17', 'convenio_x', 'F', 'Av. Cabo Branco 210, João Pessoa-PB', '2024-02-20'),
('111.222.333-06', 'Gabriel Santos Rocha', '(83)99111-0006', 'gabriel.rocha@email.com', '2010-07-25', 'convenio_y', 'M', 'Rua Silvino Olavo 45, João Pessoa-PB', '2024-03-01'),
('111.222.333-07', 'Camila Ribeiro Nunes', '(83)99111-0007', 'camila.nunes@email.com', '1988-09-12', 'particular', 'F', 'Rua Maria Elizabeth 300, João Pessoa-PB', '2024-03-10'),
('111.222.333-08', 'Lucas Oliveira Barros', '(83)99111-0008', 'lucas.barros@email.com', '1992-04-03', 'convenio_x', 'M', 'Av. Ruy Carneiro 150, João Pessoa-PB', '2024-03-18'),
('111.222.333-09', 'Fernanda Duarte Melo', '(83)99111-0009', 'fernanda.melo@email.com', '1970-12-19', 'convenio_y', 'F', 'Rua Duque de Caxias 60, João Pessoa-PB', '2024-04-02'),
('111.222.333-10', 'Rodrigo Almeida Castro', '(83)99111-0010', 'rodrigo.castro@email.com', '1983-06-08', 'particular', 'M', 'Rua Baltazar Rangel 88, João Pessoa-PB', '2024-04-15'),
('111.222.333-11', 'Beatriz Nogueira Sales', '(83)99111-0011', 'beatriz.sales@email.com', '2018-01-27', 'convenio_x', 'F', 'Rua Padre Ibiapina 33, João Pessoa-PB', '2024-05-01'),
('111.222.333-12', 'Thiago Ferreira Dias', '(83)99111-0012', 'thiago.dias@email.com', '1965-10-05', 'convenio_y', 'M', 'Av. Getúlio Vargas 500, João Pessoa-PB', '2024-05-20'),
('111.222.333-13', 'Juliana Pereira Gomes', '(83)99111-0013', 'juliana.gomes@email.com', '1999-03-21', 'particular', 'F', 'Rua Diógenes Chianca 210, João Pessoa-PB', '2024-06-04'),
('111.222.333-14', 'Marcelo Vieira Cunha', '(83)99111-0014', 'marcelo.cunha@email.com', '1975-08-14', 'convenio_x', 'M', 'Rua Coração de Jesus 77, João Pessoa-PB', '2024-06-19'),
('111.222.333-15', 'Patrícia Lopes Farias', '(83)99111-0015', 'patricia.farias@email.com', '1991-11-02', 'convenio_y', 'F', 'Av. João Machado 400, João Pessoa-PB', '2024-07-01');

-- Registros de consultas
INSERT INTO consultas (cpf_paciente, valor_consulta, CRM, data_consulta, horario_consulta, status_consulta, id_especialidade) VALUES
('111.222.333-01', 250.00, 'CRM-PB 10234', '2026-03-05', '09:00:00', 'realizada', 1),
('111.222.333-02', 220.00, 'CRM-PB 10678', '2026-03-06', '10:00:00', 'realizada', 4),
('111.222.333-03', 180.00, 'CRM-PB 10456', '2026-03-07', '11:00:00', 'realizada', 2),
('111.222.333-04', 150.00, 'CRM-PB 10234', '2026-03-10', '08:30:00', 'realizada', 6),
('111.222.333-05', 210.00, 'CRM-PB 10890', '2026-03-11', '14:00:00', 'realizada', 5),
('111.222.333-06', 180.00, 'CRM-PB 12567', '2026-03-12', '09:30:00', 'faltou', 2),
('111.222.333-07', 200.00, 'CRM-PB 11023', '2026-03-13', '10:15:00', 'realizada', 3),
('111.222.333-08', 260.00, 'CRM-PB 11245', '2026-03-14', '15:00:00', 'realizada', 7),
('111.222.333-09', 230.00, 'CRM-PB 11467', '2026-03-17', '09:00:00', 'realizada', 8),
('111.222.333-10', 150.00, 'CRM-PB 10678', '2026-03-18', '11:30:00', 'cancelada', 6),
('111.222.333-11', 180.00, 'CRM-PB 10456', '2026-03-19', '08:00:00', 'realizada', 2),
('111.222.333-12', 270.00, 'CRM-PB 11689', '2026-03-20', '13:00:00', 'realizada', 9),
('111.222.333-13', 190.00, 'CRM-PB 11901', '2026-03-21', '10:00:00', 'realizada', 10),
('111.222.333-14', 195.00, 'CRM-PB 12123', '2026-03-24', '09:00:00', 'realizada', 11),
('111.222.333-15', 215.00, 'CRM-PB 12345', '2026-03-25', '11:00:00', 'realizada', 12),
('111.222.333-01', 150.00, 'CRM-PB 11467', '2026-04-02', '08:00:00', 'agendada', 6),
('111.222.333-05', 250.00, 'CRM-PB 10234', '2026-04-03', '09:00:00', 'agendada', 1),
('111.222.333-09', 150.00, 'CRM-PB 12345', '2026-04-04', '10:00:00', 'agendada', 6);

-- Registros de protuarios
INSERT INTO prontuarios (data_registro, solicitacao_exame, sintomas, diagnostico, descricao_paciente, id_consulta, anotacoes) VALUES
('2026-03-05', 'Eletrocardiograma', 'Dor no peito, falta de ar leve', 'Hipertensão arterial controlada', 'Paciente relata episódios esporádicos de taquicardia', 1, 'Retorno em 60 dias'),
('2026-03-06', 'Raio-X do joelho', 'Dor no joelho após atividade física', 'Tendinite patelar', 'Recomendado repouso e fisioterapia', 2, 'Encaminhado à fisioterapia'),
('2026-03-07', 'Nenhum', 'Febre e tosse', 'Infecção respiratória viral', 'Criança com bom estado geral, sem sinais de gravidade', 3, 'Orientação aos pais sobre hidratação'),
('2026-03-10', 'Hemograma completo', 'Check-up geral', 'Sem alterações relevantes', 'Paciente sem queixas, exames de rotina solicitados', 4, 'Retorno em 1 ano'),
('2026-03-11', 'Ultrassom pélvico', 'Dor pélvica', 'Cisto ovariano funcional', 'Acompanhamento em 30 dias com ultrassom', 5, 'Sem sinais de urgência'),
('2026-03-13', 'Nenhum', 'Manchas na pele e coceira', 'Dermatite de contato', 'Orientado uso de hidratante e afastamento de alérgeno', 7, 'Evitar produtos perfumados'),
('2026-03-14', 'Nenhum', 'Ansiedade e insônia', 'Transtorno de ansiedade generalizada', 'Início de acompanhamento psicoterápico recomendado', 8, 'Encaminhado à psicoterapia'),
('2026-03-17', 'Glicemia de jejum', 'Sede excessiva e fadiga', 'Diabetes tipo 2 não controlada', 'Ajuste de medicação e dieta orientados', 9, 'Encaminhado à nutrição'),
('2026-03-19', 'Nenhum', 'Dor de ouvido recorrente', 'Otite média aguda', 'Prescrito tratamento e retorno em 7 dias', 11, 'Atenção a recorrência'),
('2026-03-20', 'Ressonância magnética', 'Dor de cabeça frequente', 'Enxaqueca crônica', 'Encaminhado para exame de imagem', 12, 'Investigar gatilhos alimentares'),
('2026-03-21', 'Exame de refração', 'Visão embaçada', 'Miopia progressiva', 'Prescrição de novos óculos', 13, 'Retorno em 1 ano'),
('2026-03-24', 'Cultura de garganta', 'Dor de garganta persistente', 'Faringite crônica', 'Solicitado exame laboratorial', 14, 'Avaliar amígdalas no retorno'),
('2026-03-25', 'Urocultura', 'Dor ao urinar', 'Infecção do trato urinário', 'Tratamento com antibiótico prescrito', 15, 'Reforçar hidratação');

-- Registros de prescrições
INSERT INTO prescricoes (dosagem, observacoes, data_retorno, nome_medicamento, duracao_tratamento, recorrencia_medicamento, id_prontuario) VALUES
('50mg', 'Monitorar pressão arterial semanalmente', '2026-05-05', 'Losartana', '30 dias', '1x ao dia', 1),
('100mg', 'Tomar após o almoço', '2026-05-05', 'AAS Infantil', '30 dias', '1x ao dia', 1),
('400mg', 'Suspender se dor gástrica', '2026-03-13', 'Ibuprofeno', '7 dias', '2x ao dia', 2),
('250mg', 'Apenas em caso de febre acima de 38°C', '2026-03-12', 'Paracetamol', '5 dias', 'A cada 6 horas', 3),
('1 cápsula', 'Uso preventivo', '2027-03-10', 'Complexo Vitamínico', '30 dias', '1x ao dia', 4),
('5mg', 'Acompanhar em retorno com ultrassom', '2026-04-10', 'Ácido Fólico', '30 dias', '1x ao dia', 5),
('1%', 'Aplicar em camada fina', '2026-03-23', 'Hidrocortisona Creme', '10 dias', '2x ao dia', 6),
('50mg', 'Efeitos podem levar 2-4 semanas', '2026-06-14', 'Sertralina', '90 dias', '1x ao dia', 7),
('0,5mg', 'Uso apenas se necessário para insônia', '2026-04-14', 'Clonazepam', '30 dias', 'À noite', 7),
('850mg', 'Reavaliar glicemia em 30 dias', '2026-04-17', 'Metformina', 'Contínuo', '2x ao dia', 8),
('500mg', 'Completar o ciclo mesmo com melhora', '2026-03-26', 'Amoxicilina', '7 dias', '3x ao dia', 9),
('50mg', 'Evitar uso frequente (>2x/semana)', '2026-06-20', 'Sumatriptano', 'Uso contínuo', 'Quando necessário', 10),
('1 gota', 'Reforçar higiene ocular', '2027-03-21', 'Colírio Lubrificante', '30 dias', '4x ao dia', 11),
('500mg', 'Retornar se sintomas persistirem', '2026-03-29', 'Azitromicina', '5 dias', '1x ao dia', 12),
('500mg', 'Ingerir bastante água durante o tratamento', '2026-04-01', 'Ciprofloxacino', '7 dias', '2x ao dia', 13),
('100mg', 'Pode alterar a coloração da urina', '2026-03-28', 'Fenazopiridina', '3 dias', '3x ao dia', 13);

-- Registros de pagamentos
INSERT INTO pagamentos (id_consulta, numero_recibo, metodo_pagamento, data_pagamento, valor_total, status_pagamento, desconto) VALUES
(1, 'REC-2026-0001', 'pix', '2026-03-05', 250.00, 'pago', 0),
(2, 'REC-2026-0002', 'cartao', '2026-03-06', 220.00, 'pago', 0),
(3, 'REC-2026-0003', 'dinheiro', '2026-03-07', 180.00, 'pago', 0),
(4, 'REC-2026-0004', 'pix', '2026-03-10', 150.00, 'pago', 0),
(5, 'REC-2026-0005', 'cartao', '2026-03-11', 210.00, 'pago', 0),
(7, 'REC-2026-0006', 'pix', '2026-03-13', 200.00, 'pago', 0),
(8, 'REC-2026-0007', 'cartao', '2026-03-14', 260.00, 'pago', 0),
(9, NULL, NULL, NULL, 230.00, 'pendente', 0),
(10, NULL, NULL, NULL, 150.00, 'cancelado', 0),
(11, 'REC-2026-0008', 'dinheiro', '2026-03-19', 180.00, 'pago', 0),
(12, 'REC-2026-0009', 'cartao', '2026-03-20', 270.00, 'pago', 20.00),
(13, 'REC-2026-0010', 'pix', '2026-03-21', 190.00, 'pago', 0),
(14, NULL, NULL, NULL, 195.00, 'pendente', 0),
(15, 'REC-2026-0011', 'cartao', '2026-03-25', 215.00, 'pago', 0);

-- Atualizar chaves primarias para NOT NULL
USE clinica_care;
ALTER TABLE especialidades MODIFY COLUMN id_especialidade INT NOT NULL AUTO_INCREMENT;
ALTER TABLE medicos        MODIFY COLUMN CRM VARCHAR(20) NOT NULL;
ALTER TABLE pacientes      MODIFY COLUMN cpf_paciente VARCHAR(14) NOT NULL;
ALTER TABLE consultas      MODIFY COLUMN id_consulta INT NOT NULL AUTO_INCREMENT;
ALTER TABLE prontuarios    MODIFY COLUMN id_prontuario INT NOT NULL AUTO_INCREMENT;
ALTER TABLE pagamentos     MODIFY COLUMN id_pagamento INT NOT NULL AUTO_INCREMENT;
ALTER TABLE prescricoes    MODIFY COLUMN id_prescricao INT NOT NULL AUTO_INCREMENT;


-- Paciente cancelou uma consulta que estava agendada
UPDATE consultas
SET status_consulta = 'cancelada'
WHERE id_consulta = 17;

-- Reajuste de 5% no valor da consulta de Cardiologia
UPDATE especialidades
SET valor_especialidade = ROUND(valor_especialidade * 1.05, 2)
WHERE id_especialidade = 1; 

-- Confirmação de pagamento pendente
UPDATE pagamentos
SET status_pagamento = 'pago', numero_recibo = 'REC-2026-0012',
    metodo_pagamento = 'pix', data_pagamento = '2026-03-19'
WHERE id_consulta = 9;
 
 
-- Quantidade de consultas por especialidade
SELECT e.nome_especialidade, COUNT(c.id_consulta) AS total_consultas
FROM especialidades e
LEFT JOIN consultas c ON c.id_especialidade = e.id_especialidade
GROUP BY e.nome_especialidade
ORDER BY total_consultas DESC;
 
-- Faturamento total por médico 
SELECT m.nome, SUM(c.valor_consulta) AS faturamento_total
FROM medicos m
JOIN consultas c ON c.CRM = m.CRM
WHERE c.status_consulta = 'realizada'
GROUP BY m.nome
ORDER BY faturamento_total DESC;
 
-- Valor médio de consulta por status
SELECT status_consulta, ROUND(AVG(valor_consulta), 2) AS valor_medio
FROM consultas
GROUP BY status_consulta;
 
-- Maior e menor valor de consulta por especialidade
SELECT e.nome_especialidade,
       MAX(c.valor_consulta) AS maior_valor,
       MIN(c.valor_consulta) AS menor_valor
FROM especialidades e
JOIN consultas c ON c.id_especialidade = e.id_especialidade
GROUP BY e.nome_especialidade;
 
-- Quantidade de pacientes por tipo de plano
SELECT tipo_plano, COUNT(*) AS total_pacientes
FROM pacientes
GROUP BY tipo_plano;
 
 
-- Consultas com dados do paciente e do médico
SELECT c.id_consulta, p.nome AS paciente, m.nome AS medico,
       e.nome_especialidade, c.data_consulta, c.status_consulta
FROM consultas c
INNER JOIN pacientes p ON p.cpf_paciente = c.cpf_paciente
INNER JOIN medicos m ON m.CRM = c.CRM
INNER JOIN especialidades e ON e.id_especialidade = c.id_especialidade
ORDER BY c.data_consulta;
 
-- Todos os pacientes e suas consultas 
SELECT p.nome AS paciente, c.id_consulta, c.data_consulta, c.status_consulta
FROM pacientes p
LEFT JOIN consultas c ON c.cpf_paciente = p.cpf_paciente
ORDER BY p.nome;
 
-- Prescrições com dados do prontuário e do paciente
SELECT pr.nome_medicamento, pr.dosagem, pt.diagnostico,
       pac.nome AS paciente, pac.tipo_plano
FROM prescricoes pr
INNER JOIN prontuarios pt ON pt.id_prontuario = pr.id_prontuario
INNER JOIN consultas c ON c.id_consulta = pt.id_consulta
INNER JOIN pacientes pac ON pac.cpf_paciente = c.cpf_paciente
ORDER BY pac.nome;
 
-- Consultas realizadas e status do pagamento 
SELECT c.id_consulta, p.nome AS paciente, c.valor_consulta,
       pg.status_pagamento, pg.metodo_pagamento
FROM consultas c
LEFT JOIN pagamentos pg ON pg.id_consulta = c.id_consulta
INNER JOIN pacientes p ON p.cpf_paciente = c.cpf_paciente
WHERE c.status_consulta = 'realizada'
ORDER BY pg.status_pagamento;
 
-- Médicos e suas especialidades 
SELECT m.nome AS medico, e.nome_especialidade
FROM medico_especialidade me
INNER JOIN medicos m ON m.CRM = me.CRM
INNER JOIN especialidades e ON e.id_especialidade = me.id_especialidade
ORDER BY m.nome;