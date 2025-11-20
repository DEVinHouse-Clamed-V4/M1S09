/* TABELA - ALUNO */

CREATE TABLE tbl_aluno(
	id_aluno SERIAL CONSTRAINT pk_id_aluno PRIMARY KEY,
	nome VARCHAR(255) NOT NULL,
	email VARCHAR(45) NOT NULL,
	senha VARCHAR(45) NOT NULL,
	telefone CHAR(11) NOT NULL
);

/* TABELA - CURSO */

CREATE TABLE tbl_curso (
    id_curso SERIAL CONSTRAINT pk_id_curso PRIMARY KEY,
    nome VARCHAR NOT NULL,
    sigla VARCHAR NOT NULL
);

/* TABELA - TURMA */

CREATE TABLE tbl_turma (
    id_turma SERIAL CONSTRAINT pk_id_turma PRIMARY KEY,
    fk_curso INTEGER NOT NULL,
    nome VARCHAR NOT NULL,
    turno VARCHAR NOT NULL
);
 
ALTER TABLE tbl_turma ADD CONSTRAINT FK_Turma_Curso
    FOREIGN KEY (fk_curso)
    REFERENCES tbl_curso (id_curso);

/* TABELA - ALUNO : TURMA */

CREATE TABLE tbl_Aluno_has_Turma (
    fk_aluno INTEGER NOT NULL,
    fk_turma INTEGER NOT NULL
);
 
ALTER TABLE tbl_Aluno_has_Turma ADD CONSTRAINT FK_Aluno_has_Turma_Aluno
    FOREIGN KEY (fk_aluno)
    REFERENCES tbl_aluno (id_aluno);
 
ALTER TABLE tbl_Aluno_has_Turma ADD CONSTRAINT FK_Aluno_has_Turma_Turma
    FOREIGN KEY (fk_turma)
    REFERENCES tbl_turma (id_turma);

/* TABELA - HISTÓRICO */

CREATE TABLE tbl_historico (
    id_historico SERIAL CONSTRAINT pk_id_historico PRIMARY KEY,
    fk_turma INTEGER NOT NULL,
    fk_aluno INTEGER NOT NULL,
    media DECIMAL,
    data TIMESTAMP NOT NULL
);
 
ALTER TABLE tbl_historico ADD CONSTRAINT FK_Historico_Turma
    FOREIGN KEY (fk_turma)
    REFERENCES tbl_turma (id_turma);
 
ALTER TABLE tbl_historico ADD CONSTRAINT FK_Historico_Aluno
    FOREIGN KEY (fk_aluno)
    REFERENCES tbl_aluno (id_aluno);

/* TABELA - DISCIPLINA */

CREATE TABLE tbl_disciplica (
    id_disciplina SERIAL CONSTRAINT pk_id_disciplina PRIMARY KEY,
    carga_horaria INTEGER NOT NULL,
    nome VARCHAR NOT NULL,
    descricao VARCHAR DEFAULT 'Sem detalhes'
);

/* TABELA - TURMA : DISCIPLINA*/

CREATE TABLE tbl_Turma_has_Disciplina (
    fk_turma INTEGER NOT NULL,
    fk_disciplina INTEGER NOT NULL
);
 
ALTER TABLE tbl_Turma_has_Disciplina ADD CONSTRAINT FK_Turma_has_Disciplina_Turma
    FOREIGN KEY (fk_turma)
    REFERENCES tbl_turma (id_turma);
 
ALTER TABLE tbl_Turma_has_Disciplina ADD CONSTRAINT FK_Turma_has_Disciplina_Disc
    FOREIGN KEY (fk_disciplina)
    REFERENCES tbl_disciplica (id_disciplina);

/* TABELA - PROFESSOR */

CREATE TABLE tbl_professor (
    id_professor SERIAL CONSTRAINT pk_id_professor PRIMARY KEY,
    nome VARCHAR NOT NULL,
    email VARCHAR NOT NULL,
    senha VARCHAR NOT NULL,
    especialidade VARCHAR DEFAULT 'Sem detalhes'
);

/* TABELA - DISCIPLINA : PROFESSOR*/

CREATE TABLE tbl_Disciplina_has_Professor (
    fk_Disciplina INTEGER NOT NULL,
    fk_Professor INTEGER NOT NULL
);
 
ALTER TABLE tbl_Disciplina_has_Professor ADD CONSTRAINT FK_Disciplina_has_Professor_Disc
    FOREIGN KEY (fk_Disciplina)
    REFERENCES tbl_disciplica (id_disciplina);
 
ALTER TABLE tbl_Disciplina_has_Professor ADD CONSTRAINT FK_Disciplina_has_Professor_Prof
    FOREIGN KEY (fk_Professor)
    REFERENCES tbl_professor (id_professor);

	