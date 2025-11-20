/* Desafio */
-- item 04
WITH media_global AS (
	SELECT AVG(h.media) AS media_institucional
	FROM tbl_historico h
),
medias AS (
	SELECT fk_aluno, ROUND(AVG(h.media), 1) AS media_individual
	FROM tbl_historico h
	GROUP BY fk_aluno
)

SELECT a.nome, m.media_individual, ROUND(mg.media_institucional, 1) AS media_institucional
FROM medias m 
JOIN tbl_aluno a ON m.fk_aluno = a.id_aluno
CROSS JOIN media_global mg 
WHERE m.media_individual < mg.media_institucional
ORDER BY mg.media_institucional;