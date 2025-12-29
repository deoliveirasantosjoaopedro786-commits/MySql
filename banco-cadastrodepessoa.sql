-- drop database cadastro;
create database cadastro;
use cadastro;

create table pessoa (
    id int auto_increment not null primary key,
    nome varchar(100) not null,
    estado_civil enum('Solteiro','Casado','Namorando', 'Viúvo', 'Divorciado') not null,
    data_nascimento date not null,
    local_nascimento varchar(100) not null,
    rg char(12) not null unique,
    cpf char(14) not null unique,
    pensao float not null
);

create table pessoaTrabalho(
	id int auto_increment not null primary key,
    registro_empregador int(10) not null,
    funcao varchar(50) not null not null,
    emprego_anterior varchar(100) not null,
    empre_anter_de date not null,
    empre_anter_ate date not null,
    salario float not null,
    admitido date not null
);

create table enderecoResidencia(
	id int auto_increment not null primary key,
	residencia varchar(200) not null,
	residencia_anterior varchar(200) not null,
    bairro varchar(100) not null,
    cidade varchar(100) not null,
    cidade_anterior varchar(100) not null,
    qtd_tempo_residencia_hoje int not null,
    qtd_tempo_residencia_ante int not null,
    telefone varchar(13) not null,
    aluguel float not null,
    casapropria boolean,
    tempo_residencia int not null
);

create table enderecoServico(
	id int not null primary key,
    local_trabalho varchar(200) not null,
    endereco_trabalho varchar(200) not null,
    cidade_trabalho varchar(100) not null,
	telefone_empressa char(13) not null
);
create table conjuge (
    id int auto_increment primary key,
    nome varchar(120) not null,
    rg varchar(20) not null unique,
    data_nascimento date not null,
    local_trabalho varchar(200) not null,
    registro_empregador varchar(50) not null,
    admitido date not null,
    salario float not null,
    telefone char(13) not null
);

create table parente_amigo(
    id int auto_increment primary key,
    nome varchar(120) not null,
    parente varchar(50) not null,
    rua varchar(200) not null,
    bairro varchar(100) not null,
    cidade varchar(100) not null,
    telefone varchar(13) not null
);

create table referenciacomercial(
	id int auto_increment not null primary key,
    nome varchar(120) not null,
    fornecedor varchar(120) not null,
    email varchar(150) not null,
    telefone varchar(13) not null
);
-- inserção de dados
-- pessoa
insert into pessoa (nome, estado_civil, data_nascimento, local_nascimento, rg, cpf, pensao) values
('joao pedro da silva', 'Solteiro', '2005-11-14', 'embu das artes', '12.345.678-9', '123.456.789-00', 0),
('maria fernanda soares', 'Casado', '1998-02-20', 'sao paulo', '23.456.789-0', '234.567.890-11', 150),
('carlos eduardo lima', 'Solteiro', '2001-06-10', 'cotia', '34.567.890-1', '345.678.901-22', 0),
('ana beatriz cardoso', 'Divorciado', '1987-09-05', 'tupa', '45.678.901-2', '456.789.012-33', 300),
('ricardo alves moura', 'Viúvo', '1990-12-01', 'carapicuiba', '56.789.012-3', '567.890.123-44', 0);

-- pessoaTrabalho
insert into pessoatrabalho (funcao, registro_empregador, emprego_anterior, empre_anter_de, empre_anter_ate, salario, admitido) values
('atendente', 998877, 'auxiliar de estoque', '2022-01-10', '2023-02-10', 1850.75, '2023-03-01'),
('programador junior', 556644, 'estagiario ti', '2021-03-01', '2022-12-01', 3200.00, '2023-01-15'),
('repositorio', 112233, 'entregador', '2020-05-10', '2021-02-10', 1600.40, '2021-03-01'),
('auxiliar administrativo', 889900, 'jovem aprendiz', '2019-02-01', '2020-01-20', 2200.50, '2020-02-10'),
('vendedor', 774411, 'balconista', '2021-04-14', '2023-01-01', 2500.90, '2023-02-01');

-- referencial Comercial
insert into referenciacomercial (nome, fornecedor, telefone, email) values
('carlos mendes', 'supermercado solar', '11 90001-0001', 'carlos.solar@example.com'),
('marina oliveira', 'loja verde mix', '11 90001-0002', 'marina.verdemix@example.com'),
('bruno silva', 'construçao forte', '11 90001-0003', 'bruno.forte@example.com'),
('ana souza', 'papelaria arco', '11 90001-0004', 'ana.arco@example.com'),
('felipe cardoso', 'hortifruti central', '11 90001-0005', 'felipe.central@example.com');

-- conjuge
insert into conjuge (nome, rg, local_trabalho, data_nascimento, registro_empregador, salario, admitido, telefone) values
('maria luiza ferreira', '98.765.432-1', 'lojas silva', '2006-03-22', '556677', 2100.50, '2024-06-01', '11 98888-7777'),
('juliana martins', '65.432.198-7', 'supermercado ideal', '1999-07-10', '332211', 1800.00, '2023-05-14', '11 97777-5566'),
('carla monteiro', '55.333.222-1', 'farmacia vida', '1995-10-01', '778899', 2500.90, '2022-04-01', '11 95555-4444'),
('lucas ferreira', '44.221.110-9', 'lojas center', '1998-01-15', '445566', 3000.00, '2021-03-10', '11 96666-2222'),
('bruna almeida', '11.222.333-4', 'restaurante sabor bom', '2000-05-20', '123987', 1950.60, '2024-02-01', '11 94444-3333');

-- parente_amigo
insert into parente_amigo (nome, parente, rua, bairro, cidade, telefone) values
('carlos eduardo', 'tio', 'rua das margaridas, 44', 'jardim paineiras', 'embu das artes', '11 97777-2222'),
('amanda rodrigues', 'prima', 'rua das flores, 90', 'vila maria', 'taboao da serra', '11 98888-1122'),
('marcos antunes', 'amigo', 'av paulista, 1000', 'bela vista', 'sao paulo', '11 91234-5678'),
('joana cardoso', 'tia', 'rua ipiranga, 22', 'centro', 'carapicuiba', '11 98765-4433'),
('pedro henrique', 'amigo', 'rua das oliveiras, 77', 'jardim sao lucas', 'itapecerica da serra', '11 92345-8877');

-- enderoservico
insert into enderecoservico (id, local_trabalho, endereco_trabalho, cidade_trabalho, telefone_empressa) values
(1, 'padaria sabor bom', 'rua jose manoel, 700', 'embu das artes', '11 4788-1122'),
(2, 'supermercado ideal', 'av central, 900', 'taboao da serra', '11 4233-1199'),
(3, 'farmacia vida', 'rua das acacias, 55', 'carapicuiba', '11 4788-6655'),
(4, 'lojas center', 'rua tiradentes, 20', 'cotia', '11 4999-8877'),
(5, 'restaurante sabor caseiro', 'av joao paulo, 330', 'itapecerica da serra', '11 4667-2233');

-- enderecoresisdencial
insert into enderecoresidencia (residencia, residencia_anterior, bairro, cidade, cidade_anterior, qtd_tempo_residencia_hoje, qtd_tempo_residencia_ante, telefone, aluguel, casapropria, tempo_residencia) values
('rua das violetas, 123', 'rua das acacias, 55', 'centro', 'embu das artes', 'taboao da serra', 24, 12, '11 99999-0000', 850.00, false, 24),
('av brasil, 500', 'rua titanio, 10', 'vila maria', 'sao paulo', 'carapicuiba', 36, 18, '11 92222-1111', 1200.00, false, 36),
('rua das palmeiras, 88', 'rua dos coqueiros, 13', 'jardim oliveira', 'cotia', 'itapevi', 12, 24, '11 93333-2222', 950.00, false, 12),
('rua ipiranga, 400', 'rua jardim, 22', 'centro', 'carapicuiba', 'osasco', 48, 24, '11 94444-3333', 0, true, 48),
('rua do limoeiro, 715', 'av paulistinha, 101', 'jardim sao lucas', 'itapecerica da serra', 'embu das artes', 18, 12, '11 95555-4444', 700.00, false, 18);

-- selects test
/*select*from enderecoservico;
select*from pessoa;
select*from pessoatrabalho;
select*from parente_amigo;
select*from enderecoresidencia;
select*from conjuge;
select*from referenciacomercial;*/

-- update
update pessoa set nome = 'João Pedro de Oliveira Santos' where id = 1;
update conjuge set salario = salario + 500 where id = 1;

-- delete
delete from parente_amigo where id = 3;
delete from referenciacomercial where id = 1;

-- select
select id, nome from pessoa where nome = 'João Pedro de Oliveira Santos';