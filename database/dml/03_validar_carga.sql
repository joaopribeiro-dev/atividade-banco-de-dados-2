-- Validação de quantidade e integridade da massa demonstrativa
USE oh_meu_troca_esse_disco;

SELECT 'cantor' AS tabela, COUNT(*) AS quantidade, 64 AS esperado FROM cantor
UNION ALL SELECT 'cd', COUNT(*), 520 FROM cd
UNION ALL SELECT 'musica', COUNT(*), 3640 FROM musica
UNION ALL SELECT 'cliente', COUNT(*), 48 FROM cliente
UNION ALL SELECT 'exemplar', COUNT(*), 680 FROM exemplar
UNION ALL SELECT 'troca', COUNT(*), 40 FROM troca;

-- Deve retornar zero em todas as linhas.
SELECT 'musicas sem CD' AS verificacao, COUNT(*) AS inconsistencias
FROM musica m LEFT JOIN cd c ON c.id_cd = m.id_cd WHERE c.id_cd IS NULL
UNION ALL
SELECT 'musicas sem cantor', COUNT(*)
FROM musica m LEFT JOIN cantor ca ON ca.id_cantor = m.id_cantor WHERE ca.id_cantor IS NULL
UNION ALL
SELECT 'exemplares sem CD', COUNT(*)
FROM exemplar e LEFT JOIN cd c ON c.id_cd = e.id_cd WHERE c.id_cd IS NULL
UNION ALL
SELECT 'trocas com exemplares iguais', COUNT(*)
FROM troca WHERE id_exemplar_entregue = id_exemplar_adquirido
UNION ALL
SELECT 'e-mails duplicados', COUNT(*)
FROM (SELECT email FROM cliente GROUP BY email HAVING COUNT(*) > 1) d;

-- Conferência do cálculo armazenado: a diferença deve ser zero.
SELECT t.id_troca,
       t.desconto_percentual,
       t.valor_final,
       ROUND(ea.preco_base * (1 - t.desconto_percentual / 100), 2) AS valor_recalculado,
       t.valor_final - ROUND(ea.preco_base * (1 - t.desconto_percentual / 100), 2) AS diferenca
FROM troca t
JOIN exemplar ea ON ea.id_exemplar = t.id_exemplar_adquirido
ORDER BY t.id_troca;
