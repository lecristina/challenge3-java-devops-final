-- Script SQL para SQL Server - Sistema de Gestão de Motos
-- Criado para conversão do Oracle para SQL Server

-- Criar banco de dados (se necessário)
-- CREATE DATABASE TrackZoneDB;
-- USE TrackZoneDB;

-- Tabela de usuários
CREATE TABLE usuarios (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    nome_filial NVARCHAR(100) NOT NULL,
    email NVARCHAR(100) UNIQUE NOT NULL,
    senha_hash NVARCHAR(255) NOT NULL,
    cnpj NVARCHAR(18) UNIQUE NOT NULL,
    endereco NVARCHAR(255),
    telefone NVARCHAR(20),
    perfil NVARCHAR(20) NOT NULL,
    data_criacao DATETIME2 DEFAULT GETDATE()
);

-- Tabela de motos
CREATE TABLE motos (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    placa NVARCHAR(10) UNIQUE NOT NULL,
    chassi NVARCHAR(50) UNIQUE NOT NULL,
    motor NVARCHAR(50),
    usuario_id BIGINT,
    data_criacao DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Tabela de status das motos
CREATE TABLE status_motos (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    moto_id BIGINT NOT NULL,
    status NVARCHAR(20) NOT NULL,
    area NVARCHAR(50) NOT NULL,
    usuario_id BIGINT,
    data_criacao DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (moto_id) REFERENCES motos(id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Tabela de operações
CREATE TABLE operacoes (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    moto_id BIGINT NOT NULL,
    tipo_operacao NVARCHAR(50) NOT NULL,
    usuario_id BIGINT,
    observacoes NVARCHAR(4000),
    data_criacao DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (moto_id) REFERENCES motos(id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Inserir dados iniciais
INSERT INTO usuarios (nome_filial, email, senha_hash, cnpj, endereco, telefone, perfil) VALUES
('Admin TrackZone', 'admin@teste.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDi', '12345678000195', 'Rua Admin, 123', '11999999999', 'ADMIN'),
('Gerente TrackZone', 'gerente@teste.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDi', '12345678000196', 'Rua Gerente, 456', '11999999998', 'GERENTE'),
('Operador TrackZone', 'operador@teste.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDi', '12345678000197', 'Rua Operador, 789', '11999999997', 'OPERADOR');

-- Inserir algumas motos de exemplo
INSERT INTO motos (placa, chassi, motor, usuario_id) VALUES
('ABC1234', '9BWZZZZ377VT004251', 'Motor 1.0', 1),
('DEF5678', '9BWZZZZ377VT004252', 'Motor 1.2', 1),
('GHI9012', '9BWZZZZ377VT004253', 'Motor 1.4', 2);

-- Inserir status das motos
INSERT INTO status_motos (moto_id, status, area, usuario_id) VALUES
(1, 'PRONTA', 'Pátio A', 1),
(2, 'PENDENTE', 'Oficina B', 2),
(3, 'REPARO', 'Oficina C', 3);

-- Inserir operações de exemplo
INSERT INTO operacoes (moto_id, tipo_operacao, usuario_id, observacoes) VALUES
(1, 'CHECK_IN', 1, 'Moto chegou ao pátio'),
(2, 'MANUTENCAO', 2, 'Troca de óleo e filtros'),
(3, 'CHECK_OUT', 3, 'Moto liberada para uso');
