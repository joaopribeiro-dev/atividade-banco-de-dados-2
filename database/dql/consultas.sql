-- Ô, Meu! Troca Esse Disco — 20 consultas DQL representativas
-- IMPORTANTE: os enunciados originais do professor não foram fornecidos.
-- Compare esta lista com as 20 questões oficiais antes da entrega.
USE oh_meu_troca_esse_disco;

-- 01. Listar todos os cantores em ordem alfabética.
SELECT id_cantor, nome FROM cantor ORDER BY nome;

-- 02. Listar CDs do mais recente para o mais antigo.
SELECT id_cd, titulo, ano_lancamento, genero
FROM cd ORDER BY ano_lancamento DESC, titulo;

-- 03. Exibir os CDs do gênero Rock.
SELECT id_cd, titulo, ano_lancamento
FROM cd WHERE genero = 'Rock' ORDER BY ano_lancamento DESC;

-- 04. Exibir as faixas de um CD (troque 1 pelo id desejado).
SELECT c.titulo AS cd, m.numero_musica, m.titulo_musica, m.duracao
FROM cd c JOIN musica m ON m.id_cd = c.id_cd
WHERE c.id_cd = 1 ORDER BY m.numero_musica;

-- 05. Listar músicas com o nome de seu intérprete principal e respectivo CD.
SELECT c.titulo AS cd, m.numero_musica, m.titulo_musica, ca.nome AS interprete
FROM musica m
JOIN cd c ON c.id_cd = m.id_cd
JOIN cantor ca ON ca.id_cantor = m.id_cantor
ORDER BY c.titulo, m.numero_musica;

-- 06. Listar clientes em ordem alfabética.
SELECT id_cliente, nome, email, telefone FROM cliente ORDER BY nome;

-- 07. Pesquisar clientes cujo e-mail termina em exemplo.com.
SELECT id_cliente, nome, email FROM cliente
WHERE email LIKE '%@exemplo.com' ORDER BY email;

-- 08. Contar quantos CDs existem cadastrados.
SELECT COUNT(*) AS total_cds FROM cd;

-- 09. Contar músicas por CD, exibindo também CDs sem faixa (LEFT JOIN).
SELECT c.id_cd, c.titulo, COUNT(m.numero_musica) AS total_musicas
FROM cd c LEFT JOIN musica m ON m.id_cd = c.id_cd
GROUP BY c.id_cd, c.titulo ORDER BY total_musicas DESC, c.titulo;

-- 10. Mostrar quantos CDs distintos possuem músicas interpretadas por cada cantor.
SELECT ca.id_cantor, ca.nome, COUNT(DISTINCT m.id_cd) AS total_cds
FROM cantor ca LEFT JOIN musica m ON m.id_cantor = ca.id_cantor
GROUP BY ca.id_cantor, ca.nome ORDER BY total_cds DESC, ca.nome;

-- 11. Quantidade de exemplares por estado de conservação.
SELECT conservacao, COUNT(*) AS quantidade
FROM exemplar GROUP BY conservacao ORDER BY quantidade DESC;

-- 12. Quantidade de exemplares por status.
SELECT `status`, COUNT(*) AS quantidade
FROM exemplar GROUP BY `status` ORDER BY `status`;

-- 13. CDs que possuem mais de um exemplar cadastrado (GROUP BY + HAVING).
SELECT c.id_cd, c.titulo, COUNT(e.id_exemplar) AS quantidade_exemplares
FROM cd c JOIN exemplar e ON e.id_cd = c.id_cd
GROUP BY c.id_cd, c.titulo
HAVING COUNT(e.id_exemplar) > 1
ORDER BY quantidade_exemplares DESC, c.titulo;

-- 14. Valor total do estoque atualmente disponível.
SELECT COUNT(*) AS unidades_disponiveis,
       COALESCE(SUM(preco_base), 0) AS valor_total_preco_base
FROM exemplar WHERE `status` = 'DISPONIVEL';

-- 15. Catálogo de exemplares disponíveis com título, conservação e preço.
SELECT e.id_exemplar, c.titulo, c.genero, e.conservacao, e.preco_base
FROM exemplar e JOIN cd c ON c.id_cd = e.id_cd
WHERE e.`status` = 'DISPONIVEL'
ORDER BY c.titulo, e.preco_base;

-- 16. Histórico de trocas com o cliente e data da operação.
SELECT t.id_troca, cl.nome AS cliente, t.data_troca,
       t.desconto_percentual, t.valor_final
FROM troca t JOIN cliente cl ON cl.id_cliente = t.id_cliente
ORDER BY t.data_troca DESC;

-- 17. Exibir os títulos entregues e adquiridos em cada troca.
SELECT t.id_troca, cl.nome AS cliente,
       cd_ent.titulo AS cd_entregue,
       cd_adq.titulo AS cd_adquirido,
       t.data_troca, t.valor_final
FROM troca t
JOIN cliente cl ON cl.id_cliente = t.id_cliente
JOIN exemplar ex_ent ON ex_ent.id_exemplar = t.id_exemplar_entregue
JOIN cd cd_ent ON cd_ent.id_cd = ex_ent.id_cd
JOIN exemplar ex_adq ON ex_adq.id_exemplar = t.id_exemplar_adquirido
JOIN cd cd_adq ON cd_adq.id_cd = ex_adq.id_cd
ORDER BY t.id_troca;

-- 18. Demonstrar a faixa de desconto de acordo com a conservação do exemplar entregue.
SELECT t.id_troca, e.conservacao AS conservacao_entregue,
       CASE e.conservacao
           WHEN 'REGULAR' THEN 5.00
           WHEN 'BOM' THEN 10.00
           WHEN 'OTIMO' THEN 15.00
           WHEN 'NOVO' THEN 20.00
       END AS desconto_regra,
       t.desconto_percentual AS desconto_registrado,
       t.valor_final
FROM troca t JOIN exemplar e ON e.id_exemplar = t.id_exemplar_entregue
ORDER BY t.id_troca;

-- 19. Indicadores financeiros das trocas: quantidade, total e ticket médio.
SELECT COUNT(*) AS total_trocas,
       COALESCE(SUM(valor_final), 0) AS faturamento_trocas,
       COALESCE(AVG(valor_final), 0) AS valor_medio
FROM troca;

-- 20. Unidades por CD e situação, combinando os dois status com UNION ALL.
SELECT c.id_cd, c.titulo, 'DISPONIVEL' AS situacao, COUNT(*) AS quantidade
FROM cd c JOIN exemplar e ON e.id_cd = c.id_cd
WHERE e.`status` = 'DISPONIVEL'
GROUP BY c.id_cd, c.titulo
UNION ALL
SELECT c.id_cd, c.titulo, 'TROCADO' AS situacao, COUNT(*) AS quantidade
FROM cd c JOIN exemplar e ON e.id_cd = c.id_cd
WHERE e.`status` = 'TROCADO'
GROUP BY c.id_cd, c.titulo
ORDER BY titulo, situacao;
