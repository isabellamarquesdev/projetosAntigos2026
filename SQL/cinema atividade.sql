drop database DB_CINEMA;
create database DB_CINEMA;
use DB_CINEMA;

create table clientes (
	id_clientes INT auto_increment PRIMARY KEY,
    nome VARCHAR(100) NULL,
    email VARCHAR(100) NULL,
    idade  int default 0
);

create table filmes (
	id_filmes INT auto_increment PRIMARY KEY,
    nome_filmes VARCHAR(100) NULL,
    sala int default 0,
    data_lancamento date
);

create table ingresso (
	id_ingresso INT auto_increment PRIMARY KEY,
    valor DECIMAL(10, 2),
    id_clientes int not null,
    id_filmes int not null,
    status_ingresso VARCHAR(100) NULL,
	foreign key(id_filmes) references filmes (id_filmes),
    foreign key(id_clientes) references clientes (id_clientes)
);

insert into clientes (id_clientes, nome, email, idade) values 
(1, 'Arthur Resta', 'arthur@gmail.com', 16),
(2, 'Gabriel Bersi', 'gabriel@gmail.com', 17),
(3, 'Giovana Correia','giovana@gmail.com', null),
(4, 'Isabela Padilha', 'isabela@gmail.com',17),
(5, 'Thomas Alves', 'thomas@gmail.com', 31),
(6, 'Ana Paula Santos','ana@gmail.com', 49),
(7, 'Matheus Marques','matheus@gmail.com', 24),
(8, 'Edno Lesbao', 'edno@gmail.com', 53),
(9, 'Gabriel Sama', 'sama@gmail.com',16),
(10, 'Gabriella Alves','gabriella@gmail.com', 25);

insert into filmes (id_filmes, nome_filmes, sala, data_lancamento) values 
(1, 'O Iluminado', 1, '2026-01-01'),
(2, null, 5, '2026-01-16'),
(3, 'Psicopata Americano', 6, '2026-01-15'),
(4, 'Star Wars', 6, '2026-01-01'),
(5, 'Toy Story 5', null,'2026-07-27'),
(6, 'O Castelo Animado', 3, '2026-08-01'),
(7, 'Titanic', 4, '2026-09-09'),
(8, 'Jumanji', 5, '2026-10-30'),
(9, 'Gigantes de Aço', 2, '2026-11-01'),
(10, 'Harry Potter', 7, '2026-12-01');

insert into ingresso (id_ingresso, valor, id_clientes, id_filmes, status_ingresso) values 
(1, 24.00, 1, 1, 'Comprado'),
(2, 26.90, 2, 2, 'Pendente'),
(3, 34.90, 3, 3, 'Expirado'),
(4, 24.00, 4, 4, 'Comprado'),
(5, 46.90, 5, 5, 'Comprado'),
(6, null, 6 ,6, 'Pendente'),
(7, 34.90, 7, 7, 'Comprado'),
(8, 60.00, 8, 8, 'Expirado'),
(9, 60.00, 9, 9, 'Comprado'),
(10, 34.90, 10, 10, 'Comprado');


-- Exercício 1
select 
clientes.nome, 
filmes.nome_filmes
from clientes
inner join ingresso on clientes.id_clientes = ingresso.id_clientes
inner join filmes on ingresso.id_filmes = filmes.id_filmes;

-- Exercício 2
select 
clientes.nome,
filmes.id_filmes,
filmes.nome_filmes,
filmes.sala,
filmes.date_lancamento
from clientes
inner join ingresso on clientes.id_clientes = ingresso.id_clientes
inner join filmes on ingresso.id_filmes = filmes.id_filmes;

-- Exercício 3
select 
clientes.nome,
filmes.nome_filmes
from clientes
inner join ingresso on clientes.id_clientes = ingresso.id_clientes
inner join filmes on ingresso.id_filmes = filmes.id_filmes;

-- Exercício 4
select
clientes.nome,
clientes.email,
filmes.nome_filmes
from clientes
inner join ingresso on clientes.id_clientes = ingresso.id_clientes
inner join filmes on ingresso.id_filmes = filmes.id_filmes;

-- Exercício 5
select 
clientes.nome,
clientes.idade,
filmes.data_lancamento
from clientes
inner join ingresso on clientes.id_clientes = ingresso.id_clientes
inner join filmes on ingresso.id_filmes = filmes.id_filmes;

-- Exercício 6
select
clientes.nome,
filmes.nome_filmes
from clientes
inner join ingresso on clientes.id_clientes = ingresso.id_clientes
inner join filmes on ingresso.id_filmes = filmes.id_filmes
where status_ingresso = 'Comprado';

-- Exercício 7
select
clientes.nome,
filmes.nome_filmes
from clientes 
left join ingresso on clientes.id_clientes = ingresso.id_clientes
left join filmes on ingresso.id_filmes = filmes.id_filmes;

-- Exercício 8
select
clientes.nome,
clientes.email,
filmes.nome_filmes
from clientes
left join ingresso on clientes.id_clientes = ingresso.id_clientes
left join filmes on ingresso.id_filmes = filmes.id_filmes;

-- Exercicio 9
select 
filmes.nome_filmes,
clientes.nome
from clientes
left join ingresso on clientes.id_clientes = ingresso.id_clientes
left join filmes on ingresso.id_filmes = filmes.id_filmes;

-- Exercício 10
select
clientes.nome,
filmes.nome_filmes,
ingresso.status_ingresso
from clientes
left join ingresso on clientes.id_clientes = ingresso.id_clientes
left join filmes on ingresso.id_filmes = filmes.id_filmes;

-- Exercício 11
select
clientes.nome,
filmes.nome_filmes
from clientes 
left join ingresso on clientes.id_clientes = ingresso.id_clientes
left join filmes on ingresso.id_filmes = filmes.id_filmes;

-- Exercício 12
select
clientes.nome,
clientes.idade,
filmes.nome_filmes,
filmes.sala
from clientes 
left join ingresso on clientes.id_clientes = ingresso.id_clientes
left join filmes on ingresso.id_filmes = filmes.id_filmes;

-- Exercício 13
select
clientes.nome,
filmes.nome_filmes
from clientes 
right join ingresso on clientes.id_clientes = ingresso.id_clientes
right join filmes on ingresso.id_filmes = filmes.id_filmes;

-- Exercício 14
select
clientes.nome,
filmes.nome_filmes,
ingresso.status_ingresso
from clientes
left join ingresso on clientes.id_clientes = ingresso.id_clientes
left join filmes on ingresso.id_filmes = filmes.id_filmes;

-- Exercício 15
select
clientes.nome,
filmes.nome_filmes,
filmes.id_filmes,
filmes.sala
from clientes 
right join ingresso on clientes.id_clientes = ingresso.id_clientes
right join filmes on ingresso.id_filmes = filmes.id_filmes;

-- Exercício 16
select
filmes.nome_filmes,
ingresso.id_ingresso
from ingresso
right join filmes on ingresso.id_filmes = filmes.id_filmes
where ingresso.id_ingresso is null;

-- Exercício 17
select
clientes.nome,
filmes.nome_filmes,
ingresso.status_ingresso
from clientes
inner join ingresso on clientes.id_clientes = ingresso.id_clientes
inner join filmes on ingresso.id_filmes = filmes.id_filmes
where ingresso.status_ingresso = 'Expirado';

-- Exercicio 18
select
clientes.nome,
clientes.email,
ingresso.id_ingresso
from clientes
left join ingresso on clientes.id_clientes = ingresso.id_clientes;

-- Exercício 19
select
filmes.nome_filmes,
ingresso.status_ingresso,
ingresso.id_clientes
from ingresso
right join filmes on ingresso.id_filmes = filmes.id_filmes;
 
 -- Exercício 20
select
clientes.nome,
clientes.email,
clientes.idade,
filmes.nome_filmes,
filmes.sala,
filmes.data_lancamento,
ingresso.id_ingresso,
ingresso.status_ingresso
from clientes
left join ingresso on clientes.id_clientes = ingresso.id_clientes
left join filmes on ingresso.id_filmes = filmes.id_filmes;