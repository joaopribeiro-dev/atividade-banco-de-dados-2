-- CARGA SINTÉTICA DE DEMONSTRAÇÃO. Não é a massa oficial do professor.
-- Execute uma única vez após database/ddl/01_criar_estrutura.sql.
USE oh_meu_troca_esse_disco;
SET NAMES utf8mb4;

DROP PROCEDURE IF EXISTS sp_carga_demo;
DELIMITER $$
CREATE PROCEDURE sp_carga_demo()
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE j INT DEFAULT 1;
    DECLARE v_genero VARCHAR(60);
    DECLARE v_conservacao VARCHAR(10);

    -- 64 cantores
    SET i = 1;
    WHILE i <= 64 DO
        INSERT INTO cantor (id_cantor, nome)
        VALUES (i, CONCAT('Artista ', LPAD(i, 2, '0')));
        SET i = i + 1;
    END WHILE;

    -- 520 títulos de CD
    SET i = 1;
    WHILE i <= 520 DO
        SET v_genero = CASE MOD(i - 1, 10)
            WHEN 0 THEN 'Rock' WHEN 1 THEN 'Pop'
            WHEN 2 THEN 'MPB' WHEN 3 THEN 'Samba'
            WHEN 4 THEN 'Jazz' WHEN 5 THEN 'Soul'
            WHEN 6 THEN 'Blues' WHEN 7 THEN 'Hip-Hop'
            WHEN 8 THEN 'Reggae' ELSE 'Eletrônica'
        END;
        INSERT INTO cd (id_cd, titulo, ano_lancamento, genero)
        VALUES (
            i,
            CONCAT('Álbum ', LPAD(i, 3, '0')),
            1975 + MOD(i * 7, 51),
            v_genero
        );
        SET i = i + 1;
    END WHILE;

    -- 3.640 músicas: sete faixas por CD, cada uma com intérprete principal
    SET i = 1;
    WHILE i <= 520 DO
        SET j = 1;
        WHILE j <= 7 DO
            INSERT INTO musica
                (id_cd, numero_musica, titulo_musica, duracao, id_cantor)
            VALUES (
                i,
                j,
                CONCAT('Faixa ', LPAD(j, 2, '0'), ' - Álbum ', LPAD(i, 3, '0')),
                SEC_TO_TIME(150 + MOD(i * 11 + j * 17, 240)),
                MOD(i + j - 2, 64) + 1
            );
            SET j = j + 1;
        END WHILE;
        SET i = i + 1;
    END WHILE;

    -- 48 clientes com e-mails exclusivos
    SET i = 1;
    WHILE i <= 48 DO
        INSERT INTO cliente (id_cliente, nome, email, telefone)
        VALUES (
            i,
            CONCAT('Cliente ', LPAD(i, 3, '0')),
            CONCAT('cliente', LPAD(i, 3, '0'), '@exemplo.com'),
            CONCAT('(11) 90000-', LPAD(i, 4, '0'))
        );
        SET i = i + 1;
    END WHILE;

    -- 680 unidades físicas; todas começam disponíveis
    SET i = 1;
    WHILE i <= 680 DO
        SET v_conservacao = CASE MOD(i - 1, 4)
            WHEN 0 THEN 'REGULAR' WHEN 1 THEN 'BOM'
            WHEN 2 THEN 'OTIMO' ELSE 'NOVO'
        END;
        INSERT INTO exemplar
            (id_exemplar, id_cd, conservacao, `status`, preco_base)
        VALUES (
            i,
            MOD(i - 1, 520) + 1,
            v_conservacao,
            'DISPONIVEL',
            ROUND(12 + MOD(i * 173, 7000) / 100, 2)
        );
        SET i = i + 1;
    END WHILE;

    -- 40 trocas de demonstração; trigger calcula desconto/valor e status.
    SET i = 1;
    WHILE i <= 40 DO
        INSERT INTO troca
            (id_cliente, id_exemplar_entregue, id_exemplar_adquirido, data_troca)
        VALUES (
            MOD(i - 1, 48) + 1,
            i,
            640 + i,
            DATE_ADD('2026-01-01 10:00:00', INTERVAL i DAY)
        );
        SET i = i + 1;
    END WHILE;
END$$
DELIMITER ;

START TRANSACTION;
CALL sp_carga_demo();
COMMIT;
DROP PROCEDURE sp_carga_demo;
