/* 1º Pergunta: Liste os alunos com suas respectivas turmas*/
SELECT a.nome AS aluno, t.nome As turma
FROM tbl_aluno a
JOIN tbl_aluno_has_turma at ON a.id_aluno = at.fk_aluno
JOIN tbl_turma t ON t.id_turma = at.fk_turma;

/* 2º Pergunta: Alunos e nome do curso ao qual pertence*/
SELECT a.nome AS aluno, c.nome AS curso
FROM tbl_aluno a
JOIN tbl_aluno_has_turma at ON a.id_aluno = at.fk_aluno
JOIN tbl_turma t ON t.id_turma = at.fk_turma
JOIN tbl_curso c ON t.fk_curso = c.id_curso;

/* 3º Pergunta: Disciplinas de uma turma especifica*/
SELECT t.nome AS turma, d.nome AS disciplina
FROM tbl_turma t
JOIN tbl_turma_has_disciplina td ON t.id_turma = td.fk_turma
JOIN tbl_disciplica d ON d.id_disciplina = td.fk_disciplina
WHERE t.id_turma = 3;

/* 4º Pergunta: Professores e as disciplinas que lecionam */
SELECT p.nome AS professor, d.nome AS disciplina
FROM tbl_professor p
JOIN tbl_disciplina_has_professor dp ON p.id_professor = dp.fk_professor
JOIN tbl_disciplica d ON dp.fk_disciplina = d.id_disciplina;

/* 5º Pergunta: Histórico completo dos alunos */
SELECT  a.nome AS aluno,
		t.nome AS turma,
		c.nome AS curso,
		h.media,
		h.data
FROM tbl_aluno a
JOIN tbl_historico h ON a.id_aluno = h.fk_aluno
JOIN tbl_turma t ON h.fk_turma = t.id_turma
JOIN tbl_curso c ON t.fk_curso = c.id_curso;

/* 6º Pergunta: Turmas com quantidade de alunos */
SELECT t.nome AS turma, COUNT(at.fk_aluno) AS total_aluno
FROM tbl_turma t
JOIN tbl_aluno_has_turma at ON t.id_turma = at.fk_turma
GROUP BY t.nome;

/* 7º Pergunta: Alunos que tiveram aula com um professor */
SELECT DISTINCT a.nome AS aluno
FROM tbl_aluno a
JOIN tbl_aluno_has_turma at ON at.fk_aluno = a.id_aluno
JOIN tbl_turma t ON at.fk_turma = t.id_turma
JOIN tbl_turma_has_disciplina td ON td.fk_turma = t.id_turma
JOIN tbl_disciplica d ON d.id_disciplina = td.fk_disciplina
JOIN tbl_disciplina_has_professor dp ON dp.fk_disciplina = d.id_disciplina
WHERE dp.fk_professor = 5;

/* 8º Pergunta: Professores que lecionam em turmas do turno Manhã */
SELECT DISTINCT p.nome AS professor
FROM tbl_professor p
JOIN tbl_disciplina_has_professor dp ON dp.fk_professor = p.id_professor
JOIN tbl_disciplica d ON d.id_disciplina = dp.fk_disciplina
JOIN tbl_turma_has_disciplina td ON td.fk_disciplina = d.id_disciplina
JOIN tbl_turma t ON t.id_turma = td.fk_turma
WHERE t.turno = 'Manhã';

/* AGRUPAMENTO DE DADOS - FUNÇÕES DE AGREGAÇÕES */
/* 1º Pergunta: Quantidade de alunos por curso */
SELECT c.nome as curso, COUNT(a.id_aluno) AS total_alunos
FROM tbl_curso c
JOIN tbl_turma t ON t.fk_curso = c.id_curso
JOIN tbl_aluno_has_turma at ON at.fk_turma = t.id_turma
JOIN tbl_aluno a ON a.id_aluno = at.fk_aluno
GROUP BY c.nome ORDER BY c.nome;

/* 2º Pergunta: Média das notas por turma */
SELECT t.nome AS turma, ROUND(AVG(h.media), 1) AS media_turma
FROM tbl_historico h
JOIN tbl_turma t ON t.id_turma = h.fk_turma
GROUP BY t.nome;

/* 3º Pergunta: Número de disciplinas por professor */
SELECT p.nome as professor, COUNT(dp.fk_professor) AS total_disc
FROM tbl_professor p
LEFT JOIN tbl_disciplina_has_professor dp ON dp.fk_professor = p.id_professor
GROUP BY p.nome;

/* 4º Pergunta: Maior e menor carga horária das disciplinas */
SELECT MAX(carga_horaria) AS maior_carga, MIN(carga_horaria) AS menor_carga
FROM tbl_disciplica;

/* HAVING */
/* 5º Pergunta: Mostrar os cursos que possuem mais de 3 turmas associadas */
SELECT c.id_curso, c.nome, COUNT(t.id_turma) AS total_turmas
FROM tbl_curso c
JOIN tbl_turma t ON t.fk_curso = c.id_curso
GROUP BY c.id_curso, c.nome 
HAVING COUNT(t.id_turma) >= 2
ORDER BY c.id_curso;

/* 6º Pergunta: Liste as disciplinas cuja quantidade de turmas vinculadas ultrapasse 2*/
SELECT d.id_disciplina, d.nome, COUNT(td.fk_turma) AS total_turmas
FROM tbl_disciplica d
JOIN tbl_turma_has_disciplina td ON td.fk_disciplina = d.id_disciplina
GROUP BY d.id_disciplina, d.nome
HAVING COUNT(td.fk_turma) > 2
ORDER BY d.id_disciplina;

/* 7º Pergunta: Mostre os professores que ministram mais de 1 disciplina */
SELECT p.id_professor, p.nome, COUNT(dp.fk_disciplina) AS total_disc
FROM tbl_professor p 
JOIN tbl_disciplina_has_professor dp ON dp.fk_professor = p.id_professor
GROUP BY p.id_professor, p.nome
HAVING COUNT(dp.fk_disciplina) > 1;

/* 8º Pergunta: Alunos com média acima da média geral*/

SELECT a.id_aluno, a.nome, ROUND(AVG(h.media), 1)
FROM tbl_aluno a 
JOIN tbl_historico h ON h.fk_aluno = a.id_aluno
GROUP BY a.id_aluno, a.nome
HAVING AVG(h.media) > (
	SELECT AVG(h.media) FROM tbl_historico h -- média geral
);

/* 9º Pergunta: Cursos com mais turmas do que a média de turmas por curso*/

SELECT c.id_curso, c.nome
FROM tbl_curso c
JOIN tbl_turma t ON c.id_curso = t.fk_curso
GROUP BY c.id_curso, c.nome
HAVING COUNT(t.fk_curso) > (
	-- média de turmas por curso
	SELECT AVG(qtd)
	FROM (
		SELECT COUNT(*) AS qtd
		FROM tbl_turma
		GROUP BY fk_curso
	)
)

/* 10º Pergunta: Disciplinas sem nenhuma turma associada */

SELECT d.id_disciplina, d.nome
FROM tbl_disciplica d
WHERE d.id_disciplina NOT IN (
	SELECT fk_disciplina
	FROM tbl_turma_has_disciplina
);

/* 11º Pergunta: Alunos sem nenhum registro no Histórico*/

SELECT a.id_aluno, a.nome
FROM tbl_aluno a
WHERE NOT EXISTS (
	SELECT 1 
	FROM tbl_historico h
	WHERE h.fk_aluno = a.id_aluno
);

/*CTEs*/
/* 12º Pergunta: Turmas com mais de 3 Disciplinas*/
WITH tbl_quantidade_disc AS (
	SELECT t.id_turma , t.nome, COUNT(td.fk_disciplina) AS qtd
	FROM tbl_turma t
	JOIN tbl_turma_has_disciplina td ON td.fk_turma = t.id_turma
	GROUP BY t.id_turma , t.nome
)
SELECT * FROM tbl_quantidade_disc
WHERE qtd > 3

/* 13º Pergunta: Alunos com média maior que 8 */
WITH tbl_media_aluno AS (
	SELECT a.id_aluno, a.nome, ROUND(AVG(h.media), 1) AS media_final
	FROM tbl_aluno a
	JOIN tbl_historico h ON h.fk_aluno = a.id_aluno
	GROUP BY a.id_aluno, a.nome
)
SELECT * 
FROM tbl_media_aluno
WHERE media_final > 8;






