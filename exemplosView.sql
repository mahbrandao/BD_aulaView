create database bD_View;
use bD_View;

create table funcionario(
cod int primary key auto_increment,
nome varchar(255),
especialidade varchar (255)
);

create table dependentes(
cod int primary key auto_increment,
cod_func int,
nome varchar(255),
foreign key (cod_func) references funcionario(cod)
);

insert into funcionario( nome, especialidade)
values ('Sandra', 'Cardiologista'),
('Rosa', 'Florista'),
('Marta', 'Jogadora'),
('Clara', 'Ginecologista'),
('Eliane', 'Vendedora');

insert into dependentes( nome, cod_func)
values ('Carla', 1),
('Carolina',2),
('Flavio',3),
('Marina', 4),
('Roberta', 5);

# criando uma view
create view VW_LISTA_FUNCIONARIOS as 
select cod, nome, especialidade
from funcionario;

#executando uma view
select * from VW_LISTA_FUNCIONARIOS
where cod = 1;

#segundo exemplo
create view VW_LISTA_DEPENDENTES as 
select cod, nome, cod_func
from dependentes;

#executando uma view
select * from VW_LISTA_DEPENDENTES;

#terceiro exemplo - funcionário sem especialidades
create view VW_FUNCIONARIO_SEM_ESPECIALIDADE as
select cod, nome, especialidade
from funcionario
where especialidade is null;

select * from VW_FUNCIONARIO_SEM_ESPECIALIDADE;

#quarto exemplo - funcionario com nome iniciado por "a"
create view VW_FUNCIONARIO_POR_LETRA_A as
select cod, nome, especialidade
from funcionario
where nome like '*A%';

select * from  VW_FUNCIONARIO_POR_LETRA_A;

select * from funcionario;

create view VW_FUNCIONARIOS_COM_DEPENDENTES as 
select f.nome as nome_funcionario, d.nome as nome_dependente
from funcionario f
inner join dependentes d
on f.cod = d.cod_func;

select * from VW_FUNCIONARIOS_COM_DEPENDENTES;

# sexto exemplo - mostrar num de dep por fun
create view VW_MOSTRAR_NUM_DEPENDENTES_POR_FUNCIONARIO as
select f.nome as nome_funcionario, count(d.cod) as qtde_dependentes
from funcionario f
inner join dependentes d
on f.cod = d.cod_func
group by f.nome;

select * from VW_MOSTRAR_NUM_DEPENDENTES_POR_FUNCIONARIO;



