-- VELOZCAR - Banco de Dados

-- 1. Definição e Criação do Banco de Dados (DDL)

-- 1.2 Criar um esquema no MySQL que represente o banco de dados da concessionária

DROP DATABASE IF EXISTS velozcar;
CREATE DATABASE velozcar;
USE velozcar;

-- 1.3.Criar as tabelas de acordo com o modelo desenvolvido anteriormente 
-- que representa as entidades do modelo.

CREATE TABLE CLIENTE (
  cliente_id INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(120) NOT NULL,
  cpf VARCHAR(11) NOT NULL UNIQUE,
  data_nascimento DATE,
  telefone VARCHAR(20) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE,
  endereco VARCHAR(150) NOT NULL,
  cidade VARCHAR(80) NOT NULL,
  estado VARCHAR(2) NOT NULL,
  cep VARCHAR(8) NOT NULL,
  data_cadastro DATE NOT NULL,
  status VARCHAR(20) NOT NULL
) 

CREATE TABLE FUNCIONARIO (
  funcionario_id INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(120) NOT NULL,
  cpf VARCHAR(11) NOT NULL UNIQUE,
  matricula VARCHAR(20) NOT NULL UNIQUE,
  cargo VARCHAR(60) NOT NULL,
  telefone VARCHAR(20) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE,
  data_admissao DATE NOT NULL,
  salario DECIMAL(10,2) NOT NULL,
  status VARCHAR(20) NOT NULL,
  endereco VARCHAR(150) NOT NULL,
  cidade VARCHAR(80) NOT NULL
) 

CREATE TABLE VEICULO (
  veiculo_id INT PRIMARY KEY AUTO_INCREMENT,
  placa VARCHAR(8) NOT NULL UNIQUE,
  chassi VARCHAR(17) NOT NULL UNIQUE,
  renavam VARCHAR(11) NOT NULL UNIQUE,
  modelo VARCHAR(80) NOT NULL,
  marca VARCHAR(60) NOT NULL,
  cor VARCHAR(30) NOT NULL,
  ano_fabricacao INT NOT NULL,
  categoria VARCHAR(40) NOT NULL,
  valor_diaria DECIMAL(10,2) NOT NULL,
  status VARCHAR(20) NOT NULL,
  km_atual INT NOT NULL
) 

CREATE TABLE ALUGUEL (
  aluguel_id INT PRIMARY KEY AUTO_INCREMENT,
  cliente_id INT NOT NULL,
  funcionario_id INT NOT NULL,
  veiculo_id INT NOT NULL,
  data_inicio DATE NOT NULL,
  data_fim_prevista DATE NOT NULL,
  data_fim_real DATE NULL,
  valor_diaria DECIMAL(10,2) NOT NULL,
  valor_total DECIMAL(10,2) NOT NULL,
  status VARCHAR(20) NOT NULL,
  observacao VARCHAR(255),
  criado_em DATETIME NOT NULL,
  CONSTRAINT fk_aluguel_cliente FOREIGN KEY (cliente_id) REFERENCES CLIENTE(cliente_id),
  CONSTRAINT fk_aluguel_funcionario FOREIGN KEY (funcionario_id) REFERENCES FUNCIONARIO(funcionario_id),
  CONSTRAINT fk_aluguel_veiculo FOREIGN KEY (veiculo_id) REFERENCES VEICULO(veiculo_id)
) 

CREATE TABLE PAGAMENTO (
  pagamento_id INT PRIMARY KEY AUTO_INCREMENT,
  aluguel_id INT NOT NULL UNIQUE,
  valor_pago DECIMAL(10,2) NOT NULL,
  data_pagamento DATE NOT NULL,
  metodo VARCHAR(20) NOT NULL,
  status VARCHAR(20) NOT NULL,
  multa DECIMAL(10,2) NOT NULL DEFAULT 0,
  desconto DECIMAL(10,2) NOT NULL DEFAULT 0,
  numero_transacao VARCHAR(60),
  observacao VARCHAR(255),
  CONSTRAINT fk_pagamento_aluguel FOREIGN KEY (aluguel_id) REFERENCES ALUGUEL(aluguel_id)
) 

CREATE TABLE MANUTENCAO (
  manutencao_id INT PRIMARY KEY AUTO_INCREMENT,
  veiculo_id INT NOT NULL,
  funcionario_id INT NOT NULL,
  data_abertura DATE NOT NULL,
  data_inicio DATE NOT NULL,
  data_fim DATE NULL,
  descricao_servico VARCHAR(255) NOT NULL,
  custo DECIMAL(10,2) NOT NULL,
  status VARCHAR(20) NOT NULL,
  km_veiculo INT NOT NULL,
  observacao VARCHAR(255),
  CONSTRAINT fk_manutencao_veiculo FOREIGN KEY (veiculo_id) REFERENCES VEICULO(veiculo_id),
  CONSTRAINT fk_manutencao_funcionario FOREIGN KEY (funcionario_id) REFERENCES FUNCIONARIO(funcionario_id)
) 

CREATE TABLE SERVICO_ADICIONAL (
  servico_id INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(80) NOT NULL,
  descricao VARCHAR(255),
  valor_base DECIMAL(10,2) NOT NULL,
  categoria VARCHAR(40) NOT NULL,
  ativo VARCHAR(10) NOT NULL,
  criado_em DATETIME NOT NULL,
  atualizado_em DATETIME NULL
) 

CREATE TABLE ALUGUEL_SERVICO (
  aluguel_id INT NOT NULL,
  servico_id INT NOT NULL,
  quantidade INT NOT NULL,
  valor_unitario DECIMAL(10,2) NOT NULL,
  valor_total_item DECIMAL(10,2) NOT NULL,
  observacao VARCHAR(255),
  criado_em DATETIME NOT NULL,
  status_item VARCHAR(20) NOT NULL,
  PRIMARY KEY (aluguel_id, servico_id),
  CONSTRAINT fk_aluguel_servico_aluguel FOREIGN KEY (aluguel_id) REFERENCES ALUGUEL(aluguel_id),
  CONSTRAINT fk_aluguel_servico_servico FOREIGN KEY (servico_id) REFERENCES SERVICO_ADICIONAL(servico_id)
) 


-- 2. Inserção e Manipulação de Dados (DML)
-- 2.1. Inserir entre 10 a 15 registros (linhas) em cada tabela criada.
-- Dados fictícios gerados via LLM

INSERT INTO CLIENTE (cliente_id, nome, cpf, data_nascimento, telefone, email, endereco, cidade, estado, cep, data_cadastro, status) VALUES(1, 'Paulo Victor Lima', '12345678901', '2004-05-12', '81990000001', 'paulo1@velozcar.com', 'Rua das Flores, 100', 'Goiana', 'PE', '55900000', '2026-01-05', 'ativo'),
(2, 'Ana Beatriz Souza', '12345678902', '1998-03-21', '81990000002', 'ana2@velozcar.com', 'Av. Central, 245', 'Recife', 'PE', '50010000', '2026-01-10', 'ativo'),
(3, 'Carlos Henrique Alves', '12345678903', '1989-11-14', '81990000003', 'carlos3@velozcar.com', 'Rua 7 de Setembro, 87', 'Olinda', 'PE', '53010000', '2026-01-12', 'ativo'),
(4, 'Mariana Costa', '12345678904', '2000-07-30', '81990000004', 'mariana4@velozcar.com', 'Rua do Sol, 55', 'Jaboatão', 'PE', '54020000', '2026-01-15', 'ativo'),
(5, 'João Pedro Ferreira', '12345678905', '1995-09-09', '81990000005', 'joao5@velozcar.com', 'Av. Norte, 700', 'Cabo', 'PE', '54500000', '2026-01-18', 'ativo'),
(6, 'Camila Rodrigues', '12345678906', '1992-02-27', '81990000006', 'camila6@velozcar.com', 'Rua do Comércio, 123', 'Igarassu', 'PE', '53600000', '2026-01-20', 'ativo'),
(7, 'Felipe Nascimento', '12345678907', '1987-12-03', '81990000007', 'felipe7@velozcar.com', 'Rua Nova, 14', 'Paulista', 'PE', '53400000', '2026-01-22', 'inativo'),
(8, 'Juliana Martins', '12345678908', '1999-08-16', '81990000008', 'juliana8@velozcar.com', 'Av. Boa Viagem, 900', 'Recife', 'PE', '51020000', '2026-01-25', 'ativo'),
(9, 'Rafael Mendes', '12345678909', '1991-04-08', '81990000009', 'rafael9@velozcar.com', 'Rua da Aurora, 300', 'Recife', 'PE', '50040000', '2026-01-28', 'ativo'),
(10, 'Larissa Oliveira', '12345678910', '2002-10-19', '81990000010', 'larissa10@velozcar.com', 'Av. Agamenon, 1200', 'Olinda', 'PE', '53020000', '2026-02-01', 'ativo');

INSERT INTO FUNCIONARIO (funcionario_id, nome, cpf, matricula, cargo, telefone, email, data_admissao, salario, status, endereco, cidade) VALUES(1, 'Ricardo Alves', '22345678901', 'FUNC001', 'Vendedor', '81980000001', 'ricardo1@velozcar.com', '2025-08-01', 3200.00, 'ativo', 'Rua A, 10', 'Recife'),
(2, 'Fernanda Lima', '22345678902', 'FUNC002', 'Atendente', '81980000002', 'fernanda2@velozcar.com', '2025-08-15', 2800.00, 'ativo', 'Rua B, 20', 'Olinda'),
(3, 'Bruno Silva', '22345678903', 'FUNC003', 'Gerente', '81980000003', 'bruno3@velozcar.com', '2025-07-10', 6500.00, 'ativo', 'Rua C, 30', 'Recife'),
(4, 'Patrícia Souza', '22345678904', 'FUNC004', 'Mecânico', '81980000004', 'patricia4@velozcar.com', '2025-09-05', 4100.00, 'ativo', 'Rua D, 40', 'Jaboatão'),
(5, 'Eduardo Santos', '22345678905', 'FUNC005', 'Mecânico', '81980000005', 'eduardo5@velozcar.com', '2025-09-20', 4000.00, 'ativo', 'Rua E, 50', 'Cabo'),
(6, 'Julio Cesar', '22345678906', 'FUNC006', 'Assistente', '81980000006', 'julio6@velozcar.com', '2025-10-12', 2500.00, 'ativo', 'Rua F, 60', 'Recife'),
(7, 'Bianca Araujo', '22345678907', 'FUNC007', 'Atendente', '81980000007', 'bianca7@velozcar.com', '2025-11-02', 2900.00, 'ativo', 'Rua G, 70', 'Olinda'),
(8, 'Thiago Pereira', '22345678908', 'FUNC008', 'Vendedor', '81980000008', 'thiago8@velozcar.com', '2025-11-18', 3300.00, 'ativo', 'Rua H, 80', 'Paulista'),
(9, 'Camila Freitas', '22345678909', 'FUNC009', 'Supervisor', '81980000009', 'camila9@velozcar.com', '2025-12-01', 5200.00, 'ativo', 'Rua I, 90', 'Recife'),
(10, 'Diego Rocha', '22345678910', 'FUNC010', 'Mecânico', '81980000010', 'diego10@velozcar.com', '2025-12-10', 3950.00, 'inativo', 'Rua J, 100', 'Camaragibe');

INSERT INTO VEICULO (veiculo_id, placa, chassi, renavam, modelo, marca, cor, ano_fabricacao, categoria, valor_diaria, status, km_atual) VALUES(1, 'ABC1D23', '9BWZZZ377VT001001', '11111111101', 'Onix', 'Chevrolet', 'Prata', 2023, 'Hatch', 180.00, 'disponivel', 15000),
(2, 'ABC2D34', '9BWZZZ377VT001002', '11111111102', 'Kwid', 'Renault', 'Branco', 2024, 'Hatch', 160.00, 'alugado', 8200),
(3, 'ABC3D45', '9BWZZZ377VT001003', '11111111103', 'HB20', 'Hyundai', 'Cinza', 2023, 'Sedan', 190.00, 'disponivel', 21000),
(4, 'ABC4D56', '9BWZZZ377VT001004', '11111111104', 'Corolla', 'Toyota', 'Preto', 2022, 'Sedan', 320.00, 'em manutencao', 34000),
(5, 'ABC5D67', '9BWZZZ377VT001005', '11111111105', 'Argo', 'Fiat', 'Vermelho', 2024, 'Hatch', 170.00, 'disponivel', 5000),
(6, 'ABC6D78', '9BWZZZ377VT001006', '11111111106', 'Tracker', 'Chevrolet', 'Branco', 2023, 'SUV', 260.00, 'alugado', 12400),
(7, 'ABC7D89', '9BWZZZ377VT001007', '11111111107', 'Creta', 'Hyundai', 'Azul', 2024, 'SUV', 290.00, 'disponivel', 7600),
(8, 'ABC8D90', '9BWZZZ377VT001008', '11111111108', 'City', 'Honda', 'Prata', 2022, 'Sedan', 240.00, 'disponivel', 19800),
(9, 'ABC9D01', '9BWZZZ377VT001009', '11111111109', 'Nivus', 'Volkswagen', 'Cinza', 2024, 'SUV', 280.00, 'alugado', 6100),
(10, 'ABC0D12', '9BWZZZ377VT001010', '11111111110', 'Mobi', 'Fiat', 'Branco', 2021, 'Hatch', 140.00, 'disponivel', 27000);

INSERT INTO ALUGUEL (aluguel_id, cliente_id, funcionario_id, veiculo_id, data_inicio, data_fim_prevista, data_fim_real, valor_diaria, valor_total, status, observacao, criado_em) VALUES(1, 1, 3, 1, '2026-02-01', '2026-02-05', '2026-02-05', 180.00, 720.00, 'finalizado', 'Aluguel para viagem curta', '2026-02-01 08:30:00'),
(2, 2, 2, 2, '2026-02-03', '2026-02-06', '2026-02-06', 160.00, 480.00, 'finalizado', 'Cliente novo', '2026-02-03 09:10:00'),
(3, 3, 1, 6, '2026-02-05', '2026-02-10', NULL, 260.00, 1300.00, 'ativo', 'Contrato em andamento', '2026-02-05 10:00:00'),
(4, 4, 4, 4, '2026-02-06', '2026-02-09', '2026-02-10', 320.00, 960.00, 'atrasado', 'Devolução pendente', '2026-02-06 11:25:00'),
(5, 5, 5, 7, '2026-02-08', '2026-02-12', '2026-02-12', 290.00, 1160.00, 'finalizado', 'Uso familiar', '2026-02-08 13:00:00'),
(6, 6, 6, 8, '2026-02-10', '2026-02-15', NULL, 240.00, 1200.00, 'ativo', 'Reserva corporativa', '2026-02-10 14:40:00'),
(7, 7, 7, 5, '2026-02-12', '2026-02-14', '2026-02-14', 170.00, 340.00, 'finalizado', 'Contrato sem extras', '2026-02-12 15:20:00'),
(8, 8, 8, 10, '2026-02-14', '2026-02-18', NULL, 140.00, 560.00, 'ativo', 'Cliente frequente', '2026-02-14 08:45:00'),
(9, 9, 9, 3, '2026-02-15', '2026-02-20', NULL, 280.00, 1400.00, 'ativo', 'SUV premium', '2026-02-15 09:35:00'),
(10, 10, 10, 2, '2026-02-18', '2026-02-22', '2026-02-22', 160.00, 640.00, 'finalizado', 'Último contrato do mês', '2026-02-18 16:00:00');

INSERT INTO PAGAMENTO (pagamento_id, aluguel_id, valor_pago, data_pagamento, metodo, status, multa, desconto, numero_transacao, observacao) VALUES(1, 1, 720.00, '2026-02-01', 'pix', 'concluido', 0.00, 0.00, 'PIX1001', 'Pagamento integral'),
(2, 2, 480.00, '2026-02-03', 'cartao', 'concluido', 0.00, 0.00, 'CC2002', 'Sem juros'),
(3, 3, 1300.00, '2026-02-05', 'boleto', 'pendente', 0.00, 0.00, 'BOL3003', 'Aguardando compensação'),
(4, 4, 1060.00, '2026-02-10', 'pix', 'concluido', 100.00, 0.00, 'PIX4004', 'Multa por atraso'),
(5, 5, 1160.00, '2026-02-08', 'cartao', 'concluido', 0.00, 20.00, 'CC5005', 'Desconto promocional'),
(6, 6, 1200.00, '2026-02-10', 'boleto', 'pendente', 0.00, 0.00, 'BOL6006', 'Aguardando pagamento'),
(7, 7, 340.00, '2026-02-12', 'pix', 'concluido', 0.00, 0.00, 'PIX7007', 'Sem ocorrência'),
(8, 8, 560.00, '2026-02-14', 'cartao', 'pendente', 0.00, 0.00, 'CC8008', 'Fatura não fechada'),
(9, 9, 1400.00, '2026-02-15', 'pix', 'pendente', 0.00, 0.00, 'PIX9009', 'Aguardando aprovação'),
(10, 10, 640.00, '2026-02-18', 'boleto', 'concluido', 0.00, 0.00, 'BOL1010', 'Quitado');

INSERT INTO MANUTENCAO (manutencao_id, veiculo_id, funcionario_id, data_abertura, data_inicio, data_fim, descricao_servico, custo, status, km_veiculo, observacao) VALUES(1, 4, 4, '2026-01-20', '2026-01-21', '2026-01-23', 'Troca de óleo e filtro', 350.00, 'concluida', 34000, 'Revisão preventiva'),
(2, 2, 5, '2026-01-22', '2026-01-23', '2026-01-24', 'Troca de pneus', 1200.00, 'concluida', 8200, 'Quatro pneus novos'),
(3, 6, 10, '2026-01-28', '2026-01-29', NULL, 'Alinhamento e balanceamento', 280.00, 'em_execucao', 12400, 'Em andamento'),
(4, 9, 4, '2026-01-30', '2026-01-31', '2026-02-02', 'Reparo no sistema elétrico', 780.00, 'concluida', 6100, 'Lâmpadas e bateria'),
(5, 1, 5, '2026-02-02', '2026-02-03', '2026-02-03', 'Troca de pastilhas', 420.00, 'concluida', 15000, 'Serviço rápido'),
(6, 7, 10, '2026-02-04', '2026-02-05', NULL, 'Revisão geral', 950.00, 'aberta', 7600, 'Aguardando peças'),
(7, 3, 4, '2026-02-06', '2026-02-07', '2026-02-08', 'Troca de bateria', 650.00, 'concluida', 21000, 'Bateria nova'),
(8, 8, 5, '2026-02-09', '2026-02-10', NULL, 'Correção de suspensão', 1100.00, 'em_execucao', 19800, 'Diagnóstico realizado'),
(9, 5, 4, '2026-02-11', '2026-02-12', '2026-02-13', 'Higienização completa', 220.00, 'concluida', 5000, 'Preparação para aluguel'),
(10, 10, 10, '2026-02-14', '2026-02-15', NULL, 'Revisão de freios', 510.00, 'aberta', 27000, 'Checklist pendente');

INSERT INTO SERVICO_ADICIONAL (servico_id, nome, descricao, valor_base, categoria, ativo, criado_em, atualizado_em) VALUES(1, 'GPS', 'Rastreamento e navegação', 25.00, 'navegacao', 'ativo', '2026-01-01 08:00:00', NULL),
(2, 'Cadeirinha Infantil', 'Assento para criança', 20.00, 'seguranca', 'ativo', '2026-01-01 08:00:00', NULL),
(3, 'Condutor Adicional', 'Permite outro motorista', 35.00, 'documentacao', 'ativo', '2026-01-01 08:00:00', NULL),
(4, 'Seguro Extra', 'Cobertura ampliada', 60.00, 'seguro', 'ativo', '2026-01-01 08:00:00', NULL),
(5, 'Wi-Fi Veicular', 'Internet no carro', 30.00, 'conectividade', 'ativo', '2026-01-01 08:00:00', NULL),
(6, 'Porta Malas Extra', 'Bagageiro adicional', 40.00, 'acessorio', 'ativo', '2026-01-01 08:00:00', NULL),
(7, 'Lavagem Premium', 'Limpeza completa', 45.00, 'servico', 'ativo', '2026-01-01 08:00:00', NULL),
(8, 'Tanque Cheio', 'Entrega com combustível', 150.00, 'combustivel', 'ativo', '2026-01-01 08:00:00', NULL),
(9, 'Assistência 24h', 'Suporte emergencial', 50.00, 'assistencia', 'ativo', '2026-01-01 08:00:00', NULL),
(10, 'Cobranca Pedágio', 'Ajuste de pedágios', 15.00, 'tarifa', 'ativo', '2026-01-01 08:00:00', NULL);

INSERT INTO ALUGUEL_SERVICO (aluguel_id, servico_id, quantidade, valor_unitario, valor_total_item, observacao, criado_em, status_item) VALUES(1, 1, 1, 25.00, 25.00, 'GPS no aluguel 1', '2026-02-01 08:35:00', 'ativo'),
(1, 4, 1, 60.00, 60.00, 'Seguro extra', '2026-02-01 08:35:00', 'ativo'),
(2, 2, 1, 20.00, 20.00, 'Cadeirinha', '2026-02-03 09:15:00', 'ativo'),
(3, 3, 1, 35.00, 35.00, 'Condutor adicional', '2026-02-05 10:05:00', 'ativo'),
(3, 1, 1, 25.00, 25.00, 'GPS', '2026-02-05 10:05:00', 'ativo'),
(4, 4, 1, 60.00, 60.00, 'Seguro extra', '2026-02-06 11:30:00', 'ativo'),
(5, 7, 1, 45.00, 45.00, 'Lavagem premium', '2026-02-08 13:05:00', 'ativo'),
(6, 8, 1, 150.00, 150.00, 'Tanque cheio', '2026-02-10 14:45:00', 'ativo'),
(7, 9, 1, 50.00, 50.00, 'Assistência 24h', '2026-02-12 15:25:00', 'ativo'),
(8, 5, 1, 30.00, 30.00, 'Wi-Fi veicular', '2026-02-14 08:50:00', 'ativo'),
(8, 1, 1, 25.00, 25.00, 'GPS', '2026-02-14 08:50:00', 'ativo'),
(9, 4, 1, 60.00, 60.00, 'Seguro extra', '2026-02-15 09:40:00', 'ativo'),
(9, 9, 1, 50.00, 50.00, 'Assistência 24h', '2026-02-15 09:40:00', 'ativo'),
(10, 10, 1, 15.00, 15.00, 'Pedágios', '2026-02-18 16:05:00', 'ativo'),
(10, 2, 1, 20.00, 20.00, 'Cadeirinha', '2026-02-18 16:05:00', 'ativo');

-- 2.3. Realizar pelo menos duas atualizações (UPDATE) relevantes ao cenário

UPDATE CLIENTE
SET status = 'inativo'
WHERE cliente_id = 7;

UPDATE VEICULO
SET status = 'em manutencao'
WHERE veiculo_id = 3;

-- 3. DQL - CONSULTAS DE AGRUPAMENTO/AGREGAÇÃO
-- 3.1.Realizar pelo duas consulta de agregação/agrupamento em cada
-- tabela [Variar as funções e atributos consultados]

-- CLIENTE
SELECT cidade, COUNT(*) AS total_clientes
FROM CLIENTE
GROUP BY cidade;

SELECT status, COUNT(*) AS total_clientes
FROM CLIENTE
GROUP BY status;

-- FUNCIONARIO
SELECT cargo, COUNT(*) AS total_funcionarios
FROM FUNCIONARIO
GROUP BY cargo;

SELECT cargo, AVG(salario) AS media_salarial
FROM FUNCIONARIO
GROUP BY cargo;

-- VEICULO
SELECT status, COUNT(*) AS total_veiculos
FROM VEICULO
GROUP BY status;

SELECT categoria, AVG(valor_diaria) AS diaria_media
FROM VEICULO
GROUP BY categoria;

-- ALUGUEL
SELECT status, COUNT(*) AS total_alugueis
FROM ALUGUEL
GROUP BY status;

SELECT cliente_id, SUM(valor_total) AS soma_alugueis
FROM ALUGUEL
GROUP BY cliente_id;

-- PAGAMENTO
SELECT metodo, COUNT(*) AS total_pagamentos
FROM PAGAMENTO
GROUP BY metodo;

SELECT status, SUM(valor_pago) AS total_pago
FROM PAGAMENTO
GROUP BY status;

-- MANUTENCAO
SELECT status, COUNT(*) AS total_manutencoes
FROM MANUTENCAO
GROUP BY status;

SELECT funcionario_id, SUM(custo) AS custo_total
FROM MANUTENCAO
GROUP BY funcionario_id;

-- SERVICO_ADICIONAL
SELECT categoria, COUNT(*) AS total_servicos
FROM SERVICO_ADICIONAL
GROUP BY categoria;

SELECT ativo, AVG(valor_base) AS valor_medio
FROM SERVICO_ADICIONAL
GROUP BY ativo;

-- ALUGUEL_SERVICO
SELECT servico_id, COUNT(*) AS vezes_utilizado
FROM ALUGUEL_SERVICO
GROUP BY servico_id;

SELECT aluguel_id, SUM(valor_total_item) AS total_servicos_aluguel
FROM ALUGUEL_SERVICO
GROUP BY aluguel_id;

-- 3.2.Executar ao menos Três operações de JOIN entre tabelas (INNER, LEFT ou RIGHT JOIN)

SELECT a.aluguel_id, c.nome AS cliente, f.nome AS funcionario, v.modelo AS veiculo, a.status
FROM ALUGUEL a
INNER JOIN CLIENTE c ON a.cliente_id = c.cliente_id
INNER JOIN FUNCIONARIO f ON a.funcionario_id = f.funcionario_id
INNER JOIN VEICULO v ON a.veiculo_id = v.veiculo_id;

SELECT v.placa, v.modelo, m.descricao_servico, m.status, m.custo
FROM VEICULO v
LEFT JOIN MANUTENCAO m ON v.veiculo_id = m.veiculo_id;

SELECT a.aluguel_id, p.valor_pago, p.metodo, p.status
FROM ALUGUEL a
LEFT JOIN PAGAMENTO p ON a.aluguel_id = p.aluguel_id;
