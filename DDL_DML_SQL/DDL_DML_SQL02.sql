--Em caso de emergencia, dropar a database
use master
go
drop database if exists DDL_DML_SQL02

create database DDL_DML_SQL02
go
use DDL_DML_SQL02

drop table if exists filme
create table filme (
	id integer not null,
	titulo varchar(40) not null,
	ano integer check(ano <= 2021)

	primary key (id)
)
go
drop table if exists estrela
create table estrela (
	id integer not null,
	nome varchar(50)

	primary key (id)
)
go
drop table if exists filme_estrela
create table filme_estrela (
	filme_id integer not null,
	estrela_id integer not null,

	primary key (filme_id, estrela_id),
	foreign key (filme_id) references filme (id),
	foreign key (estrela_id) references estrela (id)
)
go
drop table if exists dvd
create table dvd (
	num integer not null,
	data_fabricacao date not null check(data_fabricacao < getdate()),
	filme_id integer not null

	primary key (num)
	foreign key(filme_id) references filme (id)
)
go
drop table if exists cliente
create table cliente(
	num_cadastro integer not null,
	nome varchar(70) not null,
	logradouro varchar(150) not null,
	num integer not null check(num > 0),
	cep char(8)

	primary key (num_cadastro)
)
go
drop table if exists locacao
create table locacao (
	DVDnum integer not null,
	Clientenum_cadastro integer not null,
	data_locacao date not null default(getdate()),
	data_devolucao date not null,
	constraint chk_data_devolucao check (data_devolucao > data_locacao),
	valor decimal(7,2) not null check(valor > 0)

	primary key (DVDNum, Clientenum_cadastro, data_locacao)
	foreign key (DVDNum) references dvd (num),
	foreign key (Clientenum_cadastro) references cliente (num_cadastro)
)

--Esquema:
alter table estrela add nome_real varchar(50)
alter table filme alter column titulo varchar(80) not null

--Considere os dados:
insert into filme (id, titulo, ano) values
	('1001', 'Whiplash', '2015'),
	('1002', 'Birdman', '2015'),
	('1003', 'Interestelar', '2014'),
	('1004', 'A Culpa é das estrelas', '2014'),
	('1005', 'Alexandre e o Dia Terrível, Horrível, Espantoso e Horroroso','2014'),
	('1006', 'Sing', '2016')

select * from filme

insert into estrela (id, nome, nome_real) values
	('9901', 'Michael Keaton', 'Michael John Douglas'),
	('9902', 'Emma Stone', 'Emily Jean Stone'),
	('9903', 'Miles Teller', NULL),
	('9904', 'Steve Carell', 'Steven John Carell'),
	('9905', 'Jennifer Garner', 'Jennifer Anne Garner')

select * from estrela

insert into filme_estrela (filme_id, estrela_id) values
	('1002', '9901'),
	('1002', '9902'),
	('1001', '9903'),
	('1005', '9904'),
	('1005', '9905')

select * from filme_estrela

insert into dvd (num, data_fabricacao, filme_id) values
	('10001', '2020-12-02', '1001'),
	('10002', '2019-10-18', '1002'),
	('10003', '2020-04-03', '1003'),
	('10004', '2020-12-02', '1001'),
	('10005', '2019-10-18', '1004'),
	('10006', '2020-04-03', '1002'),
	('10007', '2020-12-02', '1005'),
	('10008', '2019-10-18', '1002'),
	('10009', '2020-04-03', '1003')

select * from dvd

insert into cliente (num_cadastro, nome, logradouro, num, cep) values
	('5501', 'Matilde Luz', 'Rua Síria', '150', '03086040'),
	('5502', 'Carlos Carreiro', 'Rua Bartolomeu Aires', '1250', '04419110'),
	('5503', 'Daniel Ramalho', 'Rua Itajutiba', '169', NULL),
	('5504', 'Roberta Bento', 'Rua Jayme Von Rosenburg', '36', NULL),
	('5505', 'Rosa Cerqueira', 'Rua Arnaldo Simões Pinto', '235', '02917110')

select * from cliente

insert into locacao (DVDnum, Clientenum_cadastro, data_locacao, data_devolucao, valor) values
	('10001', '5502', '2021-02-18', '2021-02-21', '3.50'),
	('10009', '5502', '2021-02-18', '2021-02-21', '3.50'),
	('10002', '5503', '2021-02-18', '2021-02-19', '3.50'),
	('10002', '5505', '2021-02-20', '2021-02-23', '3.00'),
	('10004', '5505', '2021-02-20', '2021-02-23', '3.00'),
	('10005', '5505', '2021-02-20', '2021-02-23', '3.00'),
	('10001', '5501', '2021-02-24', '2021-02-26', '3.50'),
	('10008', '5501', '2021-02-24', '2021-02-26', '3.50')

select * from locacao

--Operações com dados:
update cliente set cep = '08411150' where num_cadastro = '5503'
update cliente set cep = '02918190' where num_cadastro = '5504'
select * from cliente

update locacao set valor = '3.25' where Clientenum_cadastro = '5502'
select * from locacao

update locacao set valor = '3.10' where Clientenum_cadastro = '5501' 
select * from locacao

update dvd set data_fabricacao = '2019-07-14' where num = '10005'
select * from dvd

update estrela set nome_real = 'Miles Alexander Teller' where nome = 'Miles Teller'
select * from estrela

delete from filme where titulo = 'Sing'
select * from filme

--Consultar: 
--1
select titulo, ano from filme where ano = '2014'
--2
select id, titulo, ano from filme where titulo = 'Birdman'
--3
select id, titulo, ano from filme where titulo like '%plash'
--4
select id, nome, nome_real from estrela where nome like 'Steve%'
--5
select data_fabricacao, convert(varchar, data_fabricacao, 103) as fab from dvd where data_fabricacao >= '2020-01-01'
--6
select DVDnum, data_locacao, data_devolucao, valor, valor + 2.00 as valor_com_multa from locacao where Clientenum_cadastro = '5505'
--7
select nome, logradouro, num, cep from cliente where nome = 'Matilde Luz'
--8
select nome, nome_real from estrela where nome = 'Michael Keaton'
--9
select num_cadastro, nome, logradouro + ' ' + cast(num as varchar) + ' ' + cep as end_comp from cliente where num_cadastro >= '5503'