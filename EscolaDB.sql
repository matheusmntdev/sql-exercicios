-- Cria o banco de dados
CREATE DATABASE IF NOT EXISTS EscolaDB;
USE EscolaDB;

-- Cria a tabela de Alunos
CREATE TABLE Alunos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    idade INT,
    serie VARCHAR(50)
);

-- Cria a tabela de Cursos
CREATE TABLE Cursos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    professor VARCHAR(255) NOT NULL
);

-- Cria a tabela de Matrículas (relaciona alunos e cursos)
CREATE TABLE Matriculas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    aluno_id INT,
    curso_id INT,
    nota FLOAT,
    FOREIGN KEY (aluno_id) REFERENCES Alunos(id),
    FOREIGN KEY (curso_id) REFERENCES Cursos(id)
);

-- Insere dados fictícios em Alunos
INSERT INTO Alunos (nome, idade, serie) VALUES ('João Silva', 15, '9º ano');
INSERT INTO Alunos (nome, idade, serie) VALUES ('Maria Oliveira', 16, '1º ano EM');
INSERT INTO Alunos (nome, idade, serie) VALUES ('Pedro Santos', 14, '8º ano');
INSERT INTO Alunos (nome, idade, serie) VALUES ('Ana Costa', 17, '2º ano EM');
INSERT INTO Alunos (nome, idade, serie) VALUES ('Lucas Pereira', 15, '9º ano');

-- Insere dados fictícios em Cursos
INSERT INTO Cursos (nome, professor) VALUES ('Matemática', 'Prof. Alberto');
INSERT INTO Cursos (nome, professor) VALUES ('Português', 'Prof. Beatriz');
INSERT INTO Cursos (nome, professor) VALUES ('História', 'Prof. Carlos');
INSERT INTO Cursos (nome, professor) VALUES ('Ciências', 'Prof. Daniela');

-- Insere dados fictícios em Matrículas
INSERT INTO Matriculas (aluno_id, curso_id, nota) VALUES (1, 1, 8.5);  -- João em Matemática
INSERT INTO Matriculas (aluno_id, curso_id, nota) VALUES (1, 2, 7.0);  -- João em Português
INSERT INTO Matriculas (aluno_id, curso_id, nota) VALUES (2, 1, 9.0);  -- Maria em Matemática
INSERT INTO Matriculas (aluno_id, curso_id, nota) VALUES (2, 3, 6.5);  -- Maria em História
INSERT INTO Matriculas (aluno_id, curso_id, nota) VALUES (3, 2, 8.0);  -- Pedro em Português
INSERT INTO Matriculas (aluno_id, curso_id, nota) VALUES (4, 4, 7.5);  -- Ana em Ciências
INSERT INTO Matriculas (aluno_id, curso_id, nota) VALUES (5, 1, 5.0);  -- Lucas em Matemática
INSERT INTO Matriculas (aluno_id, curso_id, nota) VALUES (5, 3, 9.5);  -- Lucas em História