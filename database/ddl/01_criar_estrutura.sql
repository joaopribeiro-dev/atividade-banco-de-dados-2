-- Ô, Meu! Troca Esse Disco — DDL
-- Requer MySQL 8.0+. Não remove bancos/tabelas existentes.
CREATE DATABASE IF NOT EXISTS oh_meu_troca_esse_disco
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE oh_meu_troca_esse_disco;

CREATE TABLE IF NOT EXISTS cantor (
    id_cantor INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nome VARCHAR(120) NOT NULL,
    PRIMARY KEY (id_cantor),
    CONSTRAINT uq_cantor_nome UNIQUE (nome)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS cd (
    id_cd INT UNSIGNED NOT NULL AUTO_INCREMENT,
    titulo VARCHAR(160) NOT NULL,
    ano_lancamento SMALLINT UNSIGNED NOT NULL,
    genero VARCHAR(60) NOT NULL,
    PRIMARY KEY (id_cd),
    CONSTRAINT chk_cd_ano CHECK (ano_lancamento BETWEEN 1900 AND 2100),
    INDEX idx_cd_genero_ano (genero, ano_lancamento)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS musica (
    id_cd INT UNSIGNED NOT NULL,
    numero_musica SMALLINT UNSIGNED NOT NULL,
    titulo_musica VARCHAR(160) NOT NULL,
    duracao TIME NOT NULL,
    id_cantor INT UNSIGNED NOT NULL,
    PRIMARY KEY (id_cd, numero_musica),
    CONSTRAINT fk_musica_cd FOREIGN KEY (id_cd)
        REFERENCES cd (id_cd) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_musica_cantor FOREIGN KEY (id_cantor)
        REFERENCES cantor (id_cantor) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_musica_numero CHECK (numero_musica > 0),
    INDEX idx_musica_cantor (id_cantor)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS cliente (
    id_cliente INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nome VARCHAR(120) NOT NULL,
    email VARCHAR(160) NOT NULL,
    telefone VARCHAR(25) NULL,
    PRIMARY KEY (id_cliente),
    CONSTRAINT uq_cliente_email UNIQUE (email)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS exemplar (
    id_exemplar INT UNSIGNED NOT NULL AUTO_INCREMENT,
    id_cd INT UNSIGNED NOT NULL,
    conservacao ENUM('REGULAR','BOM','OTIMO','NOVO') NOT NULL,
    `status` ENUM('DISPONIVEL','TROCADO') NOT NULL DEFAULT 'DISPONIVEL',
    preco_base DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_exemplar),
    INDEX idx_exemplar_cd_status (id_cd, `status`),
    CONSTRAINT fk_exemplar_cd FOREIGN KEY (id_cd)
        REFERENCES cd (id_cd) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_exemplar_preco CHECK (preco_base >= 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS troca (
    id_troca INT UNSIGNED NOT NULL AUTO_INCREMENT,
    id_cliente INT UNSIGNED NOT NULL,
    id_exemplar_entregue INT UNSIGNED NOT NULL,
    id_exemplar_adquirido INT UNSIGNED NOT NULL,
    data_troca DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    desconto_percentual DECIMAL(5,2) NOT NULL DEFAULT 0.00,
    valor_final DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    PRIMARY KEY (id_troca),
    CONSTRAINT uq_troca_exemplar_adquirido UNIQUE (id_exemplar_adquirido),
    INDEX idx_troca_cliente_data (id_cliente, data_troca),
    CONSTRAINT fk_troca_cliente FOREIGN KEY (id_cliente)
        REFERENCES cliente (id_cliente) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_troca_exemplar_entregue FOREIGN KEY (id_exemplar_entregue)
        REFERENCES exemplar (id_exemplar) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_troca_exemplar_adquirido FOREIGN KEY (id_exemplar_adquirido)
        REFERENCES exemplar (id_exemplar) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_troca_exemplares_distintos CHECK (id_exemplar_entregue <> id_exemplar_adquirido),
    CONSTRAINT chk_troca_desconto CHECK (desconto_percentual IN (5.00, 10.00, 15.00, 20.00)),
    CONSTRAINT chk_troca_valor CHECK (valor_final >= 0)
) ENGINE=InnoDB;

DROP TRIGGER IF EXISTS trg_troca_bi_calcular;
DROP TRIGGER IF EXISTS trg_troca_ai_status;
DELIMITER $$
CREATE TRIGGER trg_troca_bi_calcular
BEFORE INSERT ON troca
FOR EACH ROW
BEGIN
    DECLARE v_conservacao VARCHAR(10);
    DECLARE v_status_adquirido VARCHAR(12);
    DECLARE v_preco DECIMAL(10,2);
    DECLARE v_desconto DECIMAL(5,2);

    IF NEW.id_exemplar_entregue = NEW.id_exemplar_adquirido THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Os exemplares da troca devem ser distintos.';
    END IF;

    SELECT MAX(conservacao) INTO v_conservacao
      FROM exemplar WHERE id_exemplar = NEW.id_exemplar_entregue;
    IF v_conservacao IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Exemplar entregue inexistente.';
    END IF;

    SELECT MAX(`status`), MAX(preco_base) INTO v_status_adquirido, v_preco
      FROM exemplar WHERE id_exemplar = NEW.id_exemplar_adquirido;
    IF v_status_adquirido IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Exemplar adquirido inexistente.';
    END IF;
    IF v_status_adquirido <> 'DISPONIVEL' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'O exemplar adquirido precisa estar DISPONIVEL.';
    END IF;

    SET v_desconto = CASE v_conservacao
        WHEN 'REGULAR' THEN 5.00
        WHEN 'BOM' THEN 10.00
        WHEN 'OTIMO' THEN 15.00
        WHEN 'NOVO' THEN 20.00
        ELSE NULL
    END;
    IF v_desconto IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Conservacao do exemplar entregue invalida.';
    END IF;

    SET NEW.desconto_percentual = v_desconto;
    SET NEW.valor_final = ROUND(v_preco * (1 - v_desconto / 100), 2);
END$$

CREATE TRIGGER trg_troca_ai_status
AFTER INSERT ON troca
FOR EACH ROW
BEGIN
    UPDATE exemplar SET `status` = 'DISPONIVEL'
      WHERE id_exemplar = NEW.id_exemplar_entregue;
    UPDATE exemplar SET `status` = 'TROCADO'
      WHERE id_exemplar = NEW.id_exemplar_adquirido;
END$$
DELIMITER ;

-- Índices auxiliares declarados nas próprias tabelas.
