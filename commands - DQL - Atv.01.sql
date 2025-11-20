/* 1º Pergunta */
SELECT nome, email
FROM tbl_aluno
ORDER BY nome;

/* 2º Pergunta */
SELECT nome, telefone
FROM tbl_aluno
WHERE telefone LIKE '85%';

/* 3º Pergunta */
SELECT nome, sigla
FROM tbl_curso
ORDER BY sigla;

/* 4º Pergunta */
SELECT nome, turno
FROM tbl_turma
WHERE turno = 'Noite'

/* 5º Pergunta */

SELECT nome, carga_horaria
FROM tbl_disciplica
WHERE carga_horaria > 60;

/* 6º Pergunta */
SELECT nome, email, especialidade
FROM tbl_professor
WHERE especialidade = 'Backend';

/* 7º Pergunta */
SELECT fk_turma, media, data
FROM tbl_historico
WHERE fk_aluno = 10;

/* 8º Pergunta */
SELECT nome, turno
FROM tbl_turma
WHERE fk_curso = 2;

/* 9º Pergunta */

SELECT nome 
FROM tbl_aluno
WHERE id_aluno IN (
	SELECT fk_aluno
	FROM tbl_aluno_has_turma
	WHERE fk_turma = 3
	);

/* 10º Pergunta */
SELECT nome 
FROM tbl_disciplica
WHERE id_disciplina IN (
	SELECT fk_disciplina
	FROM tbl_turma_has_disciplina
	WHERE fk_turma = 4
);


















