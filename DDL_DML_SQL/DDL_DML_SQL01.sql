-- Em caso de emergência, dropar a database
use master
go
drop database DDL_DML_SQL01

create database DDL_DML_SQL01
go 
use DDL_DML_SQL01

go
drop table if exists users
create table users(
	id integer not null identity(1,1),
	name varchar(45) not null,
	username varchar(45) not null constraint UQ_users_username unique, --Evita ter que procurar o nome da constraint toda vez 
	password varchar(45) not null default('123mudar'),
	email varchar(45) not null

	primary key (id)
)

go
drop table if exists projects
create table projects(
	id int not null identity(10001,1),
	name varchar(45) not null,
	description varchar(45),
	date date not null check (date > '01/09/2014')

	primary key (id)
)

go
drop table if exists users_has_projects
create table users_has_projects(
	users_id integer not null,
	projects_id integer not null

	primary key (users_id, projects_id)
	foreign key (users_id) references users (id),
	foreign key (projects_id) references projects (id)
)

alter table users drop constraint UQ_users_username
go
alter table users alter column username varchar(10) not null
go
alter table users add constraint UQ_users_username unique (username)

alter table users alter column password varchar(8) not null

exec sp_help users

insert into users (name, username, password, email) values
	('Maria','Rh_maria',default,'maria@empresa.com'),
	('Paulo','Ti_paulo','123@456','paulo@empresa.com'),
	('Ana','Rh_ana',default,'ana@empresa.com'),
	('Clara','Ti_clara',default,'clara@empresa.com'),
	('Aparecido','Rh_apareci','55@!cido','aparecido@empresa.com')

insert into projects (name, description, date) values
	('Re-folha','Refatoração das Folhas','05/09/2014'),
	('Manutenção PC´s','Manutenção PC´s','06/09/2014'),
	('Auditoria',null,'07/09/2014')

insert into users_has_projects (users_id, projects_id) values
	('1','10001'),
	('5','10001'),
	('3','10003'),
	('4','10002'),
	('2','10002')

update projects set date = '12-09-2014' where name = 'Manutenção PC´s'
update users set username = 'Rh_cido' where name = 'Aparecido'
update users set password = '888@*' where username = 'Rh_maria' and password = '123mudar'
delete from users_has_projects where users_id = '2' and projects_id = '10002'

--Conferir tudo ao mesmo tempo
select * from users
select * from projects
select * from users_has_projects