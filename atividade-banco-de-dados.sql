drop database clinica;
/*criando uma tabela estruturada */
CREATE DATABASE clinica /* criar o banco */
DEFAULT CHARACTER SET utf8mb4 /*é a forma como o banco vai armazenar os textos */
DEFAULT COLLATE utf8mb4_general_ci;

use clinica;

describe paciente;
describe consulta;


create table paciente(
	id int not null auto_increment,
	nome varchar (40) not null,
	nascimento date,
	sexo enum ('M','F'),
	peso decimal (5,2),
	nacionalidade varchar (20) default "Brasil",
    primary key (id)
);

create table consulta(
	idconsulta int not null auto_increment,
	especialidade varchar (30) not null,
	descricao varchar (50) not null,
	valor decimal (6,2) not null,
    data_consulta date,
    primary key (idconsulta)
);



alter table paciente add consulta_agendada int;

alter table paciente
add foreign key (consulta_agendada)
references consulta(idconsulta);

select * from paciente;
select * from consulta;

/*pacientes*/
insert into paciente(nome,nascimento,sexo,peso,nacionalidade)
values('Murilo',"2007-03-26",'m',72.00,'Brasil');

insert into paciente(nome,nascimento,sexo,peso,nacionalidade)
values('renan',"2006-08-16",'m',80.00,'Brasil');

insert into paciente(nome,nascimento,sexo,peso,nacionalidade)
values('lucas',"2000-12-7",'m',69.00,'Brasil');


/*consultas*/
insert into consulta(especialidade,descricao,valor,data_consulta)
values("cardiologia","exame do coraçao",200,2025);

insert into consulta(especialidade,descricao,valor,data_consulta)
values("dermatologia","exame da pele",200,2025);


update paciente set
nacionalidade = "italia"
where id = 1;

update consulta set
especialidade = "dentista"
where idconsulta = 1;

update consulta set
descricao = "cuida dos dentes"
where idconsulta = 1;

delete from paciente where id = 4;
 
select nome, peso from pacientes where peso < 60;
select nome, nacionalidade from pacientes where nacionalidade != "Brasil";
select especialidade, valor from consultas where valor > 300;

/*select nome, altura from pessoas where altura > 1.50;*/