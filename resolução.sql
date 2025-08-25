1.

SELECT nome, serie
FROM Alunos
ORDER BY nome;

Usa SELECT para selecionar as colunas nome e serie da tabela Alunos. O ORDER BY nome organiza os resultados em ordem alfabética.

2.

SELECT nome, idade
FROM Alunos
WHERE idade <= 15;

Filtra os alunos com a condição idade <= 15 usando WHERE. Retorna apenas as colunas nome e idade.

3. 

SELECT nome, professor
FROM Cursos
ORDER BY nome;

Seleciona as colunas nome e professor da tabela Cursos e ordena pelo nome do curso com ORDER BY nome.

4.

SELECT Alunos.nome AS aluno, Cursos.nome AS curso
FROM Matriculas
INNER JOIN Alunos ON Matriculas.aluno_id = Alunos.id
INNER JOIN Cursos ON Matriculas.curso_id = Cursos.id;

Usa JOIN para combinar as tabelas Matriculas, Alunos e Cursos com base nas chaves estrangeiras (aluno_id e curso_id). Retorna o nome do aluno e do curso.

5.

SELECT Alunos.nome AS aluno, Cursos.nome AS curso, Matriculas.nota
FROM Matriculas
JOIN Alunos ON Matriculas.aluno_id = Alunos.id
JOIN Cursos ON Matriculas.curso_id = Cursos.id
WHERE Matriculas.nota >= 7.0;

Similar ao exercício 4, mas adiciona a condição WHERE nota >= 7.0 para filtrar matrículas com nota igual ou superior a 7.0.

6.

SELECT Cursos.nome, COUNT(Matriculas.id) AS total_alunos
FROM Cursos
LEFT JOIN Matriculas ON Cursos.id = Matriculas.curso_id
GROUP BY Cursos.id, Cursos.nome
ORDER BY total_alunos DESC;

Usa LEFT JOIN para incluir todos os cursos, mesmo aqueles sem matrículas. COUNT(Matriculas.id) conta as matrículas por curso, e GROUP BY agrupa por curso. O ORDER BY total_alunos DESC ordena pelo número de matrículas.

7.

SELECT Alunos.nome, AVG(Matriculas.nota) AS media_notas
FROM Alunos
JOIN Matriculas ON Alunos.id = Matriculas.aluno_id
GROUP BY Alunos.id, Alunos.nome
HAVING media_notas > 7.5;

Usa JOIN para combinar Alunos e Matriculas. AVG(Matriculas.nota) calcula a média das notas por aluno, e GROUP BY agrupa por aluno. A cláusula HAVING filtra médias superiores a 7.5.

8.

SELECT Alunos.nome
FROM Alunos
LEFT JOIN Matriculas ON Alunos.id = Matriculas.aluno_id
WHERE Matriculas.id IS NULL;

Usa LEFT JOIN para incluir todos os alunos, mesmo aqueles sem matrículas. A condição WHERE Matriculas.id IS NULL seleciona alunos sem registros em Matriculas.

9. 

SELECT Cursos.professor, COUNT(Matriculas.id) AS total_alunos
FROM Cursos
JOIN Matriculas ON Cursos.id = Matriculas.curso_id
GROUP BY Cursos.professor
ORDER BY total_alunos DESC
LIMIT 1;

Usa JOIN para combinar Cursos e Matriculas. COUNT(Matriculas.id) conta as matrículas por professor, e GROUP BY professor agrupa os resultados. ORDER BY total_alunos DESC e LIMIT 1 selecionam o professor com mais matrículas.







