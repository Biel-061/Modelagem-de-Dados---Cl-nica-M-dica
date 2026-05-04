-- ============================================================
--  BANCO DE DADOS: Clínica Médica
--  Versão: SQLite
-- ============================================================

PRAGMA foreign_keys = ON;


-- ============================================================
--  TABELAS
-- ============================================================

CREATE TABLE IF NOT EXISTS Especialidade (
  id_especialidade INTEGER PRIMARY KEY AUTOINCREMENT,
  nome             TEXT    NOT NULL,
  descricao        TEXT
);

CREATE TABLE IF NOT EXISTS Medico (
  id_medico        INTEGER PRIMARY KEY AUTOINCREMENT,
  nome             TEXT    NOT NULL,
  crm              TEXT    NOT NULL UNIQUE,
  telefone         TEXT,
  email            TEXT,
  id_especialidade INTEGER NOT NULL,
  FOREIGN KEY (id_especialidade) REFERENCES Especialidade(id_especialidade)
);

CREATE TABLE IF NOT EXISTS Paciente (
  id_paciente INTEGER PRIMARY KEY AUTOINCREMENT,
  nome        TEXT    NOT NULL,
  cpf         TEXT    NOT NULL UNIQUE,
  data_nasc   TEXT    NOT NULL,
  sexo        TEXT    NOT NULL CHECK(sexo IN ('M','F','Outro')),
  telefone    TEXT,
  email       TEXT,
  endereco    TEXT
);

CREATE TABLE IF NOT EXISTS Convenio (
  id_convenio INTEGER PRIMARY KEY AUTOINCREMENT,
  nome        TEXT NOT NULL,
  cobertura   TEXT
);

CREATE TABLE IF NOT EXISTS Paciente_Convenio (
  id_paciente     INTEGER NOT NULL,
  id_convenio     INTEGER NOT NULL,
  numero_carteira TEXT,
  validade        TEXT,
  PRIMARY KEY (id_paciente, id_convenio),
  FOREIGN KEY (id_paciente) REFERENCES Paciente(id_paciente),
  FOREIGN KEY (id_convenio) REFERENCES Convenio(id_convenio)
);

CREATE TABLE IF NOT EXISTS Consulta (
  id_consulta      INTEGER PRIMARY KEY AUTOINCREMENT,
  id_paciente      INTEGER NOT NULL,
  id_medico        INTEGER NOT NULL,
  data_consulta    TEXT    NOT NULL,
  tipo             TEXT    NOT NULL DEFAULT 'Presencial'
                           CHECK(tipo IN ('Presencial','Telemedicina')),
  status           TEXT    NOT NULL DEFAULT 'Agendada'
                           CHECK(status IN ('Agendada','Realizada','Cancelada')),
  queixa_principal TEXT,
  observacoes      TEXT,
  FOREIGN KEY (id_paciente) REFERENCES Paciente(id_paciente),
  FOREIGN KEY (id_medico)   REFERENCES Medico(id_medico)
);

CREATE TABLE IF NOT EXISTS Diagnostico (
  id_diagnostico INTEGER PRIMARY KEY AUTOINCREMENT,
  id_consulta    INTEGER NOT NULL UNIQUE,
  cid10          TEXT,
  descricao      TEXT NOT NULL,
  FOREIGN KEY (id_consulta) REFERENCES Consulta(id_consulta)
);

CREATE TABLE IF NOT EXISTS Medicamento (
  id_medicamento  INTEGER PRIMARY KEY AUTOINCREMENT,
  nome            TEXT NOT NULL,
  principio_ativo TEXT,
  fabricante      TEXT
);

CREATE TABLE IF NOT EXISTS Prescricao (
  id_prescricao  INTEGER PRIMARY KEY AUTOINCREMENT,
  id_consulta    INTEGER NOT NULL,
  id_medicamento INTEGER NOT NULL,
  dosagem        TEXT    NOT NULL,
  frequencia     TEXT    NOT NULL,
  duracao_dias   INTEGER,
  FOREIGN KEY (id_consulta)    REFERENCES Consulta(id_consulta),
  FOREIGN KEY (id_medicamento) REFERENCES Medicamento(id_medicamento)
);

CREATE TABLE IF NOT EXISTS Exame (
  id_exame     INTEGER PRIMARY KEY AUTOINCREMENT,
  id_consulta  INTEGER NOT NULL,
  tipo         TEXT    NOT NULL,
  solicitado_em TEXT   NOT NULL DEFAULT (datetime('now')),
  resultado    TEXT,
  status       TEXT    NOT NULL DEFAULT 'Solicitado'
                       CHECK(status IN ('Solicitado','Realizado','Cancelado')),
  FOREIGN KEY (id_consulta) REFERENCES Consulta(id_consulta)
);


-- ============================================================
--  INSERÇÃO DE DADOS
-- ============================================================

INSERT INTO Especialidade (nome, descricao) VALUES
  ('Clínica Geral',   'Atendimento geral e triagem'),
  ('Cardiologia',     'Doenças do coração e sistema cardiovascular'),
  ('Dermatologia',    'Doenças da pele, cabelo e unhas'),
  ('Pediatria',       'Saúde de crianças e adolescentes'),
  ('Ortopedia',       'Sistema musculoesquelético'),
  ('Neurologia',      'Sistema nervoso central e periférico');

INSERT INTO Medico (nome, crm, telefone, email, id_especialidade) VALUES
  ('Dra. Ana Paula Ramos',  'CRM/GO-12345', '(62) 99100-0001', 'ana.ramos@clinica.com',    1),
  ('Dr. Carlos Mendes',     'CRM/GO-23456', '(62) 99100-0002', 'carlos.mendes@clinica.com', 2),
  ('Dra. Fernanda Lima',    'CRM/GO-34567', '(62) 99100-0003', 'fernanda.lima@clinica.com', 3),
  ('Dr. Roberto Souza',     'CRM/GO-45678', '(62) 99100-0004', 'roberto.souza@clinica.com', 4),
  ('Dra. Juliana Costa',    'CRM/GO-56789', '(62) 99100-0005', 'juliana.costa@clinica.com', 5),
  ('Dr. Marcelo Ferreira',  'CRM/GO-67890', '(62) 99100-0006', 'marcelo.f@clinica.com',     6);

INSERT INTO Paciente (nome, cpf, data_nasc, sexo, telefone, email, endereco) VALUES
  ('Lucas Oliveira',   '111.222.333-44', '1990-03-15', 'M', '(62) 98800-1111', 'lucas@email.com',   'Rua das Flores, 10 - Goiania/GO'),
  ('Mariana Santos',   '222.333.444-55', '1985-07-22', 'F', '(62) 98800-2222', 'mariana@email.com', 'Av. Brasil, 200 - Goiania/GO'),
  ('Pedro Alves',      '333.444.555-66', '2000-11-05', 'M', '(62) 98800-3333', 'pedro@email.com',   'Rua XV, 55 - Aparecida de Goiania/GO'),
  ('Carla Rocha',      '444.555.666-77', '1978-01-30', 'F', '(62) 98800-4444', 'carla@email.com',   'Setor Central, 88 - Goiania/GO'),
  ('Bruno Cardoso',    '555.666.777-88', '2012-06-18', 'M', '(62) 98800-5555', 'bruno@email.com',   'Rua Ipe, 33 - Trindade/GO'),
  ('Sofia Nascimento', '666.777.888-99', '1995-09-09', 'F', '(62) 98800-6666', 'sofia@email.com',   'Rua C, 77 - Goiania/GO');

INSERT INTO Convenio (nome, cobertura) VALUES
  ('UniMed',         'Consultas, exames, internacoes'),
  ('Bradesco Saude', 'Consultas e exames laboratoriais'),
  ('Particular',     'Pagamento direto');

INSERT INTO Paciente_Convenio VALUES
  (1, 1, 'UNI-0001-A', '2026-12-31'),
  (2, 2, 'BRA-0002-B', '2026-06-30'),
  (3, 3, NULL,          NULL),
  (4, 1, 'UNI-0004-C', '2025-12-31'),
  (5, 2, 'BRA-0005-D', '2027-01-01'),
  (6, 3, NULL,          NULL);

INSERT INTO Consulta (id_paciente, id_medico, data_consulta, tipo, status, queixa_principal) VALUES
  (1, 1, '2025-01-10 09:00:00', 'Presencial',   'Realizada',  'Dor de cabeca frequente'),
  (2, 2, '2025-01-12 10:30:00', 'Presencial',   'Realizada',  'Palpitacoes cardiacas'),
  (3, 3, '2025-01-15 14:00:00', 'Presencial',   'Realizada',  'Manchas na pele'),
  (4, 1, '2025-01-20 08:30:00', 'Telemedicina', 'Realizada',  'Febre e dor de garganta'),
  (5, 4, '2025-02-01 11:00:00', 'Presencial',   'Realizada',  'Dor no joelho'),
  (6, 6, '2025-02-05 15:30:00', 'Presencial',   'Realizada',  'Formigamento nos membros'),
  (1, 2, '2025-02-10 09:00:00', 'Presencial',   'Agendada',   'Retorno cardiologico'),
  (3, 3, '2025-02-15 13:00:00', 'Presencial',   'Cancelada',  'Revisao de tratamento');

INSERT INTO Diagnostico (id_consulta, cid10, descricao) VALUES
  (1, 'G43.0', 'Enxaqueca sem aura'),
  (2, 'I49.9', 'Arritmia cardiaca nao especificada'),
  (3, 'L30.9', 'Dermatite nao especificada'),
  (4, 'J02.9', 'Faringite aguda nao especificada'),
  (5, 'M23.2', 'Lesao do menisco por ruptura antiga'),
  (6, 'G62.9', 'Polineuropatia nao especificada');

INSERT INTO Medicamento (nome, principio_ativo, fabricante) VALUES
  ('Imigrana 50mg',    'Sumatriptana',      'GSK'),
  ('Propranolol 40mg', 'Propranolol',       'Generico'),
  ('Hidrocortisona 1%','Hidrocortisona',    'Eurofarma'),
  ('Amoxicilina 500mg','Amoxicilina',       'EMS'),
  ('Diclofenaco 50mg', 'Diclofenaco sodico','Medley'),
  ('Vitamina B12',     'Cianocobalamina',   'Sanavita');

INSERT INTO Prescricao (id_consulta, id_medicamento, dosagem, frequencia, duracao_dias) VALUES
  (1, 1, '50mg',       '1 comprimido ao inicio da crise',    NULL),
  (2, 2, '40mg',       '1 comprimido 2x ao dia',             30),
  (3, 3, 'Uso topico', 'Aplicar 2x ao dia',                  14),
  (4, 4, '500mg',      '1 capsula 3x ao dia',                7),
  (5, 5, '50mg',       '1 comprimido 2x ao dia com comida',  5),
  (6, 6, '1000mcg',    '1 comprimido ao dia',                30);

INSERT INTO Exame (id_consulta, tipo, solicitado_em, resultado, status) VALUES
  (1, 'Ressonancia Magnetica do Cranio', '2025-01-10 09:30:00', 'Sem alteracoes estruturais significativas.', 'Realizado'),
  (2, 'Eletrocardiograma',               '2025-01-12 11:00:00', 'Extrassistoles ventriculares isoladas.',     'Realizado'),
  (2, 'Ecocardiograma',                  '2025-01-12 11:05:00', NULL,                                         'Solicitado'),
  (3, 'Biopsia de Pele',                 '2025-01-15 14:30:00', 'Processo inflamatorio inespecifico.',        'Realizado'),
  (5, 'Raio-X do Joelho',                '2025-02-01 11:20:00', 'Estreitamento do espaco articular medial.',  'Realizado'),
  (6, 'Eletroneuromiografia',            '2025-02-05 16:00:00', NULL,                                         'Solicitado');


-- ============================================================
--  CONSULTAS (SELECT)
-- ============================================================

-- 1. Listar todos os pacientes
SELECT
  id_paciente,
  nome,
  cpf,
  data_nasc,
  sexo,
  telefone
FROM Paciente
ORDER BY nome;


-- 2. Médicos com suas especialidades
SELECT
  m.id_medico,
  m.nome        AS medico,
  m.crm,
  e.nome        AS especialidade,
  m.email
FROM Medico m
JOIN Especialidade e ON m.id_especialidade = e.id_especialidade
ORDER BY e.nome, m.nome;


-- 3. Consultas realizadas (paciente + médico + especialidade)
SELECT
  c.id_consulta,
  c.data_consulta,
  p.nome  AS paciente,
  m.nome  AS medico,
  e.nome  AS especialidade,
  c.tipo,
  c.status,
  c.queixa_principal
FROM Consulta c
JOIN Paciente      p ON c.id_paciente      = p.id_paciente
JOIN Medico        m ON c.id_medico        = m.id_medico
JOIN Especialidade e ON m.id_especialidade = e.id_especialidade
WHERE c.status = 'Realizada'
ORDER BY c.data_consulta;


-- 4. Histórico completo do paciente (id = 1)
SELECT
  c.data_consulta,
  m.nome  AS medico,
  e.nome  AS especialidade,
  c.queixa_principal,
  d.cid10,
  d.descricao AS diagnostico
FROM Consulta c
JOIN Medico        m ON c.id_medico        = m.id_medico
JOIN Especialidade e ON m.id_especialidade = e.id_especialidade
LEFT JOIN Diagnostico d ON c.id_consulta   = d.id_consulta
WHERE c.id_paciente = 1
ORDER BY c.data_consulta;


-- 5. Prescrições por consulta
SELECT
  c.id_consulta,
  c.data_consulta,
  p.nome   AS paciente,
  med.nome AS medicamento,
  med.principio_ativo,
  pr.dosagem,
  pr.frequencia,
  pr.duracao_dias
FROM Prescricao pr
JOIN Consulta    c   ON pr.id_consulta    = c.id_consulta
JOIN Paciente    p   ON c.id_paciente     = p.id_paciente
JOIN Medicamento med ON pr.id_medicamento = med.id_medicamento
ORDER BY c.data_consulta;


-- 6. Exames pendentes (status = Solicitado)
SELECT
  ex.id_exame,
  ex.solicitado_em,
  p.nome AS paciente,
  m.nome AS medico_solicitante,
  ex.tipo AS tipo_exame
FROM Exame ex
JOIN Consulta c ON ex.id_consulta = c.id_consulta
JOIN Paciente p ON c.id_paciente  = p.id_paciente
JOIN Medico   m ON c.id_medico    = m.id_medico
WHERE ex.status = 'Solicitado'
ORDER BY ex.solicitado_em;


-- 7. Total de consultas por médico
SELECT
  m.nome AS medico,
  e.nome AS especialidade,
  COUNT(c.id_consulta) AS total_consultas
FROM Medico m
JOIN Especialidade e ON m.id_especialidade = e.id_especialidade
LEFT JOIN Consulta  c ON m.id_medico       = c.id_medico
GROUP BY m.id_medico, m.nome, e.nome
ORDER BY total_consultas DESC;


-- 8. Pacientes e seus convênios
SELECT
  p.nome  AS paciente,
  cv.nome AS convenio,
  pc.numero_carteira,
  pc.validade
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


-- 10. Consultas canceladas
SELECT
  c.data_consulta,
  p.nome AS paciente,
  m.nome AS medico,
  c.queixa_principal
FROM Consulta c
JOIN Paciente p ON c.id_paciente = p.id_paciente
JOIN Medico   m ON c.id_medico   = m.id_medico
WHERE c.status = 'Cancelada'
ORDER BY c.data_consulta;
