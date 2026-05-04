-- ============================================================
--  BANCO DE DADOS: Clínica Médica
--  Modelagem de Dados — Trabalho Acadêmico
-- ============================================================

-- Criação e seleção do banco
CREATE DATABASE IF NOT EXISTS CLINICA_MEDICA
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE CLINICA_MEDICA;


-- ============================================================
--  TABELAS
-- ============================================================

-- 1. Especialidade
CREATE TABLE Especialidade (
  id_especialidade INT          AUTO_INCREMENT PRIMARY KEY,
  nome             VARCHAR(100) NOT NULL,
  descricao        VARCHAR(255)
);

-- 2. Médico
CREATE TABLE Medico (
  id_medico        INT          AUTO_INCREMENT PRIMARY KEY,
  nome             VARCHAR(150) NOT NULL,
  crm              VARCHAR(20)  NOT NULL UNIQUE,
  telefone         VARCHAR(20),
  email            VARCHAR(150),
  id_especialidade INT          NOT NULL,
  FOREIGN KEY (id_especialidade) REFERENCES Especialidade(id_especialidade)
);

-- 3. Paciente
CREATE TABLE Paciente (
  id_paciente  INT          AUTO_INCREMENT PRIMARY KEY,
  nome         VARCHAR(150) NOT NULL,
  cpf          VARCHAR(14)  NOT NULL UNIQUE,
  data_nasc    DATE         NOT NULL,
  sexo         ENUM('M','F','Outro') NOT NULL,
  telefone     VARCHAR(20),
  email        VARCHAR(150),
  endereco     VARCHAR(255)
);

-- 4. Convênio
CREATE TABLE Convenio (
  id_convenio INT          AUTO_INCREMENT PRIMARY KEY,
  nome        VARCHAR(100) NOT NULL,
  cobertura   VARCHAR(255)
);

-- 5. Paciente_Convenio (associação N:N)
CREATE TABLE Paciente_Convenio (
  id_paciente INT NOT NULL,
  id_convenio INT NOT NULL,
  numero_carteira VARCHAR(30),
  validade        DATE,
  PRIMARY KEY (id_paciente, id_convenio),
  FOREIGN KEY (id_paciente) REFERENCES Paciente(id_paciente),
  FOREIGN KEY (id_convenio) REFERENCES Convenio(id_convenio)
);

-- 6. Consulta
CREATE TABLE Consulta (
  id_consulta      INT          AUTO_INCREMENT PRIMARY KEY,
  id_paciente      INT          NOT NULL,
  id_medico        INT          NOT NULL,
  data_consulta    DATETIME     NOT NULL,
  tipo             ENUM('Presencial','Telemedicina') DEFAULT 'Presencial',
  status           ENUM('Agendada','Realizada','Cancelada') DEFAULT 'Agendada',
  queixa_principal VARCHAR(255),
  observacoes      TEXT,
  FOREIGN KEY (id_paciente) REFERENCES Paciente(id_paciente),
  FOREIGN KEY (id_medico)   REFERENCES Medico(id_medico)
);

-- 7. Diagnóstico
CREATE TABLE Diagnostico (
  id_diagnostico INT          AUTO_INCREMENT PRIMARY KEY,
  id_consulta    INT          NOT NULL UNIQUE,
  cid10          VARCHAR(10),
  descricao      TEXT         NOT NULL,
  FOREIGN KEY (id_consulta) REFERENCES Consulta(id_consulta)
);

-- 8. Medicamento
CREATE TABLE Medicamento (
  id_medicamento INT          AUTO_INCREMENT PRIMARY KEY,
  nome           VARCHAR(150) NOT NULL,
  principio_ativo VARCHAR(150),
  fabricante     VARCHAR(100)
);

-- 9. Prescricao
CREATE TABLE Prescricao (
  id_prescricao  INT          AUTO_INCREMENT PRIMARY KEY,
  id_consulta    INT          NOT NULL,
  id_medicamento INT          NOT NULL,
  dosagem        VARCHAR(100) NOT NULL,
  frequencia     VARCHAR(100) NOT NULL,
  duracao_dias   INT,
  FOREIGN KEY (id_consulta)    REFERENCES Consulta(id_consulta),
  FOREIGN KEY (id_medicamento) REFERENCES Medicamento(id_medicamento)
);

-- 10. Exame
CREATE TABLE Exame (
  id_exame    INT          AUTO_INCREMENT PRIMARY KEY,
  id_consulta INT          NOT NULL,
  tipo        VARCHAR(100) NOT NULL,
  solicitado_em DATETIME   NOT NULL DEFAULT CURRENT_TIMESTAMP,
  resultado   TEXT,
  status      ENUM('Solicitado','Realizado','Cancelado') DEFAULT 'Solicitado',
  FOREIGN KEY (id_consulta) REFERENCES Consulta(id_consulta)
);


-- ============================================================
--  INSERÇÃO DE DADOS
-- ============================================================

-- Especialidades
INSERT INTO Especialidade (nome, descricao) VALUES
  ('Clínica Geral',    'Atendimento geral e triagem'),
  ('Cardiologia',      'Doenças do coração e sistema cardiovascular'),
  ('Dermatologia',     'Doenças da pele, cabelo e unhas'),
  ('Pediatria',        'Saúde de crianças e adolescentes'),
  ('Ortopedia',        'Sistema musculoesquelético'),
  ('Neurologia',       'Sistema nervoso central e periférico');

-- Médicos
INSERT INTO Medico (nome, crm, telefone, email, id_especialidade) VALUES
  ('Dra. Ana Paula Ramos',    'CRM/GO-12345', '(62) 99100-0001', 'ana.ramos@clinica.com',    1),
  ('Dr. Carlos Mendes',       'CRM/GO-23456', '(62) 99100-0002', 'carlos.mendes@clinica.com', 2),
  ('Dra. Fernanda Lima',      'CRM/GO-34567', '(62) 99100-0003', 'fernanda.lima@clinica.com', 3),
  ('Dr. Roberto Souza',       'CRM/GO-45678', '(62) 99100-0004', 'roberto.souza@clinica.com', 4),
  ('Dra. Juliana Costa',      'CRM/GO-56789', '(62) 99100-0005', 'juliana.costa@clinica.com', 5),
  ('Dr. Marcelo Ferreira',    'CRM/GO-67890', '(62) 99100-0006', 'marcelo.f@clinica.com',     6);

-- Pacientes
INSERT INTO Paciente (nome, cpf, data_nasc, sexo, telefone, email, endereco) VALUES
  ('Lucas Oliveira',    '111.222.333-44', '1990-03-15', 'M', '(62) 98800-1111', 'lucas@email.com',    'Rua das Flores, 10 — Goiânia/GO'),
  ('Mariana Santos',   '222.333.444-55', '1985-07-22', 'F', '(62) 98800-2222', 'mariana@email.com',  'Av. Brasil, 200 — Goiânia/GO'),
  ('Pedro Alves',      '333.444.555-66', '2000-11-05', 'M', '(62) 98800-3333', 'pedro@email.com',    'Rua XV, 55 — Aparecida de Goiânia/GO'),
  ('Carla Rocha',      '444.555.666-77', '1978-01-30', 'F', '(62) 98800-4444', 'carla@email.com',    'Setor Central, 88 — Goiânia/GO'),
  ('Bruno Cardoso',    '555.666.777-88', '2012-06-18', 'M', '(62) 98800-5555', 'bruno@email.com',    'Rua Ipê, 33 — Trindade/GO'),
  ('Sofia Nascimento', '666.777.888-99', '1995-09-09', 'F', '(62) 98800-6666', 'sofia@email.com',    'Rua C, 77 — Goiânia/GO');

-- Convênios
INSERT INTO Convenio (nome, cobertura) VALUES
  ('UniMed',        'Consultas, exames, internações'),
  ('Bradesco Saúde','Consultas e exames laboratoriais'),
  ('Particular',    'Pagamento direto');

-- Paciente × Convênio
INSERT INTO Paciente_Convenio VALUES
  (1, 1, 'UNI-0001-A', '2026-12-31'),
  (2, 2, 'BRA-0002-B', '2026-06-30'),
  (3, 3, NULL,          NULL),
  (4, 1, 'UNI-0004-C', '2025-12-31'),
  (5, 2, 'BRA-0005-D', '2027-01-01'),
  (6, 3, NULL,          NULL);

-- Consultas
INSERT INTO Consulta (id_paciente, id_medico, data_consulta, tipo, status, queixa_principal) VALUES
  (1, 1, '2025-01-10 09:00:00', 'Presencial',   'Realizada',  'Dor de cabeça frequente'),
  (2, 2, '2025-01-12 10:30:00', 'Presencial',   'Realizada',  'Palpitações cardíacas'),
  (3, 3, '2025-01-15 14:00:00', 'Presencial',   'Realizada',  'Manchas na pele'),
  (4, 1, '2025-01-20 08:30:00', 'Telemedicina', 'Realizada',  'Febre e dor de garganta'),
  (5, 4, '2025-02-01 11:00:00', 'Presencial',   'Realizada',  'Dor no joelho'),
  (6, 6, '2025-02-05 15:30:00', 'Presencial',   'Realizada',  'Formigamento nos membros'),
  (1, 2, '2025-02-10 09:00:00', 'Presencial',   'Agendada',   'Retorno cardiológico'),
  (3, 3, '2025-02-15 13:00:00', 'Presencial',   'Cancelada',  'Revisão de tratamento');

-- Diagnósticos
INSERT INTO Diagnostico (id_consulta, cid10, descricao) VALUES
  (1, 'G43.0', 'Enxaqueca sem aura'),
  (2, 'I49.9', 'Arritmia cardíaca não especificada'),
  (3, 'L30.9', 'Dermatite não especificada'),
  (4, 'J02.9', 'Faringite aguda não especificada'),
  (5, 'M23.2', 'Lesão do menisco por ruptura antiga'),
  (6, 'G62.9', 'Polineuropatia não especificada');

-- Medicamentos
INSERT INTO Medicamento (nome, principio_ativo, fabricante) VALUES
  ('Imigrana 50mg',   'Sumatriptana',     'GSK'),
  ('Propranolol 40mg','Propranolol',       'Genérico'),
  ('Hidrocortisona 1%','Hidrocortisona',   'Eurofarma'),
  ('Amoxicilina 500mg','Amoxicilina',      'EMS'),
  ('Diclofenaco 50mg', 'Diclofenaco sódico','Medley'),
  ('Vitamina B12',     'Cianocobalamina',  'Sanavita');

-- Prescrições
INSERT INTO Prescricao (id_consulta, id_medicamento, dosagem, frequencia, duracao_dias) VALUES
  (1, 1, '50mg', '1 comprimido ao início da crise',  NULL),
  (2, 2, '40mg', '1 comprimido 2x ao dia',           30),
  (3, 3, 'Uso tópico', 'Aplicar 2x ao dia',           14),
  (4, 4, '500mg', '1 cápsula 3x ao dia',              7),
  (5, 5, '50mg', '1 comprimido 2x ao dia (com comida)', 5),
  (6, 6, '1000mcg', '1 comprimido ao dia',            30);

-- Exames
INSERT INTO Exame (id_consulta, tipo, solicitado_em, resultado, status) VALUES
  (1, 'Ressonância Magnética do Crânio', '2025-01-10 09:30:00', 'Sem alterações estruturais significativas.', 'Realizado'),
  (2, 'Eletrocardiograma',               '2025-01-12 11:00:00', 'Extrassístoles ventriculares isoladas.',     'Realizado'),
  (2, 'Ecocardiograma',                  '2025-01-12 11:05:00', NULL,                                         'Solicitado'),
  (3, 'Biópsia de Pele',                 '2025-01-15 14:30:00', 'Processo inflamatório inespecífico.',        'Realizado'),
  (5, 'Raio-X do Joelho',                '2025-02-01 11:20:00', 'Estreitamento do espaço articular medial.',  'Realizado'),
  (6, 'Eletroneuromiografia',            '2025-02-05 16:00:00', NULL,                                         'Solicitado');


-- ============================================================
--  CONSULTAS (SELECT)
-- ============================================================

-- 1. Listar todos os pacientes
SELECT
  id_paciente,
  nome,
  cpf,
  DATE_FORMAT(data_nasc, '%d/%m/%Y') AS data_nascimento,
  sexo,
  telefone
FROM Paciente
ORDER BY nome;


-- 2. Listar todos os médicos com suas especialidades
SELECT
  m.id_medico,
  m.nome         AS medico,
  m.crm,
  e.nome         AS especialidade,
  m.email
FROM Medico m
JOIN Especialidade e ON m.id_especialidade = e.id_especialidade
ORDER BY e.nome, m.nome;


-- 3. Consultas realizadas com dados do paciente e médico
SELECT
  c.id_consulta,
  DATE_FORMAT(c.data_consulta, '%d/%m/%Y %H:%i') AS data_hora,
  p.nome  AS paciente,
  m.nome  AS medico,
  e.nome  AS especialidade,
  c.tipo,
  c.status,
  c.queixa_principal
FROM Consulta c
JOIN Paciente     p ON c.id_paciente = p.id_paciente
JOIN Medico       m ON c.id_medico   = m.id_medico
JOIN Especialidade e ON m.id_especialidade = e.id_especialidade
WHERE c.status = 'Realizada'
ORDER BY c.data_consulta;


-- 4. Histórico completo de um paciente (id = 1)
SELECT
  DATE_FORMAT(c.data_consulta, '%d/%m/%Y') AS data,
  m.nome  AS medico,
  e.nome  AS especialidade,
  c.queixa_principal,
  d.cid10,
  d.descricao AS diagnostico
FROM Consulta c
JOIN Medico       m ON c.id_medico   = m.id_medico
JOIN Especialidade e ON m.id_especialidade = e.id_especialidade
LEFT JOIN Diagnostico d ON c.id_consulta = d.id_consulta
WHERE c.id_paciente = 1
ORDER BY c.data_consulta;


-- 5. Prescrições por consulta (com nome do medicamento)
SELECT
  c.id_consulta,
  DATE_FORMAT(c.data_consulta, '%d/%m/%Y') AS data,
  p.nome  AS paciente,
  med.nome AS medicamento,
  med.principio_ativo,
  pr.dosagem,
  pr.frequencia,
  pr.duracao_dias
FROM Prescricao pr
JOIN Consulta   c   ON pr.id_consulta    = c.id_consulta
JOIN Paciente   p   ON c.id_paciente     = p.id_paciente
JOIN Medicamento med ON pr.id_medicamento = med.id_medicamento
ORDER BY c.data_consulta;


-- 6. Exames solicitados ainda pendentes
SELECT
  ex.id_exame,
  DATE_FORMAT(ex.solicitado_em, '%d/%m/%Y') AS data_solicitacao,
  p.nome  AS paciente,
  m.nome  AS medico_solicitante,
  ex.tipo AS tipo_exame
FROM Exame ex
JOIN Consulta c ON ex.id_consulta = c.id_consulta
JOIN Paciente p ON c.id_paciente  = p.id_paciente
JOIN Medico   m ON c.id_medico    = m.id_medico
WHERE ex.status = 'Solicitado'
ORDER BY ex.solicitado_em;


-- 7. Quantidade de consultas por médico
SELECT
  m.nome AS medico,
  e.nome AS especialidade,
  COUNT(c.id_consulta) AS total_consultas
FROM Medico m
JOIN Especialidade e ON m.id_especialidade = e.id_especialidade
LEFT JOIN Consulta  c ON m.id_medico = c.id_medico
GROUP BY m.id_medico, m.nome, e.nome
ORDER BY total_consultas DESC;


-- 8. Pacientes e seus convênios
SELECT
  p.nome       AS paciente,
  cv.nome      AS convenio,
  pc.numero_carteira,
  DATE_FORMAT(pc.validade, '%d/%m/%Y') AS validade
FROM Paciente_Convenio pc
JOIN Paciente p  ON pc.id_paciente = p.id_paciente
JOIN Convenio cv ON pc.id_convenio = cv.id_convenio
ORDER BY p.nome;


-- 9. Diagnósticos mais frequentes
SELECT
  d.cid10,
  d.descricao,
  COUNT(*) AS ocorrencias
FROM Diagnostico d
GROUP BY d.cid10, d.descricao
ORDER BY ocorrencias DESC;


-- 10. Consultas canceladas no período
SELECT
  DATE_FORMAT(c.data_consulta, '%d/%m/%Y %H:%i') AS data_hora,
  p.nome AS paciente,
  m.nome AS medico,
  c.queixa_principal
FROM Consulta c
JOIN Paciente p ON c.id_paciente = p.id_paciente
JOIN Medico   m ON c.id_medico   = m.id_medico
WHERE c.status = 'Cancelada'
ORDER BY c.data_consulta;
