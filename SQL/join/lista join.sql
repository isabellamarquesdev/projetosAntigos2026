DROP DATABASE DB_ESCOLA_JOIN;
CREATE DATABASE DB_ESCOLA_JOIN;
USE DB_ESCOLA_JOIN;

CREATE TABLE Alunos (
    cod INT PRIMARY KEY,
    nome VARCHAR(100),
    cidade VARCHAR(100)
);

-- Inserindo dados na tabela Alunos
INSERT INTO Alunos (cod, nome, cidade) VALUES
(1, 'Carlos', 'Sorocaba'),
(2, 'Beatriz', 'Itu'),
(3, 'Lucas', 'Votorantim'),
(4, 'Gabriel', 'Rubelita'),
(5, 'Isabela', 'Uberlandia'),
(6, 'Giovana', 'Guaruja'),
(7, 'Sama', 'Hortolandia'),
(8, 'Thomas', 'Osasco'),
(9, 'Arthur', 'Sumaré'),
(10, 'Leonardo', 'Mairinque');


-- Criando a tabela Matriculas
CREATE TABLE Matriculas (
    cod INT PRIMARY KEY,
    valor DECIMAL(10, 2),
    data DATE,
    cod_aluno INT,
    FOREIGN KEY (cod_aluno) REFERENCES Alunos(cod)
);

-- Inserindo dados na tabela Matriculas
INSERT INTO Matriculas (cod, valor, data, cod_aluno) VALUES
(1, 180.00, '2023-09-03', 1),
(2, 250.00, '2023-12-05', 2),
(3, 400.00, '2023-08-07', 3),
(4, 120.00, '2023-01-18', 4),
(5, 280.00, '2023-10-13', 5),
(6, 150.00, '2023-10-22', 6),
(7, 260.00, '2023-03-11', 7),
(8, 350.00, '2023-05-10', 8),
(9, 360.00, '2023-04-19', 9),
(10, 170.00, '2023-02-15', 10);


-- 2 Liste todos os alunos que possuem matrículas, mostrando o nome do aluno, a cidade onde mora e o valor da matrícula

select 
Alunos.nome as nome_aluno,
Alunos.cidade as cidade_aluno,
Matriculas.valor as valor_matricula,
Matriculas.data as data_matricula
from Alunos 
inner join Matriculas
on Alunos.cod = Matriculas.cod_aluno;

-- 3 Liste todos os alunos, mostrando o nome e o valor da matrícula, mesmo que alguns alunos não tenham realizado nenhuma matrícula.
select
Alunos.nome as nome_aluno,
Matriculas.valor as valor_matriculas
from Alunos
left join Matriculas
on Alunos.cod = Matriculas.cod_aluno;

-- 4 Liste todas as matrículas, incluindo os dados dos alunos correspondentes, mesmo que existam alunos sem nenhuma matrícula.
select
Matriculas.cod as cod_matriculas,
Matriculas.valor as valor_matriculas,
Alunos.cod as cod_alunos,
Alunos.cidade as cidade_alunos
from Matriculas
right join Alunos
on Alunos.cod = Matriculas.cod_aluno;

-- 5 Liste todos os alunos que ainda não realizaram nenhuma matrícula.
select
Alunos.nome as nome_alunos,
Alunos.cod as cod_alunos,
Matriculas.cod as cod_matriculas
from Alunos
right join Matriculas
on Alunos.cod = Matriculas.cod_aluno
where Matriculas.cod is null;

-- 6 Liste todas as matrículas com valor acima de R$ 200,00, mostrando o nome do aluno e o valor da matrícula.
select 
Matriculas.valor as valor_matricula,
Alunos.nome as nome_aluno
from Matriculas
right join Alunos
on Alunos.cod = Matriculas.cod_aluno
where Matriculas.valor > 200.00;

-- 7 Liste todas as matrículas realizadas no mês de outubro de 2023, mostrando o nome do aluno, a data e o valor da matrícula.
select
Alunos.nome as nome_aluno,
Matriculas.valor as valor_matricula,
Matriculas.data as data_matricula
from Matriculas
right join Alunos
on Alunos.cod = Matriculas.cod_aluno
where data between '2023-10-01' and '2023-10-31';