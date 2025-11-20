-- ============================
-- POPULAÇÃO AMPLIADA - 100 ALUNOS
-- ============================

-- 1) CURSOS
INSERT INTO tbl_curso (nome, sigla) VALUES
('Desenvolvimento de Sistemas', 'DS'),
('Análise e Desenvolvimento de Sistemas', 'ADS'),
('Ciência da Computação', 'CC'),
('Redes de Computadores', 'RC'),
('Segurança da Informação', 'SI'),
('Design de Software', 'DSW');

-- 2) DISCIPLINAS (tbl_disciplica)
INSERT INTO tbl_disciplica (carga_horaria, nome, descricao) VALUES
(40, 'Lógica de Programação', 'Fundamentos e estruturas básicas'),
(60, 'Banco de Dados I', 'Modelagem e SQL básico'),
(80, 'Programação Orientada a Objetos', 'Classes, objetos e padrões'),
(40, 'Estruturas de Dados', 'Listas, pilhas, filas e árvores'),
(30, 'Engenharia de Software', 'Requisitos, testes e processos'),
(50, 'Redes de Computadores I', 'Conceitos e modelos de rede'),
(40, 'Segurança da Informação', 'Fundamentos e práticas'),
(60, 'Desenvolvimento Web', 'HTML, CSS, JavaScript e backend básico'),
(60, 'Sistemas Operacionais', 'Processos, threads e I/O'),
(45, 'Algoritmos', 'Complexidade e técnicas de solução'),
(30, 'Metodologias Ágeis', 'Scrum, Kanban e práticas ágeis'),
(40, 'Banco de Dados II', 'Tuning, procedures e transações');

-- 3) PROFESSORES
INSERT INTO tbl_professor (nome, email, senha, especialidade) VALUES
('Tiago Oliveira', 'tiago.oliveira@lab365.edu', 't1g0!23', 'Desenvolvimento Web'),
('Sandra Rocha', 'sandra.rocha@lab365.edu', 'sandra456', 'Banco de Dados'),
('Fernando Alves', 'fernando.alves@lab365.edu', 'fer789', 'Engenharia de Software'),
('Patrícia Silva', 'patricia.silva@lab365.edu', 'pat321', 'Lógica e Algoritmos'),
('Eduardo Lima', 'eduardo.lima@lab365.edu', 'edu654', 'Programação OO'),
('Marcos Pereira', 'marcos.pereira@lab365.edu', 'mar111', 'Redes de Computadores'),
('Renata Campos', 'renata.campos@lab365.edu', 'ren222', 'Segurança da Informação'),
('André Souza', 'andre.souza@lab365.edu', 'and333', 'Sistemas Operacionais'),
('Beatriz Mendes', 'beatriz.mendes@lab365.edu', 'bez444', 'Metodologias Ágeis'),
('Lucas Fonseca', 'lucas.fonseca@lab365.edu', 'luc555', 'Algoritmos'),
('Carla Nunes', 'carla.nunes@lab365.edu', 'car666', 'Banco de Dados'),
('Diego Ramos', 'diego.ramos@lab365.edu', 'die777', 'Desenvolvimento Mobile');

-- 4) TURMAS (ligadas a cursos)
-- fk_curso refere-se à ordem de inserção dos cursos (1..6)
INSERT INTO tbl_turma (fk_curso, nome, turno) VALUES
(1, 'DS - Turma A', 'Manhã'),
(1, 'DS - Turma B', 'Noite'),
(2, 'ADS - Turma A', 'Tarde'),
(2, 'ADS - Turma B', 'Noite'),
(3, 'CC - Turma A', 'Manhã'),
(4, 'RC - Turma A', 'Tarde'),
(4, 'RC - Turma B', 'Noite'),
(5, 'SI - Turma A', 'Noite'),
(6, 'DSW - Turma A', 'Manhã'),
(6, 'DSW - Turma B', 'Tarde');

-- 5) RELACIONAMENTO TURMA <-> DISCIPLINA (tbl_Turma_has_Disciplina)
-- fk_turma: 1..10, fk_disciplina: 1..12
INSERT INTO tbl_Turma_has_Disciplina (fk_turma, fk_disciplina) VALUES
(1, 1),(1, 2),(1, 8),(1,11),
(2, 1),(2, 3),(2, 2),
(3, 2),(3, 5),(3,10),
(4, 3),(4, 8),(4,12),
(5, 4),(5,10),(5,9),
(6, 6),(6,2),(6,11),
(7, 6),(7,9),(7,3),
(8, 7),(8,6),(8,5),
(9, 8),(9,5),(9,11),
(10, 1),(10,4),(10,12);

-- 6) RELACIONAMENTO DISCIPLINA <-> PROFESSOR (tbl_Disciplina_has_Professor)
-- fk_Disciplina: 1..12 ; fk_Professor: 1..12
INSERT INTO tbl_Disciplina_has_Professor (fk_Disciplina, fk_Professor) VALUES
(1, 4),   -- Lógica de Programação -> Patrícia Silva
(2, 2),   -- Banco de Dados I -> Sandra Rocha
(3, 5),   -- POO -> Eduardo Lima
(4,10),   -- Estruturas de Dados -> Lucas Fonseca
(5, 3),   -- Engenharia de Software -> Fernando Alves
(6, 6),   -- Redes I -> Marcos Pereira
(7, 7),   -- Segurança -> Renata Campos
(8, 1),   -- Desenvolvimento Web -> Tiago Oliveira
(9, 8),   -- Sistemas Operacionais -> André Souza
(10,10),  -- Algoritmos -> Lucas Fonseca
(11, 9),  -- Metodologias Ágeis -> Beatriz Mendes
(12,11);  -- Banco de Dados II -> Carla Nunes

-- 7) ALUNOS (100 registros)
-- telefone: 11 caracteres (ex: 8599xxxxxxx)
INSERT INTO tbl_aluno (nome, email, senha, telefone) VALUES
('Aluno 001', 'aluno001@mail.com', 'pass001', '85990000001'),
('Aluno 002', 'aluno002@mail.com', 'pass002', '85990000002'),
('Aluno 003', 'aluno003@mail.com', 'pass003', '85990000003'),
('Aluno 004', 'aluno004@mail.com', 'pass004', '85990000004'),
('Aluno 005', 'aluno005@mail.com', 'pass005', '85990000005'),
('Aluno 006', 'aluno006@mail.com', 'pass006', '85990000006'),
('Aluno 007', 'aluno007@mail.com', 'pass007', '85990000007'),
('Aluno 008', 'aluno008@mail.com', 'pass008', '85990000008'),
('Aluno 009', 'aluno009@mail.com', 'pass009', '85990000009'),
('Aluno 010', 'aluno010@mail.com', 'pass010', '85990000010'),
('Aluno 011', 'aluno011@mail.com', 'pass011', '85990000011'),
('Aluno 012', 'aluno012@mail.com', 'pass012', '85990000012'),
('Aluno 013', 'aluno013@mail.com', 'pass013', '85990000013'),
('Aluno 014', 'aluno014@mail.com', 'pass014', '85990000014'),
('Aluno 015', 'aluno015@mail.com', 'pass015', '85990000015'),
('Aluno 016', 'aluno016@mail.com', 'pass016', '85990000016'),
('Aluno 017', 'aluno017@mail.com', 'pass017', '85990000017'),
('Aluno 018', 'aluno018@mail.com', 'pass018', '85990000018'),
('Aluno 019', 'aluno019@mail.com', 'pass019', '85990000019'),
('Aluno 020', 'aluno020@mail.com', 'pass020', '85990000020'),
('Aluno 021', 'aluno021@mail.com', 'pass021', '85990000021'),
('Aluno 022', 'aluno022@mail.com', 'pass022', '85990000022'),
('Aluno 023', 'aluno023@mail.com', 'pass023', '85990000023'),
('Aluno 024', 'aluno024@mail.com', 'pass024', '85990000024'),
('Aluno 025', 'aluno025@mail.com', 'pass025', '85990000025'),
('Aluno 026', 'aluno026@mail.com', 'pass026', '85990000026'),
('Aluno 027', 'aluno027@mail.com', 'pass027', '85990000027'),
('Aluno 028', 'aluno028@mail.com', 'pass028', '85990000028'),
('Aluno 029', 'aluno029@mail.com', 'pass029', '85990000029'),
('Aluno 030', 'aluno030@mail.com', 'pass030', '85990000030'),
('Aluno 031', 'aluno031@mail.com', 'pass031', '85990000031'),
('Aluno 032', 'aluno032@mail.com', 'pass032', '85990000032'),
('Aluno 033', 'aluno033@mail.com', 'pass033', '85990000033'),
('Aluno 034', 'aluno034@mail.com', 'pass034', '85990000034'),
('Aluno 035', 'aluno035@mail.com', 'pass035', '85990000035'),
('Aluno 036', 'aluno036@mail.com', 'pass036', '85990000036'),
('Aluno 037', 'aluno037@mail.com', 'pass037', '85990000037'),
('Aluno 038', 'aluno038@mail.com', 'pass038', '85990000038'),
('Aluno 039', 'aluno039@mail.com', 'pass039', '85990000039'),
('Aluno 040', 'aluno040@mail.com', 'pass040', '85990000040'),
('Aluno 041', 'aluno041@mail.com', 'pass041', '85990000041'),
('Aluno 042', 'aluno042@mail.com', 'pass042', '85990000042'),
('Aluno 043', 'aluno043@mail.com', 'pass043', '85990000043'),
('Aluno 044', 'aluno044@mail.com', 'pass044', '85990000044'),
('Aluno 045', 'aluno045@mail.com', 'pass045', '85990000045'),
('Aluno 046', 'aluno046@mail.com', 'pass046', '85990000046'),
('Aluno 047', 'aluno047@mail.com', 'pass047', '85990000047'),
('Aluno 048', 'aluno048@mail.com', 'pass048', '85990000048'),
('Aluno 049', 'aluno049@mail.com', 'pass049', '85990000049'),
('Aluno 050', 'aluno050@mail.com', 'pass050', '85990000050'),
('Aluno 051', 'aluno051@mail.com', 'pass051', '85990000051'),
('Aluno 052', 'aluno052@mail.com', 'pass052', '85990000052'),
('Aluno 053', 'aluno053@mail.com', 'pass053', '85990000053'),
('Aluno 054', 'aluno054@mail.com', 'pass054', '85990000054'),
('Aluno 055', 'aluno055@mail.com', 'pass055', '85990000055'),
('Aluno 056', 'aluno056@mail.com', 'pass056', '85990000056'),
('Aluno 057', 'aluno057@mail.com', 'pass057', '85990000057'),
('Aluno 058', 'aluno058@mail.com', 'pass058', '85990000058'),
('Aluno 059', 'aluno059@mail.com', 'pass059', '85990000059'),
('Aluno 060', 'aluno060@mail.com', 'pass060', '85990000060'),
('Aluno 061', 'aluno061@mail.com', 'pass061', '85990000061'),
('Aluno 062', 'aluno062@mail.com', 'pass062', '85990000062'),
('Aluno 063', 'aluno063@mail.com', 'pass063', '85990000063'),
('Aluno 064', 'aluno064@mail.com', 'pass064', '85990000064'),
('Aluno 065', 'aluno065@mail.com', 'pass065', '85990000065'),
('Aluno 066', 'aluno066@mail.com', 'pass066', '85990000066'),
('Aluno 067', 'aluno067@mail.com', 'pass067', '85990000067'),
('Aluno 068', 'aluno068@mail.com', 'pass068', '85990000068'),
('Aluno 069', 'aluno069@mail.com', 'pass069', '85990000069'),
('Aluno 070', 'aluno070@mail.com', 'pass070', '85990000070'),
('Aluno 071', 'aluno071@mail.com', 'pass071', '85990000071'),
('Aluno 072', 'aluno072@mail.com', 'pass072', '85990000072'),
('Aluno 073', 'aluno073@mail.com', 'pass073', '85990000073'),
('Aluno 074', 'aluno074@mail.com', 'pass074', '85990000074'),
('Aluno 075', 'aluno075@mail.com', 'pass075', '85990000075'),
('Aluno 076', 'aluno076@mail.com', 'pass076', '85990000076'),
('Aluno 077', 'aluno077@mail.com', 'pass077', '85990000077'),
('Aluno 078', 'aluno078@mail.com', 'pass078', '85990000078'),
('Aluno 079', 'aluno079@mail.com', 'pass079', '85990000079'),
('Aluno 080', 'aluno080@mail.com', 'pass080', '85990000080'),
('Aluno 081', 'aluno081@mail.com', 'pass081', '85990000081'),
('Aluno 082', 'aluno082@mail.com', 'pass082', '85990000082'),
('Aluno 083', 'aluno083@mail.com', 'pass083', '85990000083'),
('Aluno 084', 'aluno084@mail.com', 'pass084', '85990000084'),
('Aluno 085', 'aluno085@mail.com', 'pass085', '85990000085'),
('Aluno 086', 'aluno086@mail.com', 'pass086', '85990000086'),
('Aluno 087', 'aluno087@mail.com', 'pass087', '85990000087'),
('Aluno 088', 'aluno088@mail.com', 'pass088', '85990000088'),
('Aluno 089', 'aluno089@mail.com', 'pass089', '85990000089'),
('Aluno 090', 'aluno090@mail.com', 'pass090', '85990000090'),
('Aluno 091', 'aluno091@mail.com', 'pass091', '85990000091'),
('Aluno 092', 'aluno092@mail.com', 'pass092', '85990000092'),
('Aluno 093', 'aluno093@mail.com', 'pass093', '85990000093'),
('Aluno 094', 'aluno094@mail.com', 'pass094', '85990000094'),
('Aluno 095', 'aluno095@mail.com', 'pass095', '85990000095'),
('Aluno 096', 'aluno096@mail.com', 'pass096', '85990000096'),
('Aluno 097', 'aluno097@mail.com', 'pass097', '85990000097'),
('Aluno 098', 'aluno098@mail.com', 'pass098', '85990000098'),
('Aluno 099', 'aluno099@mail.com', 'pass099', '85990000099'),
('Aluno 100', 'aluno100@mail.com', 'pass100', '85990000100');

-- 8) RELACIONAMENTO ALUNO <-> TURMA (tbl_Aluno_has_Turma)
-- Vamos distribuir os 100 alunos entre as 10 turmas (1..10)
INSERT INTO tbl_Aluno_has_Turma (fk_aluno, fk_turma) VALUES
-- Turma 1: alunos 1..10
(1,1),(2,1),(3,1),(4,1),(5,1),(6,1),(7,1),(8,1),(9,1),(10,1),
-- Turma 2: 11..20
(11,2),(12,2),(13,2),(14,2),(15,2),(16,2),(17,2),(18,2),(19,2),(20,2),
-- Turma 3: 21..30
(21,3),(22,3),(23,3),(24,3),(25,3),(26,3),(27,3),(28,3),(29,3),(30,3),
-- Turma 4: 31..40
(31,4),(32,4),(33,4),(34,4),(35,4),(36,4),(37,4),(38,4),(39,4),(40,4),
-- Turma 5: 41..50
(41,5),(42,5),(43,5),(44,5),(45,5),(46,5),(47,5),(48,5),(49,5),(50,5),
-- Turma 6: 51..60
(51,6),(52,6),(53,6),(54,6),(55,6),(56,6),(57,6),(58,6),(59,6),(60,6),
-- Turma 7: 61..70
(61,7),(62,7),(63,7),(64,7),(65,7),(66,7),(67,7),(68,7),(69,7),(70,7),
-- Turma 8: 71..80
(71,8),(72,8),(73,8),(74,8),(75,8),(76,8),(77,8),(78,8),(79,8),(80,8),
-- Turma 9: 81..90
(81,9),(82,9),(83,9),(84,9),(85,9),(86,9),(87,9),(88,9),(89,9),(90,9),
-- Turma 10: 91..100
(91,10),(92,10),(93,10),(94,10),(95,10),(96,10),(97,10),(98,10),(99,10),(100,10);

-- 9) HISTÓRICO (tbl_historico)
-- Vamos inserir 1 histórico por aluno com média aleatória entre 5.0 e 10.0 e datas distribuídas em 2025
INSERT INTO tbl_historico (fk_turma, fk_aluno, media, data) VALUES
-- Alunos 1..10 (turma 1)
(1,1, 8.2, '2025-02-10 09:00:00'),
(1,2, 7.5, '2025-02-10 09:05:00'),
(1,3, 9.1, '2025-02-10 09:10:00'),
(1,4, 6.8, '2025-02-10 09:15:00'),
(1,5, 8.0, '2025-02-10 09:20:00'),
(1,6, 7.0, '2025-02-10 09:25:00'),
(1,7, 9.4, '2025-02-10 09:30:00'),
(1,8, 5.9, '2025-02-10 09:35:00'),
(1,9, 8.7, '2025-02-10 09:40:00'),
(1,10, 6.2, '2025-02-10 09:45:00'),

-- Alunos 11..20 (turma 2)
(2,11, 7.8, '2025-02-11 19:00:00'),
(2,12, 8.6, '2025-02-11 19:05:00'),
(2,13, 5.5, '2025-02-11 19:10:00'),
(2,14, 9.0, '2025-02-11 19:15:00'),
(2,15, 7.1, '2025-02-11 19:20:00'),
(2,16, 6.9, '2025-02-11 19:25:00'),
(2,17, 8.8, '2025-02-11 19:30:00'),
(2,18, 7.3, '2025-02-11 19:35:00'),
(2,19, 9.6, '2025-02-11 19:40:00'),
(2,20, 8.1, '2025-02-11 19:45:00'),

-- Alunos 21..30 (turma 3)
(3,21, 6.5, '2025-03-05 14:00:00'),
(3,22, 7.2, '2025-03-05 14:05:00'),
(3,23, 8.9, '2025-03-05 14:10:00'),
(3,24, 9.3, '2025-03-05 14:15:00'),
(3,25, 5.8, '2025-03-05 14:20:00'),
(3,26, 6.4, '2025-03-05 14:25:00'),
(3,27, 7.6, '2025-03-05 14:30:00'),
(3,28, 8.0, '2025-03-05 14:35:00'),
(3,29, 9.2, '2025-03-05 14:40:00'),
(3,30, 7.9, '2025-03-05 14:45:00'),

-- Alunos 31..40 (turma 4)
(4,31, 6.7, '2025-03-10 20:00:00'),
(4,32, 8.3, '2025-03-10 20:05:00'),
(4,33, 7.0, '2025-03-10 20:10:00'),
(4,34, 8.5, '2025-03-10 20:15:00'),
(4,35, 9.1, '2025-03-10 20:20:00'),
(4,36, 6.0, '2025-03-10 20:25:00'),
(4,37, 7.4, '2025-03-10 20:30:00'),
(4,38, 8.8, '2025-03-10 20:35:00'),
(4,39, 5.7, '2025-03-10 20:40:00'),
(4,40, 9.0, '2025-03-10 20:45:00'),

-- Alunos 41..50 (turma 5)
(5,41, 8.4, '2025-04-01 08:00:00'),
(5,42, 7.7, '2025-04-01 08:05:00'),
(5,43, 6.3, '2025-04-01 08:10:00'),
(5,44, 9.5, '2025-04-01 08:15:00'),
(5,45, 7.0, '2025-04-01 08:20:00'),
(5,46, 8.1, '2025-04-01 08:25:00'),
(5,47, 5.6, '2025-04-01 08:30:00'),
(5,48, 8.9, '2025-04-01 08:35:00'),
(5,49, 7.5, '2025-04-01 08:40:00'),
(5,50, 6.8, '2025-04-01 08:45:00'),

-- Alunos 51..60 (turma 6)
(6,51, 7.2, '2025-04-15 15:00:00'),
(6,52, 6.9, '2025-04-15 15:05:00'),
(6,53, 8.6, '2025-04-15 15:10:00'),
(6,54, 9.1, '2025-04-15 15:15:00'),
(6,55, 5.4, '2025-04-15 15:20:00'),
(6,56, 7.8, '2025-04-15 15:25:00'),
(6,57, 8.0, '2025-04-15 15:30:00'),
(6,58, 6.3, '2025-04-15 15:35:00'),
(6,59, 9.4, '2025-04-15 15:40:00'),
(6,60, 7.1, '2025-04-15 15:45:00'),

-- Alunos 61..70 (turma 7)
(7,61, 6.0, '2025-05-02 19:00:00'),
(7,62, 8.2, '2025-05-02 19:05:00'),
(7,63, 7.3, '2025-05-02 19:10:00'),
(7,64, 9.0, '2025-05-02 19:15:00'),
(7,65, 5.9, '2025-05-02 19:20:00'),
(7,66, 8.7, '2025-05-02 19:25:00'),
(7,67, 7.6, '2025-05-02 19:30:00'),
(7,68, 8.4, '2025-05-02 19:35:00'),
(7,69, 6.6, '2025-05-02 19:40:00'),
(7,70, 9.2, '2025-05-02 19:45:00'),

-- Alunos 71..80 (turma 8)
(8,71, 7.9, '2025-06-10 20:00:00'),
(8,72, 8.5, '2025-06-10 20:05:00'),
(8,73, 6.4, '2025-06-10 20:10:00'),
(8,74, 9.3, '2025-06-10 20:15:00'),
(8,75, 5.7, '2025-06-10 20:20:00'),
(8,76, 8.0, '2025-06-10 20:25:00'),
(8,77, 7.1, '2025-06-10 20:30:00'),
(8,78, 9.6, '2025-06-10 20:35:00'),
(8,79, 6.2, '2025-06-10 20:40:00'),
(8,80, 8.8, '2025-06-10 20:45:00'),

-- Alunos 81..90 (turma 9)
(9,81, 7.4, '2025-07-01 10:00:00'),
(9,82, 6.7, '2025-07-01 10:05:00'),
(9,83, 8.9, '2025-07-01 10:10:00'),
(9,84, 9.0, '2025-07-01 10:15:00'),
(9,85, 5.8, '2025-07-01 10:20:00'),
(9,86, 8.3, '2025-07-01 10:25:00'),
(9,87, 7.0, '2025-07-01 10:30:00'),
(9,88, 9.4, '2025-07-01 10:35:00'),
(9,89, 6.1, '2025-07-01 10:40:00'),
(9,90, 8.2, '2025-07-01 10:45:00'),

-- Alunos 91..100 (turma 10)
(10,91, 7.6, '2025-08-05 16:00:00'),
(10,92, 8.0, '2025-08-05 16:05:00'),
(10,93, 5.5, '2025-08-05 16:10:00'),
(10,94, 9.1, '2025-08-05 16:15:00'),
(10,95, 7.2, '2025-08-05 16:20:00'),
(10,96, 8.7, '2025-08-05 16:25:00'),
(10,97, 6.9, '2025-08-05 16:30:00'),
(10,98, 9.3, '2025-08-05 16:35:00'),
(10,99, 7.8, '2025-08-05 16:40:00'),
(10,100, 8.5, '2025-08-05 16:45:00');

-- ============================
-- FIM DO SCRIPT
-- ============================
