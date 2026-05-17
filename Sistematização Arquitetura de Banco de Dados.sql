CREATE DATABASE UniversidadeCeubinho

--Criação das tabelas

-- Tabela de departamentos
CREATE TABLE Departamento (
    DepartamentoID INT PRIMARY KEY IDENTITY(1,1),
    Nome VARCHAR(40) NOT NULL,
    Chefe_Departamento VARCHAR(60) NOT NULL
);

-- Tabela de cursos
CREATE TABLE Curso (
    CursoID INT PRIMARY KEY IDENTITY(1,1),
    Nome VARCHAR(40) NOT NULL,
    DepartamentoID INT,
    Creditos_Necessarios INT NOT NULL,
    FOREIGN KEY (DepartamentoID) REFERENCES Departamento(DepartamentoID)
);

-- Tabela do aluno
CREATE TABLE Aluno (
    AlunoID INT PRIMARY KEY IDENTITY(1,1),
    Nome VARCHAR(60) NOT NULL,
    Num_Matricula VARCHAR(10) NOT NULL UNIQUE,
    Endereco VARCHAR(250),
    Email VARCHAR(100),
    Telefone VARCHAR(15),
    CursoID INT,
    FOREIGN KEY (CursoID) REFERENCES Curso(CursoID)
);

-- Tabela de professor
CREATE TABLE Professor (
    ProfessorID INT PRIMARY KEY IDENTITY(1,1),
    Nome VARCHAR(60) NOT NULL
);

-- Tabela de disciplinas
CREATE TABLE Disciplina (
    DisciplinaID INT PRIMARY KEY IDENTITY(1,1),
    Nome VARCHAR(40) NOT NULL,
    Codigo VARCHAR(10) NOT NULL UNIQUE,
    Creditos INT NOT NULL
);

-- Tabela de matricula
CREATE TABLE Matricula (
    MatriculaID INT PRIMARY KEY IDENTITY(1,1),
    AlunoID INT,
    DisciplinaID INT,
    Semestre VARCHAR(6) NOT NULL,
    Sala VARCHAR(10),
    Horario VARCHAR(20),
    Mencao_Final CHAR(9),
    FOREIGN KEY (AlunoID) REFERENCES Aluno(AlunoID),
    FOREIGN KEY (DisciplinaID) REFERENCES Disciplina(DisciplinaID)
);

-- Tabela de quais diciplinas o professor ministra
CREATE TABLE Professor_Disciplina (
    ProfessorID INT,
    DisciplinaID INT,
    PRIMARY KEY (ProfessorID, DisciplinaID),
    FOREIGN KEY (ProfessorID) REFERENCES Professor(ProfessorID),
    FOREIGN KEY (DisciplinaID) REFERENCES Disciplina(DisciplinaID)
);

--Adicionando dados às tabelas

-- Tabela Departamento
INSERT INTO Departamento (Nome, Chefe_Departamento)
VALUES	('Tecnologia da Informação', 'Lucas Benevides Dias'),
		('Engenharia', 'Guilherme Reginaldo'),
		('Artes', 'Julia de Freitas Olinda');

-- Tabela Curso
INSERT INTO Curso (Nome, DepartamentoID, Creditos_Necessarios)
VALUES	('Ciências da Computação', 1, 150),
		('Analise e Desenvolvimento de Sistemas', 1, 100),
		('Segurança da Informação', 1, 100),
		('Engenharia Civil', 2, 150),
		('Design', 3, 150);

-- Tabela Aluno
INSERT INTO Aluno (Nome, Num_Matricula, Endereco, Email, Telefone, CursoID)
VALUES	('Pedro da Silva', '2024001', 'Rua A, 123', 'pedro.silva@sempreceubinho.com', '(61) 98438-1159', 1),
		('Ana Freitas Pereira', '2024002', 'Rua B, 456', 'ana.freitas@sempreceubinho.com', '(61) 98118-6247', 2),
		('Lucas Lima', '2024003', 'Rua C, 789', 'lucas.lima@sempreceubinho.com', '(61) 99116-3564', 2),
		('Sofia Lopes Moraes', '2024004', 'Rua D, 2345', 'sofislo@sempreceubinho.com', '(61) 98292-7361', 2),
		('Ivo Araújo', '2024005', 'Rua E, 475', 'raujo.ovi@sempreceubinho.com', '(31) 97112-6624', 3),
		('Ronaldo Figueiredo', '2024006', 'Rua F, 231', 'ronalds.fig@sempreceubinho.com', '(21) 98971-3857', 3),
		('Elaine Coelho', '2024007', 'Rua G, 4895', 'rabbit@sempreceubinho.com', '(38) 98511-3548', 4),
		('Solange Bezerra Paschoal', '2024008', 'Rua H, 9805', 'sol.paschoal@sempreceubinho.com', '(61) 97118-1378', 5);

-- Tabela Professor
INSERT INTO Professor (Nome)
VALUES	('Alexandre Crepori'),
		('Romes Heriberto Pires de Araujo'),
		('Marcelo Carboni Gomes'),
		('Daniel Silva Antonelli'),
		('Leonardo Reboucas de Carvalho');

-- Tabela Disciplina
INSERT INTO Disciplina (Nome, Codigo, Creditos)
VALUES	('Programação Web', 'TI101', 4),
		('Arquitetura de Banco de Dados', 'TI102', 7),
		('Redes de Computadores','TI03', 5),
		('Engenharia de Software','TI04', 6),
		('Programação Orientada a Objetos','TI05', 10),
		('Segurança de Endpoint','TI06', 7),
		('Segurança de Sistemas e Aplicativos','TI07', 8),
		('Cálculo 1', 'ENG101', 6),
		('Cálculo 2', 'ENG102', 12),
		('Geometria', 'ENG103', 8),
		('História da Arte', 'ART101', 3);

-- Tabela Matricula
INSERT INTO Matricula (AlunoID, DisciplinaID, Semestre, Sala, Horario, Mencao_Final)
VALUES	(1, 1, '1/2024', 'Sala 101', '08:00-10:00', 'Aprovado'),
		(1, 3, '1/2024', 'Sala 103', '10:00-12:00', 'Aprovado'),
		(1, 4, '1/2024', 'Sala 104', '12:00-14:00', 'Reprovado'),
		(1, 5, '1/2024', 'Sala 105', '14:00-16:00', 'Reprovado'),
		(2, 1, '1/2024', 'Sala 101', '08:00-10:00', 'Aprovado'),
		(2, 2, '1/2024', 'Sala 102', '12:00-14:00', 'Reprovado'),
		(2, 3, '1/2024', 'Sala 103', '10:00-12:00', 'Aprovado'),
		(3, 1, '1/2024', 'Sala 101', '08:00-10:00', 'Aprovado'),
		(3, 2, '1/2024', 'Sala 102', '12:00-14:00', 'Aprovado'),
		(3, 3, '1/2024', 'Sala 103', '10:00-12:00', 'Aprovado'),
		(4, 1, '1/2024', 'Sala 101', '08:00-10:00', 'Aprovado'),
		(4, 2, '1/2024', 'Sala 102', '12:00-14:00', 'Aprovado'),
		(4, 3, '1/2024', 'Sala 103', '10:00-12:00', 'Aprovado'),
		(5, 1, '1/2024', 'Sala 101', '08:00-10:00', 'Reprovado'),
		(5, 6, '1/2024', 'Sala 106', '16:00-18:00', 'Aprovado'),
		(5, 7, '1/2024', 'Sala 107', '14:00-16:00', 'Aprovado'),
		(6, 6, '1/2024', 'Sala 106', '16:00-18:00', 'Aprovado'),
		(6, 7, '1/2024', 'Sala 107', '14:00-16:00', 'Aprovado'),
		(7, 8, '1/2024', 'Sala 108', '08:00-10:00', 'Aprovado'),
		(7, 9, '1/2024', 'Sala 109', '10:00-12:00', 'Reprovado'),
		(7, 10, '1/2024', 'Sala 110', '12:00-14:00', 'Aprovado'),
		(8, 11, '1/2024', 'Sala 111', '08:00-10:00', 'Aprovado');

-- Tabela Professor_Disciplina
INSERT INTO Professor_Disciplina (ProfessorID, DisciplinaID)
VALUES	(1, 6),
		(1, 7),
		(2, 1),
		(2, 2),
		(2, 3),
		(3, 4),
		(3, 5),
		(4, 9),
		(4, 10),
		(5, 11);

--Fazendo as querrys no banco de dados

--Agora que o semestre acabou, é preciso verificar e notificar os alunos que reprovaram em suas materias
SELECT Aluno.Nome AS Nome_Aluno, Curso.Nome AS Nome_Curso, Disciplina.Nome AS Nome_Disciplina, Matricula.Mencao_Final FROM Matricula
JOIN Aluno ON Matricula.AlunoID = Aluno.AlunoID
JOIN Curso ON Aluno.CursoID = Curso.CursoID
JOIN Disciplina ON Matricula.DisciplinaID = Disciplina.DisciplinaID
WHERE Matricula.Mencao_Final = 'Reprovado'
ORDER BY Aluno.Nome, Disciplina.Nome;

--A escola recentemente teve uma palestra com seus professores para não trabalharem tanto ate chegar num nivel de burnout, entao eles querem saber quem são os professores que ministram mais de duas disciplinas para mandar eles de ferias
SELECT Professor.Nome AS Nome_Professor, COUNT(Professor_Disciplina.DisciplinaID) AS Quantidade_Disciplinas FROM Professor
JOIN Professor_Disciplina ON Professor.ProfessorID = Professor_Disciplina.ProfessorID
GROUP BY Professor.Nome
HAVING COUNT(Professor_Disciplina.DisciplinaID) > 2;


--A escola esta precisando dessa querry para entender melhor quais são os cursos mais frequetados e não tão frequentados para poderem melhorar e chamar mais atenção
SELECT Curso.Nome AS Nome_Curso, COUNT(Aluno.AlunoID) AS Numero_Alunos FROM Curso
LEFT JOIN Aluno ON Curso.CursoID = Aluno.CursoID
GROUP BY Curso.Nome
ORDER BY Numero_Alunos DESC;
