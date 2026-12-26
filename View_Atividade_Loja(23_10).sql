/*
Nível Básico
Visão de Produtos em Stock (vw_produtos_disponiveis) Crie uma VIEW que exiba o código (id), nome e preço de todos os produtos
que possuem quantidade em stock maior que zero.

Visão de Clientes de São Paulo (vw_clientes_sp) Crie uma VIEW que liste o código (id), nome, e-mail e telefone de todos os clientes
que residem no estado de São Paulo ('SP').

Visão de Pedidos Pendentes (vw_pedidos_pendentes) Crie uma VIEW que apresente o código do pedido (id), o código do cliente
(id_cliente) e a data do pedido (data_pedido) apenas para os pedidos com status 'Pendente'.
--

Nível Intermediário
Visão de Produtos com Stock Baixo (vw_estoque_baixo) Crie uma VIEW que exiba o código (id), nome, descrição e a quantidade em 
stock dos produtos que possuem menos de 20 unidades.

Visão de Detalhes do Cliente com Endereço (vw_cliente_endereco_completo) Crie uma VIEW que traga o nome do cliente, e-mail, 
telefone, rua, número, complemento, bairro, cidade e estado, unificando as tabelas cliente e endereco.

Visão de Resumo de Pedidos (vw_resumo_pedidos) Crie uma VIEW que liste o código do pedido, o nome do cliente, a cidade de entrega, 
a data do pedido e o status atual.

Visão de Histórico de Compras por Produto (vw_historico_produto) Crie uma VIEW que mostre o nome do produto, o código do pedido em 
que foi vendido, a quantidade vendida e o preço unitário praticado na venda.
--

Nível Avançado
Visão de Faturação Total por Pedido (vw_total_por_pedido) Crie uma VIEW que apresente o código do pedido, a data, o nome do cliente e 
o valor total do pedido (soma de quantidade * preco_unitario).

Visão de Total Gasto por Cliente (vw_faturamento_cliente) Crie uma VIEW que exiba o nome do cliente e o valor total acumulado gasto 
por ele em todas as suas compras no sistema.

Visão dos Produtos Mais Vendidos (vw_top_produtos_vendidos) Crie uma VIEW que liste o nome do produto e a quantidade total de unidades vendidas até o momento.
*/

use mydb;


-- 1. stock
create view vw_produtos_disponiveis as 
select id, nome, preco from produto where estoque > 0;

-- 2. clientes
create view vw_clientes as select c.id, c.nome, c.email, c.telefone
from cliente as c
inner join `endereço` as e on c.cep = e.cep where e.estado = 'sp';


-- 3. pedidos pendentes
create view vw_pedidos_pendentes as 
select id, id_cliente, data_pedido from pedido where status = 'pendente';


-- 4. stock baixo
create view vw_estoque_baixo as 
select id, nome, descricao, estoque from produto where estoque < 20;


-- 5. endereço completo
create view vw_cliente_endereco_completo as
select c.nome, c.email, c.telefone,
       e.rua, c.numero, c.complemento,
       e.bairro, e.cidade, e.estado
from cliente as c
inner join `endereço` as e on c.cep = e.cep;


-- 6. resumo de pedidos
create view vw_resumo_pedidos as
select p.id as id_pedido,
       c.nome as nome_cliente,
       e.cidade as cidade_entrega,
       p.data_pedido, p.status
from pedido as p
inner join cliente c on p.id_cliente = c.id
inner join `endereço` as e on c.cep = e.cep;


-- 7. compras por produto
create view vw_historico_produto as
select pr.nome as nome_produto,
       pp.pedido_id as id_pedido,
       pp.quantidade,
       pp.preco_unitario
from pedido_produto as pp
inner join produto as pr on pp.produto_id = pr.id;


-- 8. total por pedido
create view vw_total_por_pedido as
select p.id as id_pedido,
       p.data_pedido,
       c.nome as nome_cliente,
       sum(pp.quantidade * pp.preco_unitario) as valor_total
from pedido as p
inner join cliente as c on p.id_cliente = c.id
left join pedido_produto as pp on p.id = pp.pedido_id group by p.id, p.data_pedido, c.nome;


-- 9. total gasto por cliente
create view vw_faturamento_cliente as
select c.nome as nome_cliente,
sum(pp.quantidade * pp.preco_unitario) as valor_total_gasto
from cliente as c
inner join pedido as p on c.id = p.id_cliente
inner join pedido_produto as pp on p.id = pp.pedido_id group by c.id, c.nome;


-- 10. mais vendidos
create view vw_top_produtos_vendidos as
select pr.nome as nome_produto,
sum(pp.quantidade) as total_unidades_vendidas
from produto as pr inner join pedido_produto as pp on pr.id = pp.produto_id group by pr.id, pr.nome;



-- selects
SELECT * FROM vw_produtos_disponiveis;
SELECT * FROM vw_clientes;
SELECT * FROM vw_pedidos_pendentes;
SELECT * FROM vw_estoque_baixo;
SELECT * FROM vw_cliente_endereco_completo;
SELECT * FROM vw_resumo_pedidos;
SELECT * FROM vw_historico_produto;
SELECT * FROM vw_total_por_pedido;
SELECT * FROM vw_faturamento_cliente;
SELECT * FROM vw_top_produtos_vendidos;