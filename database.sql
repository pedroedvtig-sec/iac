-- ============================================
-- INSTITUTO AÇÃO CIDADÃ - Script do Banco
-- Execute isso no MySQL Workbench
-- ============================================

CREATE DATABASE IF NOT EXISTS iac_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE iac_db;

CREATE TABLE IF NOT EXISTS voluntarios (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    nome          VARCHAR(100)  NOT NULL,
    email         VARCHAR(150)  NOT NULL,
    telefone      VARCHAR(20),
    mensagem      TEXT,
    data_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS contatos (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    nome       VARCHAR(100)  NOT NULL,
    email      VARCHAR(150)  NOT NULL,
    assunto    VARCHAR(200),
    mensagem   TEXT          NOT NULL,
    data_envio DATETIME DEFAULT CURRENT_TIMESTAMP
);
