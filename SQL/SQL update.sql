-- ALTERAR A CARGA HORARIA DO CURSO HTML5
update cursos
set carga = 50
where nome = 'HTML5';

-- ALTERAR A CARGA HORARIA DOS CURSOS NA LISTA
update cursos 
set carga = 60
where nome IN('HTML5', 'CSS3', 'JAVASCRIPT');

-- ALTERAR DUAS COLUNAS DE UM DETERMINADO REGISTRO
update cursos
set carga = 40, totalaulas = 25
where id = 18;

select * from cursos;
use dbescola;

delete from cursos
where id in (8,3,4);

--

delete from cursos 
where carga = 15 or ano = '2015'
