DROP DATABASE egames2026;
create database egames2026;
use egames2026;

create table times(
	id_times INT auto_increment primary key,
    nome_times varchar(50) not null,
    jogo varchar(30) not null
);

create table jogadores(
	id_jogador int auto_increment primary key,
	nickname varchar (50) not null,
	id_times int not null,
    foreign key(id_times) references times (id_times)
);

create table partidas(
	id_partida int auto_increment primary key,
    id_times int not null,
    mapa varchar (50) not null,
    pontos int default 0,
    foreign key(id_times) references times(id_times)
);

insert into times (id_times, nome_times, jogo) values 
(1, 'Loud', 'Valorant');

-- Outra forma de fazer
-- insert into times ( nome_times, jogo) values 
-- ('Furia', 'CS:GO');
-- select * from times;

insert into times (nome_times,jogo) values 
('Furia', 'CS:GO');

insert into times (nome_times,jogo) values 
('Pain Gamming', 'LoL');

insert into times (nome_times,jogo) values 
('Red Canids', 'Valorant');

insert into jogadores (nickname, id_times) values
('Aspas', 1),
('Less', 1),
('Fallen', 2),
('Tinowns', 3),
('Aegis', 4);

insert into partidas(id_times, mapa, pontos) values
(1,'Ascent', 13),
(1,'Blind', 11),
(2, 'Mirage', 16),
(3, 'Summoner Rift', 1);

select 
	jogadores.nickname, 
    times.nome_times,
    partidas.mapa,
    partidas.pontos
from jogadores
inner join times on jogadores.id_times = times.id_times
inner join partidas on jogadores.id_times = partidas.id_times
    
