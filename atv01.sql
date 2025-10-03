create database locacao;
use locacao;

create table cliente(
    codigoCliente integer primary key auto_increment,
    nome varchar(45) not null,
    endereco varchar(45),
    bairro varchar(45),
    cidade varchar(45),
    uf varchar(2),
    telefone varchar(12)
);

create table titulo(
	codigoTitulo integer primary key auto_increment,
    nome varchar(45),
    tipo varchar(45),
	locado int
);

create table locacoes(
    codigoLocacao int primary key auto_increment,
    codigoCliente int not null,
    codigoTitulo int not null,
    dataSaida date not null,
    dataRetorno date,
    
    constraint cliente_locacoes foreign key (codigoCliente) references cliente(codigoCliente),
    constraint titulo_locacoes foreign key (codigoTitulo) references titulo(codigoTitulo)
);

#comandos dml

#INSERTS
#titulo
		insert into titulo (nome, tipo, locado) values ('cafe com teu pai','terror',20);
		insert into titulo (nome, tipo, locado) values ('pequeno principe','drama',12);
		insert into titulo (nome, tipo, locado) values ('48 leis do poder', 'ação', 60);
        insert into titulo (nome, tipo, locado) values ('indiao de taubate','romance',1);
        insert into titulo (nome, tipo, locado) values ('brasil em furia','terror',10);
	
#client
		insert into cliente (nome, endereco, bairro, cidade, uf, telefone) values ('chorao','rua charlie brown jr',' rock','roll','n','123456789101');
        insert into cliente (nome, endereco, bairro, cidade, uf, telefone) values ('lula','rua roubo','bairro picanha e cervejinha','roubar','br','123456789112');
        insert into cliente (nome, endereco, bairro, cidade, uf, telefone) values ('bolsonaro','rua armas','familia','bairro patria','br','1234526789121');
        insert into cliente (nome, endereco, bairro, cidade, uf, telefone) values ('serjao berranteiro','rua da onça','bairro daora','irada','sp','1234567894');
        insert into cliente (nome, endereco, bairro, cidade, uf, telefone) values ('chaves','rua do limoeiro','bairro dos pobre','sdf','ag','123412414');
        
#DELETE
        delete from  cliente 
        where nome = 'chorao';
        
        delete from cliente
		where nome = 'chaves';
        
        delete from cliente 
        where bairro = 'bairro picanha e cervejinha';
        
        delete from titulo
        where nome = 'cafe com teu pai';
        
        delete from titulo
        where tipo = 'drama';
	
		delete from titulo
        where locado = 10 ;
#UPDATE

update cliente
set telefone = '99999-9999'
where nome = 'lula';


update cliente
set cidade = 'São Paulo', uf = 'SP'
where nome = 'bolsonaro';

update titulo
set tipo = '45.00'
where nome = 'pequeno principe';