drop database if exists db_tecno_help;
create database if not exists db_tecno_help;
use db_tecno_help;

create table setores (
    id_setor INT auto_increment PRIMARY KEY,
    nome_setor VARCHAR(100) not null,
    descricao_setor VARCHAR(100)
);

create table clientes (
    id_clientes INT auto_increment PRIMARY KEY,
    nome VARCHAR(100) not null,
    email VARCHAR(100),
    idade INT default 0
);

create table funcionarios (
    id_funcionarios INT auto_increment PRIMARY KEY,
    nome_funcionarios VARCHAR(100) not null,
    cargo VARCHAR(50),
    salario DECIMAL(10,2),
    id_setor INT not null,
    foreign key (id_setor) references setores (id_setor)
);

create table equipamentos (
    id_equipamento INT auto_increment PRIMARY KEY,
    nome_equipamento VARCHAR(100) not null,
    data_cadastro DATE,
    id_clientes INT not null,
    foreign key (id_clientes) references clientes (id_clientes)
);

create table servicos (
    id_servicos INT auto_increment PRIMARY KEY,
    nome_servico VARCHAR(100) not null,
    descricao_servico VARCHAR(100),
    preco DECIMAL(10, 2) not null
);

create table ordens_servico (
    id_os INT auto_increment PRIMARY KEY,
    data_abertura DATETIME not null,
    status_os VARCHAR(30) default 'Aberta', 
    id_clientes INT not null,
    id_funcionarios INT not null, 
    foreign key (id_clientes) references clientes (id_clientes),
    foreign key (id_funcionarios) references funcionarios (id_funcionarios)
);

create table itens_os (
    id_item INT auto_increment PRIMARY KEY,
    id_os INT not null,
    id_servicos INT not null,
    id_equipamento INT not null,
    quantidade INT default 1,
    valor_unitario DECIMAL(10,2) not null,
    foreign key (id_os) references ordens_servico (id_os),
    foreign key (id_servicos) references servicos (id_servicos),
    foreign key (id_equipamento) references equipamentos (id_equipamento)
);

insert into setores (id_setor, nome_setor, descricao_setor) values
(1, 'Tecnologia', 'Suporte e manutenção de equipamentos'),
(2, 'Administrativo', 'Organização e gestão da empresa'),
(3, 'Atendimento', 'Atendimento aos clientes'),
(4, 'Financeiro', 'Controle financeiro da empresa'),
(5, 'Comercial', 'Vendas e relacionamento');

insert into clientes (id_clientes, nome, email, idade) values 
(1, 'Arthur Resta', 'arthur@gmail.com', 16),
(2, 'Gabriel Bersi', 'gabriel@gmail.com', 17),
(3, 'Giovana Correia','giovana@gmail.com', 18),
(4, 'Isabela Padilha', 'isabela@gmail.com', 17),
(5, 'Thomas Alves', 'thomas@gmail.com', 31);

insert into funcionarios (id_funcionarios, nome_funcionarios, cargo, salario, id_setor) values
(1, 'Renata Silva', 'Técnica', 2800.00, 1),
(2, 'Mariana Maraisa', 'Gerente', 4500.00, 2),
(3, 'Douglas Santos', 'Atendente', 2200.00, 3),
(4, 'Gabriel Valentino', 'Analista Financeiro', 3200.00, 4),
(5, 'Juliane Costa', 'Vendedora', 2500.00, 5);

insert into equipamentos (id_equipamento, nome_equipamento, data_cadastro, id_clientes) values
(1, 'Notebook Dell', '2026-11-20', 1),
(2, 'Computador Lenovo', '2026-11-20', 2),
(3, 'Notebook Acer', '2026-11-21', 3),
(4, 'Computador HP', '2026-11-22', 4),
(5, 'Notebook Samsung', '2026-11-23', 5);

insert into servicos (id_servicos, nome_servico, descricao_servico, preco) values
(1, 'Formatação', 'Formatação de computadores', 150.00),
(2, 'Limpeza', 'Limpeza interna de computadores', 80.00),
(3, 'Manutenção', 'Manutenção de hardware', 200.00),
(4, 'Instalação', 'Instalação de programas', 100.00),
(5, 'Recuperação de dados', 'Recuperação de arquivos', 250.00);

insert into ordens_servico (id_os, data_abertura, status_os, id_clientes, id_funcionarios) values
(1, '2026-11-20 09:00:00', 'Aberta', 1, 1),
(2, '2026-11-20 10:30:00', 'Em Andamento', 2, 1),
(3, '2026-11-21 14:00:00', 'Concluída', 3, 2),
(4, '2026-11-22 15:30:00', 'Aberta', 4, 3),
(5, '2026-11-23 11:00:00', 'Concluída', 5, 1);

insert into itens_os (id_item, id_os, id_servicos, id_equipamento, quantidade, valor_unitario) values
(1, 1, 1, 1, 1, 150.00),
(2, 2, 2, 2, 1, 80.00),
(3, 3, 3, 3, 1, 200.00),
(4, 4, 4, 4, 1, 100.00),
(5, 5, 5, 5, 1, 250.00);


-- VIEW
create view vw_resumo_os as
select 
    o.id_os,
    c.nome as cliente,
    f.nome_funcionarios as tecnico,
    o.status_os,
    o.data_abertura
from ordens_servico o
join clientes c on o.id_clientes = c.id_clientes
join funcionarios f on o.id_funcionarios = f.id_funcionarios;

-- procedure
delimiter $$
create procedure sp_inserir_os(
    in p_data datetime,
    in p_status varchar(30),
    in p_id_cliente int,
    in p_id_funcionario int
)
begin
    insert into ordens_servico (data_abertura, status_os, id_clientes, id_funcionarios)
    values (p_data, p_status, p_id_cliente, p_id_funcionario);
end $$
delimiter ;

-- FUNCTION
delimiter $$
create function fn_valor_total_os(p_id_os int) 
returns decimal(10,2)
deterministic
begin
    declare total decimal(10,2);
    select sum(quantidade * valor_unitario) into total
    from itens_os
    where id_os = p_id_os;
    return ifnull(total, 0.00);
end $$
delimiter ;

-- TRIGGER 
delimiter $$
create trigger trg_aviso_status_os
before insert on ordens_servico
for each row
begin
    if new.status_os is null then
        set new.status_os = 'Aberta';
    end if;
end $$
delimiter ;

-- ETAPA 3
update funcionarios
set salario = 100000
WHERE id_funcionarios = 1;

-- delete from funcionarios;

select nome, email from clientes;

-- ETAPA 4
-- SELECT com WHERE, INNER JOIN, LEFT JOIN, RIGHT JOIN, GROUP BY e Funções de agregação.
select * from funcionarios 
where salario > 3000;

--
select o.id_os, c.nome as cliente, f.nome_funcionarios as tecnico, o.status_os
from ordens_servico o
inner join clientes c on o.id_clientes = c.id_clientes
inner join funcionarios f on o.id_funcionarios = f.id_funcionarios;

--
select c.nome, o.id_os, o.status_os
from clientes c
left join ordens_servico o on c.id_clientes = o.id_clientes;

--
select f.nome_funcionarios, o.id_os, o.status_os
from ordens_servico o
right join funcionarios f on o.id_funcionarios = f.id_funcionarios;

--
select f.nome_funcionarios as tecnico, count(o.id_os) as total_atendimentos
from funcionarios f
left join ordens_servico o on f.id_funcionarios = o.id_funcionarios
group by f.id_funcionarios, f.nome_funcionarios;

-- agregação em count

-- Funçoes em SQL
select day('2026-11-21');
--
select round(avg(salario), 2) as media_salarial from funcionarios;
--
select upper(nome) as nome_maiusculo, email from clientes;

-- Subconsultas
select nome, email 
from clientes 
where id_clientes in (select id_clientes from ordens_servico);

-- etapa 5
start transaction;
update ordens_servico set status_os = 'Em Andamento' where id_os = 1;
savepoint sp_antes_finalizar;

update ordens_servico 
set status_os = 'Concluída' 
where id_os = 1;

rollback to sp_antes_finalizar;
commit;

--
DELIMITER $$
CREATE PROCEDURE sp_consultar_os_por_situacao(IN p_status VARCHAR(30))
BEGIN
    SELECT * 
    FROM vw_acompanhamento_os 
    WHERE status_os = p_status;
END $$
DELIMITER ;

--
DELIMITER $$
CREATE FUNCTION fn_calcular_total_os(p_id_os INT) 
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE v_total DECIMAL(10,2);
    
    SELECT SUM(quantidade * valor_unitario) INTO v_total
    FROM itens_os
    WHERE id_os = p_id_os;
    
    RETURN IFNULL(v_total, 0.00);
END $$
DELIMITER ;

--
CREATE TABLE historico_status_os (
    id_historico INT AUTO_INCREMENT PRIMARY KEY,
    id_os INT,
    status_anterior VARCHAR(30),
    status_novo VARCHAR(30),
    data_alteracao DATETIME
);

--
DELIMITER $$
CREATE TRIGGER trg_registrar_mudanca_status
AFTER UPDATE ON ordens_servico
FOR EACH ROW
BEGIN
    IF OLD.status_os <> NEW.status_os THEN
        INSERT INTO historico_status_os (id_os, status_anterior, status_novo, data_alteracao)
        VALUES (NEW.id_os, OLD.status_os, NEW.status_os, NOW());
    END IF;
END $$
DELIMITER ;
