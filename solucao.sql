create database implant_sist;
use implant_sist;

create table categorias(
	idCategoria int not null auto_increment,
    nomeCategoria varchar(50),
    constraint pk_categoria primary key (idCategoria));
    
show tables;
describe categorias;

create table clientes(
	idCliente int not null primary key auto_increment,
    nomeCliente varchar(62),
    emailCli varchar(59),
    cidadeCli varchar(40),
    data_cadastro date);
    
show tables;
describe clientes;

create table produtos(
	idProd int not null primary key auto_increment,
    nomeProd varchar(55),
    precoProd decimal(10,2),
    estoqueProd int,
    idCategoria int,
    foreign key (idCategoria) references categorias(idCategoria));
    
    show tables;
    describe produtos;
    
create table vendedores(
	idvend int not null primary key auto_increment,
    nomeVend varchar(53),
    comissaoVend decimal(5,2),
    data_admissao date);
    
   show tables;
   describe vendedores;
   
create table pedidos(
	idPedido int not null primary key auto_increment,
    dataPedido date,
    idCliente int,
    idvend int,
    totalPedido decimal(10,2),
    foreign key (idCliente) references clientes (idCliente),
    foreign key (idvend) references vendedores (idvend));
    
    show tables;
    describe pedidos;
    
    alter table clientes add telefoneCli varchar(15);
    alter table vendedores rename column comissaoVend to percentual_ganho;
    
    insert into categorias (nomeCategoria) values ('Hardware');
    insert into categorias (nomeCategoria) values ('Software');
    insert into categorias (nomeCategoria) values ('Redes');
    insert into categorias (nomeCategoria) values ('Segurança da Informação');
    insert into categorias (nomeCategoria) values ('Banco de Dados');
    
select * from categorias;
    
insert into clientes (nomecliente, emailcli, cidadecli, data_cadastro) values ('joao silva', 'joao@gmail.com', 'muriae', '2026-02-01');
insert into clientes (nomecliente, emailcli, cidadecli, data_cadastro) values ('maria oliveira', 'maria@gmail.com', 'uba', '2026-02-02');
insert into clientes (nomecliente, emailcli, cidadecli, data_cadastro) values ('carlos souza', 'carlos@gmail.com', 'vicosa', '2026-02-03');
insert into clientes (nomecliente, emailcli, cidadecli, data_cadastro) values ('ana paula', 'ana@gmail.com', 'visconde do rio branco', '2026-02-04');
insert into clientes (nomecliente, emailcli, cidadecli, data_cadastro) values ('lucas ferreira', 'lucas@gmail.com', 'guarani', '2026-02-05');
insert into clientes (nomecliente, emailcli, cidadecli, data_cadastro) values ('fernanda lima', 'fernanda@gmail.com', 'senador firmino', '2026-02-06');
insert into clientes (nomecliente, emailcli, cidadecli, data_cadastro) values ('bruno alves', 'bruno@gmail.com', 'tocantins', '2026-02-07');
insert into clientes (nomecliente, emailcli, cidadecli, data_cadastro) values ('juliana costa', 'juliana@gmail.com', 'astolfo dutra', '2026-02-08');
insert into clientes (nomecliente, emailcli, cidadecli, data_cadastro) values ('rafael martins', 'rafael@gmail.com', 'cataguases', '2026-02-09');
insert into clientes (nomecliente, emailcli, cidadecli, data_cadastro) values ('patricia rocha', 'patricia@gmail.com', 'ervecalia', '2026-02-10');

select * from clientes;

insert into produtos (nomeprod, precoprod, estoqueprod, idcategoria) values ('ssd 1tb', 499.90, 10, 1);
insert into produtos (nomeprod, precoprod, estoqueprod, idcategoria) values ('placa mae asus', 799.90, 7, 1);
insert into produtos (nomeprod, precoprod, estoqueprod, idcategoria) values ('windows 11 home', 699.90, 15, 2);
insert into produtos (nomeprod, precoprod, estoqueprod, idcategoria) values ('editor de video pro', 299.90, 20, 2);
insert into produtos (nomeprod, precoprod, estoqueprod, idcategoria) values ('roteador gigabit', 279.90, 12, 3);
insert into produtos (nomeprod, precoprod, estoqueprod, idcategoria) values ('cabo de rede cat6', 29.90, 100, 3);
insert into produtos (nomeprod, precoprod, estoqueprod, idcategoria) values ('antivirus premium', 149.90, 25, 4);
insert into produtos (nomeprod, precoprod, estoqueprod, idcategoria) values ('backup corporativo', 899.90, 6, 4);
insert into produtos (nomeprod, precoprod, estoqueprod, idcategoria) values ('curso mysql online', 89.90, 40, 5);
insert into produtos (nomeprod, precoprod, estoqueprod, idcategoria) values ('licenca sql server', 1999.90, 4, 5);

select * from produtos;

insert into vendedores (nomevend, percentual_ganho, data_admissao) values ('carlos almeida', 5.00, '2022-01-15');
insert into vendedores (nomevend, percentual_ganho, data_admissao) values ('mariana silva', 7.50, '2023-03-10');
insert into vendedores (nomevend, percentual_ganho, data_admissao) values ('roberto costa', 6.25, '2021-08-22');
insert into vendedores (nomevend, percentual_ganho, data_admissao) values ('fernanda lima', 8.00, '2024-05-05');
insert into vendedores (nomevend, percentual_ganho, data_admissao) values ('julio santos', 4.75, '2020-11-30');

select * from vendedores;

insert into pedidos (datapedido, idcliente, idvend, totalpedido) values ('2026-02-01', 1, 1, 789.90);
insert into pedidos (datapedido, idcliente, idvend, totalpedido) values ('2026-02-02', 2, 2, 1299.50);
insert into pedidos (datapedido, idcliente, idvend, totalpedido) values ('2026-02-03', 3, 3, 459.80);
insert into pedidos (datapedido, idcliente, idvend, totalpedido) values ('2026-02-04', 4, 4, 2399.00);
insert into pedidos (datapedido, idcliente, idvend, totalpedido) values ('2026-02-05', 5, 5, 199.90);
insert into pedidos (datapedido, idcliente, idvend, totalpedido) values ('2026-02-06', 6, 1, 999.99);
insert into pedidos (datapedido, idcliente, idvend, totalpedido) values ('2026-02-07', 7, 2, 349.75);
insert into pedidos (datapedido, idcliente, idvend, totalpedido) values ('2026-02-08', 8, 3, 1599.40);
insert into pedidos (datapedido, idcliente, idvend, totalpedido) values ('2026-02-09', 9, 4, 275.60);
insert into pedidos (datapedido, idcliente, idvend, totalpedido) values ('2026-02-10', 10, 5, 1849.30);

select * from pedidos;

update produtos set precoprod = precoprod * 1.10 where idcategoria = 1;
update clientes set emailcli = 'joaosilva_novo@gmail.com' where nomecliente = 'joao silva';
update produtos set estoqueprod = 0 where idprod = 4;
delete from pedidos where idpedido = 5;
select * from produtos where precoprod < 1.00;
delete from produtos where precoprod < 1.00;
alter table vendedores add column cpf varchar(14), add constraint unique_cpf unique (cpf);
update clientes set cidadecli = 'muriaemg' where cidadecli = 'muriae';
select * from clientes where cidadecli like '%mur%';
insert into produtos (nomeprod, precoprod, estoqueprod, idcategoria) values ('servidor empresarial', 5000.00, 5, 1);
select * from produtos where precoprod = 5000.00;
delete from vendedores where nomevend = 'carlos almeida';
select * from vendedores where idvend = 3;
delete from vendedores where idvend = 3;
alter table vendedores add column status varchar(20);
delete from vendedores where idvend = 3;
update vendedores set status = 'inativo' where idvend = 3;
select * from vendedores where status = 'ativo';
alter table pedidos add column observacao varchar(255);

create temporary table fornecedores_teste (
    idFornecedor int auto_increment primary key,
    nomeFornecedor varchar(100),
    emailFornecedor varchar(100),
    telefoneFornecedor varchar(20)
);
show tables;
select * from fornecedores_teste;
drop temporary table fornecedores_teste;
update categorias set nomecategoria = 'componentes internos' where nomecategoria = 'hardware';
insert into clientes (nomecliente, emailcli, cidadecli, data_cadastro) values ('ana tech', 'anatech@gmail.com', 'muriae', curdate());
select * from clientes where nomecliente = 'ana tech';
update vendedores set percentual_ganho = 0.15;
update vendedores set percentual_ganho = 15.00;
delete from clientes where emailcli is null;
alter table pedidos modify column totalpedido decimal(15,2);
insert into pedidos (datapedido, idcliente, idvend, totalpedido)
values (
    curdate(),
    1,
    (select max(idvend) from vendedores),
    1200.00
);
select * from pedidos order by idpedido desc;
select nomeprod, precoprod from produtos;
select nomeprod, precoprod from produtos where precoprod > 2000.00;
select nomecliente from clientes where nomecliente like 'M%';
select * from pedidos where dataPedido between '2026-01-01' and '2026-02-15';
select nomeprod, precoprod from produtos order by precoprod asc;
select nomeprod, precoprod, estoqueprod from produtos where estoqueprod < 5 and precoprod > 500.00;
select nomecliente, cidadecli from clientes where cidadecli = 'muriae' or cidadecli = 'cataguases';
select count(*) as total_clientes from clientes;
select sum(totalpedido) as valor_total_vendas from pedidos;
select avg(precoprod) as media_preco from produtos;
select nomeprod as Nome_Item, precoprod as Preco_Venda from produtos;
select cidadecli, count(*) as total_clientes from clientes group by cidadecli;
select p.nomeprod as produto, c.nomecategoria as categoria from produtos p inner join categorias c on p.idcategoria = c.idcategoria;
select p.idpedido, c.nomecliente from pedidos p inner join clientes c on p.idcliente = c.idcliente;
select v.nomevend, p.totalpedido from pedidos p inner join vendedores v on p.idvend = v.idvend;
select nomecliente, emailcli from clientes where emailcli like '%@outlook.com';
select idcategoria, count(*) as total_produtos from produtos group by idcategoria;
select v.nomevend, sum(p.totalpedido) as faturamento_total from pedidos p inner join vendedores v on p.idvend = v.idvend group by v.nomevend;
select c.nomecliente, p.datapedido, v.nomevend from pedidos p inner join clientes c on p.idcliente = c.idcliente inner join vendedores v on p.idvend = v.idvend;
select nomevend, data_admissao from vendedores order by data_admissao asc;
select nomeprod, idcategoria from produtos where idcategoria <> 1;
select nomeprod, idcategoria from produtos where idcategoria != 1;
select nomevend, percentual_ganho from vendedores where percentual_ganho between 10.00 and 20.00;
select round(avg(totalpedido), 2) as Media_Faturamento from pedidos;
select distinct cidadecli from clientes;
select p.idpedido, p.datapedido, p.totalpedido, v.nomevend from pedidos p inner join vendedores v on p.idvend = v.idvend where v.idvend = 1;
select sum(precoprod * estoqueprod) as total_investido from produtos;
select cidadecli, count(*) as total_clientes from clientes group by cidadecli order by total_clientes desc;
select * from pedidos where datapedido between '2026-02-01' and '2026-02-29' and totalpedido > 1000.00;
select p.idpedido,
       c.nomecliente,
       p.datapedido,
       p.totalpedido
from pedidos p
inner join clientes c
    on p.idcliente = c.idcliente
where c.nomecliente like '%s/a%';

select c.nomecliente as cliente,
       pr.nomeprod as produto,
       pr.precoprod as valor_produto,
       v.nomevend as vendedor
from pedidos p
inner join clientes c on p.idcliente = c.idcliente
inner join vendedores v on p.idvend = v.idvend
inner join produtos pr on p.idprod = pr.idprod
order by p.datapedido;


create table itens_pedido (
    idItem int auto_increment primary key,
    idPedido int,
    idProd int,
    quantidade int,
    constraint fk_pedido foreign key (idPedido) references pedidos(idPedido),
    constraint fk_produto foreign key (idProd) references produtos(idProd)
);


show tables;