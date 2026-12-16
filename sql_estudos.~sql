/*
create user estudo identified by "estudo123";  Criei um usuario
grant connect, resource to estudo;               Da privilegios
alter user estudo quota unlimited on users;      Permite usar mais espaco em disco

select 'Ola Oracle' as mensagem from dual;       }Selects
select sysdate from dual;                        }=
select user from dual;                           }=
select '' from dual;                             }=

create table clientes (
       id              number generated always as identity primary key,
       nome            varchar(100) not null,
       email           varchar(150) unique,
       cidade          varchar(60),
       uf              char(2),
       data_nascimento date,
       ativo           char(1) default 's' not null check (ativo in('s', 'n')),
       data_cadastro   date default sysdate not null
);     Criando uma tabela

insert into clientes (nome, email, cidade, uf, data_nascimento)
values ('Guilherme Bugmann', 'guibugmann@email', 'Blumenau', 'SC', date '2004-10-11');

insert into clientes (nome, cidade, uf)
values ('Rodrigo Pires', 'Blumenaum', 'SC');

Inseri informaçoes de clientes

select * from clientes;
select nome, cidade from clientes where uf= 'SC' order by nome;
select * from clientes where nome like 'G%';
select * from clientes where cidade in ('Blumenau', 'Pomerode');
Select * from clientes where data_nascimento is null;
select* from clientes order by data_cadastro desc fetch first 5 rows only; 
Fazendo selects para consulta

update clientes set cidade = 'Gaspar' where id = 2;
delete from clientes where id = 2;
atualizando e deletando 

select * from clientes for update
Clicar no cadeado permite editar tabela sem comandos 

select count(*) from clientes;  Mostra quantidade de linhas
delete from clientes;           deleta toda a tabela
rollback;                       backup

select * from clientes where uf='SC' order by nome;
Exercicio 2 

select * from clientes where email like '%@gmail.com';
Exercicio 3


select * from clientes order by data_cadastro desc fetch first 5 rows only;
Exercicio 4


select * from clientes where data_nascimento is null;
Exercicio 5


update clientes set ativo = 'n' where id = 11;
Exercicio 6


create table produtos (
       id              number generated always as identity primary key,
       descricao       varchar(300) not null,
       preco           number(12,2),
       estoque         integer,
       ativo           char(1) default 's' not null check (ativo in('s', 'n'))
);       
Exercicio 7


select * from produtos for update;

update produtos p set p.preco = (p.preco+(p.preco*0.1)) where p.preco < 50;
Exercicio 8


create table pedidos(
       id          number generated always as identity primary key,
       cliente_id  number not null,
       data_pedido date default sysdate not null,
       status      varchar(20) default 'aberto' not null 
                   check (status in ('aberto', 'pago', 'enviado', 'cancelado')),
       constraint fk_pedidos_cliente foreign key (cliente_id) references clientes(id)
);

create table itens_pedido(
       id             number generated always as identity primary key,
       pedido_id      number not null,
       produto_id     number not null,
       quantidade     number(10) not null check (quantidade>0),
       preco_unitario number (12,2) not null,
       constraint fk_itens_pedido  foreign key (pedido_id)  references pedidos  (id),
       constraint fk_itens_produto foreign key (produto_id) references produtos (id)
);


-- Pedidos com o nome do cliente
select p.id, p.data_pedido, c.nome
from pedidos p
join clientes c on c.id = p.cliente_id;

-- Itens de cada pedido
select p.id as pedido, c.nome as cliente, pr.descricao as produto,
       i.quantidade, i.preco_unitario,
       i.quantidade * i.preco_unitario as subtotal
from pedidos p
join clientes c on c.id = p.cliente_id
join itens_pedido i on i.pedido_id = p.id
join produtos pr on pr.id = i.produto_id
order by p.id;
       
-- Todos os clientesm com ou sem pedido
select c.nome, p.id as pedido
from clientes c
left join pedidos p on p.cliente_id = c.id;  

select c.nome, p.id    
from clientes c, pedidos p
where p.cliente_id(+) = c.id; --Equivale ao left join acima


-- Total vendido por cliente, so quem passou de R$500,00
select c.nome,
       count(distinct p.id) as qtd_pedidos,
       sum(i.quantidade * i.preco_unitario) as total
from clientes c
join pedidos p      on p.cliente_id = c.id
join itens_pedido i on i.pedido_id = p.id
where p.status <> 'cancelado'
group by c.nome
having sum(i.quantidade * i.preco_unitario) > 500
order by total desc;


select nome,
       case
               when data_nascimento is null then 'Não informado'
               when months_between(sysdate, data_nascimento) / 12 < 18 then 'Menor'
       end as faixa
from clientes;

-- Funciona, mas impede o uso do indice na coluno (Modulo 9)
where trunc(data_pedido) = date '2026-12-02'

select * from pedidos p

-- Melhor: um intervalo
where p.data_pedido >= TO_DATE('07/12/2026 08:35', 'DD/MM/RRRR HH24:MI')
  and p.data_pedido >= date '2026-12-07'

--EXERCICIO 1
select p.id, c.nome
from pedidos p
join clientes c on c.id = p.cliente_id;


--EXERCICIO 2
select * from clientes
select * from pedidos
select * from itens_pedido

select p.id pedido, 
       sum(i.quantidade * i.preco_unitario) as valor_total
from itens_pedido i
inner join pedidos p on i.pedido_id = p.id
group by p.id

--Exercicio 3
-- Todos os clientesm sem pedido
select c.id, c.nome
from clientes c
left join pedidos p on p.cliente_id = c.id
where p.id is null; 

--Exercicio 4
select p.id, p.descricao, 
       sum(i.quantidade) as qnt_vendida
from produtos p
inner join itens_pedido i on i.produto_id = p.id
group by p.id, p.descricao
order by qnt_vendida desc
fetch first 1 row only;

--Exercicio 5
select to_char(p.data_pedido, 'MM/RRRR') as mes,
       sum(i.quantidade * i.preco_unitario) as faturamento
from pedidos p
join itens_pedido i on i.pedido_id = p.id
group by to_char(p.data_pedido, 'MM/RRRR')
order by to_date(to_char(p.data_pedido, 'MM/RRRR'), 'MM/RRRR');

--Exercicio 6
select p.id, p.data_pedido, p.status, c.nome as cliente
from pedidos p
join clientes c on c.id = p.cliente_id
where p.data_pedido>= sysdate-30
order by p.data_pedido desc;

--Exercicio 7
select upper(c.nome) as nome,
       nvl(c.cidade, 'Nao informada') as cidade
from clientes c;

--Exercicio 8
select p.id, c.nome
from pedidos p, clientes c
where c.id(+) = p.cliente_id;


--Produtos acima do preco medio
select descricao, preco
from produtos
where preco > (select avg(preco) from produtos);

--Clientes que ja compraram (EXISTS costuma ser a forma mais eficiente)
select c.nome
from clientes c
where exists (select 1 from pedidos p where p.cliente_id = c.id);

-- Clientes que nunca compraram
select c.nome
from clientes c
where not exists (select 1 from  pedidos p where p.cliente_id = c.id);

with total_pedido as (
     select pedido_id, sum(quantidade * preco_unitario) as total
     from itens_pedido
     group by pedido_id
)
select c.nome, round(avg(t.total), 2) as ticket_medio
from total_pedido t
inner join pedidos p on p.id = t.pedido_id
inner join clientes c on c.id = p.cliente_id
group by c.nome
order by ticket_medio desc;


select c.nome, p.id as pedido, t.total,
       row_number() over (partition by c.id order by t.total desc) as posicao,
       sum(t.total) over (partition by c.id)
total_cliente,
       lag(t.total) over (partition by c.id order by p.data_pedido) as
pedido_anterior
from (select pedido_id, sum(quantidade * preco_unitario) as total
     from itens_pedido group by pedido_id) t
inner join pedidos p  on p.id = t.pedido_id
inner join clientes c on c.id = p.cliente_id;           


create table produtos_importacao (
       descricao varchar(300) not null,
       preco     number(12,2),
       estoque   integer
);
insert into produtos_importacao (descricao, preco, estoque)
values ('aa', 99.90, 10);

insert into produtos_importacao (descricao, preco, estoque)
values ('teste', 49.90, 5);


select * from produtos_importacao;


merge into produtos d
using produtos_importacao o
   on (d.descricao = o.descricao)
when matched then
    update set d.preco = o.preco
when not matched then
    insert (descricao, preco, estoque) values (o.descricao, o.preco, o.estoque);         


select * from produtos;

--view uma conseulta salva
create or replace view vw_vendas_cliente as
select c.id, c.nome, sum(i.quantidade * i.preco_unitario) as total
from clientes c
inner join pedidos p      on p.cliente_id = c.id
inner join itens_pedido i on i.pedido_id = p.id
group by c.id, c.nome;

-- indice: acelera busca e JOINs por essa coluna
create index ix_pedidos_cliente on pedidos (cliente_id);

-- dequence: o jeito tradicional de gerar IDs (muito comum em sistemas legados)
create sequence seq_cupom start with 1 increment by 1;
select seq_cupom.nextval from dual;

Sistemas mais antigos não usam IDENTITY: usam uma SEQUENCE e um trigger ou o NEXTVAL direto no INSERT. Você vai encontrar muito disso.


--select * from (select * from produtos order by preco desc) where rownum <= 5;

--Exercicio 1
select p.id, p.descricao
from produtos p
where not exists (select 1
                  from itens_pedido i
                  where i.produto_id = p.id);
--Exercicio 1,2
select p.id, p.descricao
from produtos p
left join itens_pedido i on i.produto_id = p.id
where i.id is null;

--Exercicio 2
with total_pedido as (
     select pedido_id,
            sum(quantidade * preco_unitario) as total
     from itens_pedido
     group by pedido_id
)
select nvl(c.cidade, 'Nao informada') as cidade,
       count(*)                        as qtd_pedidos,
       round(avg(t.total), 2)         as ticket_medio
from total_pedido t
join pedidos p on p.id = t.pedido_id
join clientes c on c.id = p.cliente_id
group by nvl(c.cidade, 'Nao informada')
order by ticket_medio desc;                   

--Exercicio 3
with total_pedido as (
     select pedido_id,
            sum(quantidade * preco_unitario) as total
     from itens_pedido
     group by pedido_id
),
ranking as (
       select c.id as cliente_id,
              c.nome,
              p.id as pedido,
              t.total,
              row_number() over (partition by c.id
                                 order by t.total desc) as posicao
      from total_pedido t
      inner join pedidos p on p.id = t.pedido_id
      inner join clientes c on c.id = p.cliente_id                                
)
select cliente_id, nome, pedido, total
from ranking
where posicao = 1
order by total desc;


--Exercicio 4
with mensal as (
     select trunc(p.data_pedido, 'MM')         as mes,
            sum(i.quantidade * preco_unitario) as faturamento
     from pedidos p
     inner join itens_pedido i on i.pedido_id = p.id
     where p.status <> 'cancelado'
     group by trunc(p.data_pedido, 'MM')
)
select to_char(mes, 'MM/RRRR') as mes,
       faturamento,
       sum(faturamento) over (partition by extract(year from mes)
                              order by mes) as acumulado_ano
from mensal
order by mes;

--Exercicio 5
with mensal as (
     select trunc(p.data_pedido, 'MM')      as mes,
            sum(i.quantidade * i.preco_unitario) as faturamento
     from pedidos p
     inner join itens_pedido i on i.pedido_id = p.id
     where p.status <> 'cancelado'
     group by trunc(p.data_pedido, 'MM')        
)
select to_char(mes, 'MM/RRRR')                             as mes_ano,
       faturamento,
       lag(faturamento) over (order by mes)                as mes_anterior,
       faturamento - lag(faturamento) over ( order by mes) as variacao,
       round((faturamento - lag(faturamento) over (order by mes))
             / nullif(lag(faturamento) over (order by mes), 0) * 100, 2) as variacao_pct
from mensal
order by mes;                          


DECLARE
      -- declaracoes (opicional): variaveis, constantes, cursores
      v_total number := 0;

BEGIN
      -- codigo (obrigatorio)
      select count(*) into v_total from clientes;
      dbms_output.put_line('Total de clientes: ' || v_total);
EXCEPTION   
      --tratamento de erros (opcional)
      when others then
        dbms_output.put_line('erro; ' || sqlerrm);
end;                                  
/
set serveroutput on      
SET SERVEROUTPUT ON
/

DECLARE
    c_taxa       constant number := 0.10;
    v_nome       clientes.nome%type;  --mesmo tipo da coluna
    v_cliente    clientes%rowtype;    --uma linha inteira da tabela
    v_ativo      boolean := true;
begin
    select * into v_cliente from clientes where id = 3;
    dbms_output.put_line(v_cliente.nome || ' - ' || v_cliente.cidade);
end;
/  
     
DECLARE
    v_total number;
BEGIN
    select nvl(sum(quantidade*preco_unitario), 0) into v_total
    from itens_pedido where pedido_id = 3;
    
    if v_total = 0 then
       dbms_output.put_line('Pedido vazio');
    elsif v_total < 500 then
       dbms_output.put_line('Pedido pequeno');
    else
       dbms_output.put_line('Pedido grande');
    end if;
    
    for i in 1 .. 5 loop
      dbms_output.put_line('Volta' || i);
    end loop;
end;
/  

DECLARE
    v_nome clientes.nome%type;

BEGIN
    select nome into v_nome from clientes where id = 999;
EXCEPTION     
    when no_data_found then 
      dbms_output.put_line('Cliente nao encontrado');
    when too_many_rows then
      dbms_output.put_line('Mais de um cliente encontrado');
end;
/

declare
      v_cliente clientes%rowtype;
begin
      select * into v_cliente
      from clienteswhere id = 1;
      
      dbms_output.put_line(v_cliente.nome || '-' || v_cliente.cidade);
end;
/   

DECLARE
      v_id_pedido pedidos.id_pedido%type := 1001;
      v_total     pedidos.total%type;
      v_categoria varchar(10);
BEGIN
  select total
    into v_total
    from pedidos
   where id_pedido = v_id_pedido;

   if v_total < 100 then
    v_categoria := 'Pequeno';
   elsif v_total < 500 then
    v_categoria := 'Medio';
   else
    v_categoria := 'Grande'
   end if;

   dbms_output.put_line('Pedido' || v_id_pedido ||
                        ' | Total: ' || to_char(v_total, 'FM999G999G990D00') ||
                        ' | Classificacao: ' || v_categoria);
                        
EXCEPTION
  when no_data_found then
    dbms_output.put_line('Pedido ' || v_id_pedido || ' nao encontrado.');
end;
/                                        


DECLARE
  v_id_pedido  pedidos.id%TYPE := 3;
  v_total      NUMBER;
  v_categoria  VARCHAR2(10);
BEGIN
  SELECT NVL(SUM(i.quantidade * i.preco_unitario), 0)
    INTO v_total
    FROM pedidos p
    LEFT JOIN itens_pedido i ON i.pedido_id = p.id
   WHERE p.id = v_id_pedido
   GROUP BY p.id;

  IF v_total < 100 THEN
    v_categoria := 'Pequeno';
  ELSIF v_total < 500 THEN
    v_categoria := 'Medio';
  ELSE
    v_categoria := 'Grande';
  END IF;

  DBMS_OUTPUT.PUT_LINE('Pedido ' || v_id_pedido ||
                       ' | Total: ' || TO_CHAR(v_total, 'FM999G999G990D00') ||
                       ' | Classificacao: ' || v_categoria);
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('Pedido ' || v_id_pedido || ' nao encontrado.');
END;
/


begin
for i in 1 .. 10 loop
  dbms_output.put_line('7 x ' || i || ' = ' || (7*i));
end loop;
end;  


declare
    v_cliente_id clientes.id%type := 9999;
    v_nome       clientes.nome%type;
begin
    select nome
    into v_nome
    from clientes
    where id = v_cliente_id;
    
    dbms_output.put_line('Cliente' || v_nome);   
exception
    when no_data_found then
        dbms_output.put_line('Cliente ' || v_cliente_id || ' nao encontrado');
end;    
/

declare
        v_produto_id  produtos.id%type := 4;
         v_qta_baixa  number := 10;
           v_estoque  produtos.estoque%type;
begin
  select nvl(estoque, 0)        
        into v_estoque
        from produtos
        where id = v_produto_id
         for update;
         
   if v_estoque < v_qta_baixa then
     raise_application_error(-20001,
     ' | Estoque insuficiente para produto ' || v_produto_id ||
     ': disponivel ' || v_estoque || ', solicitado ' || v_qta_baixa);     
   end if;
   
   update produtos
          set estoque = v_estoque - v_qta_baixa
          where id = v_produto_id;
          
   dbms_output.put_line('Baixa realizada. Produto ' || v_produto_id ||
                        ' | Estoque anterior: ' || v_estoque ||
                        ' | Estoque atual: ' || (v_estoque - v_qta_baixa));              
exception
  when no_data_found then
    raise_application_error(-20002, 'Produto ' || v_produto_id || ' nao encontrado');
end;              

  
 create or replace procedure prc_adicionar_item (
        p_pedido_id  in itens_pedido.pedido_id%type,
        p_produto_id in itens_pedido.produto_id%type,
        p_quantidade in itens_pedido.quantidade%type
) as
  v_preco   produtos.preco%type;
  v_estoque produtos.estoque%type;

begin
  select preco, estoque into v_preco, v_estoque
  from produtos where id = p_produto_id;
  
  if v_estoque < p_quantidade then
     raise_application_error(-20001, 'Estoque insuficiente para o produto ' ||
     p_produto_id);
     end if;
     
     insert into itens_pedido (pedido_id, produto_id, quantidade, preco_unitario)
     values (p_pedido_id, p_produto_id, p_quantidade, v_preco);
     
     update produtos set estoque = estoque - p_quantidade where id = p_produto_id;
exception
   when no_data_found then
     raise_application_error(-20002, 'Produto nao encontrado: ' || p_produto_id);
     end prc_adicionar_item;
     
 
begin
  prc_adicionar_item(p_pedido_id => 4, p_produto_id => 3, p_quantidade => 2);
  commit;
end;         


select o.status, e.line, e.position, e.text
  from user_objects o
  left join user_errors e on e.name = o.object_name
 where o.object_name = 'PRC_ADICIONAR_ITEM';

select * from itens_pedido where pedido_id = 4;
select id, estoque from produtos where id = 3;

select nome, nvl(email, 'nao informado') from clientes


create or replace function fnc_total_pedido (
p_pedido_id in pedidos.id%type
) return number as
  v_total number;
begin
  select nvl(sum(quantidade * preco_unitario), 0) into v_total
  from itens_pedido where pedido_id = p_pedido_id;
  return v_total;
end fnc_total_pedido;

select id, fnc_total_pedido(id) as total from pedidos;
/

create or replace package pkg_vendas as
  function total_pedido (p_pedido_id in number) return number;
  procedure adicionar_item (p_pedido_id in number, p_produto_id in number,
            p_quantidade in number);
  procedure calcular_pedido (p_pedido_id in number);
  end pkg_vendas;
/
create or replace package body pkg_vendas as
  function total_pedido (p_pedido_id in number) return number is ... end;
  procedure adicionar_item (...)is ... end;
  procedure cancelar_pedido (p_pedido_id in number) is ... end;
  end pkg_vendas;
/

begin
  for r in (select id, nome from clientes where ativo = 's' order by nome) loop
    dbms_output.put_line(r.id || ' - ' || r.nome);
  end loop;
end;    


--Exercicio 1
create or replace function fnc_total_pedido (
       p_pedido_id in number
) return number
is
  v_total number(12,2);
begin
  select nvl(sum(quantidade * preco_unitario), 0)
    into v_total
    from itens_pedido
  where pedido_id = p_pedido_id;
  
return v_total;
end fnc_total_pedido;             
/

--Exercicio 2
create or replace procedure prc_adicionar_item (
  p_pedido_id in number,
  p_produto_id in number,
  p_quantidade in number
)
is

  v_preco produtos.preco%type;
  v_estoque produtos.estoque%type
  
begin
  if p-quantidade is null or p_quantidade <= 0 then
    raise_applicatio_error(-20003, 'Quantidade deve ser maior que zero');
  end if;
  
  select preco, estoque
  into v_preco, v_estoque
  from produtos
  where id = p_produto_id
    for update;
    
  if v_estoque < p_quantidade then
    raise_application_error(-20002,
      'Estoque insuficiente: disponivel ' || v_estoque ||
      ', solicitado ' || p_quantidade);
  end if;
  
  insert into itens_pedido (pedido_id, produto_id, quantidade, preco_unitario)
  values (p_pedido_id, p_produto_id, p_quantidade, v_preco);
  
  update produtos
  set estoque = estoque - p_quantidade
  where id = p_produto_id;
  
exception
  when no_data_found then
    raise_applicatio_error(-20001, 'Produto ' || p_produto_id || ' existe');
end prc_adicionar_item; 


--Exercicio 3
create or replace procedure prc_cancelar_pedido (
  p_pedido_id in number
)
is
  v_status pedidos.status%type

begin
  select status
  into v_status
  from pedidos
  where id = pedido_id
    for_update;
    
  if v_status = 'cancelado' then
    raide_application_error(-20010,
    'pedido ' || p_pedido_id || ' ja esta cancelado');
  end if;
  
  update pedidos
    set status = 'cancelado'
    where id = p_pedido_id;
    
exception
  when no_data_found then
    raise_application_error(-20011,
    'pedido ' || p_pedido_id || ' nao existe');
end prc_cancelar_pedido;

--Exercicio 4
create or replace procedure prc_resumo_cliente (
       p_cliente_id in number,
       p_qtd_pedidos out number,
       p_valor_total out number
)                      
is
begin
  select count(distinct p.id),
         nvl(sum(i.quantidade * i.preco_unitario), 0)
    into p_qtd_pedidos, p_valor_total
    from pedidos p
    left join itens_pedido i on i.pedido_id = p.id
    where p.cliente_id = p_cliente_id
    and p.status <> 'cancelado';
end prc_resumo_cliente;
/     

--Exercicio 4
create or replace package pkg_vendas as

       c_status_aberto constatnt varchar2(20) := 'aberto';
       c_status_cancelado constatnt varchar2(20) := 'cancelado';

       e_produto_inexistente exception;
       e_estoque_insuficiente exception;
       e_quantidade_invalida exception;
       e_produto_sem_preco exception;
       e_pedido_cancelado exception;
       e_pedido_inexistente exception;
       
       pragma exception_init(e_produto_inexistente,  -20001);
       pragma exception_init(e_estoque_insuficiente, -20002);
       pragma exception_init(e_quantidade_invalida,  -20003);
       pragma exception_init(e_produto_sem_preco,    -20004);
       pragma exception_init(e_pedido_cancelado,     -20010);
       pragma exception_init(e_pedido_inexistente,   -20011);

       function fnc_total_pedido (p_pedido_id in number) return number;
       
       procedure prc_adicionar_item (
         p_pedido_id  in number,
         p_produto_id in number,
         p_quantidade in number
       );
       
       procedure prc_cancelar_pedido (p_pedido_id in number);
       
       procedure prc_resumo_cliente (
         p_cliente_id     in varchar2,
         p_qtd_pedidos    out number,
         p_valor_total    out number
       );
end pkg_vendas;
/

create or replace package body pkg_vendas as
       
       function fnc_travar_pedido (p_pedido_id in number)
         return pedido.status%type
       is
         v_status pedido.status%type;
       begin
         select status
         into v_status
         from pedidos
         where id = p_pedido_id
               for update;
         
         return v_status;
      exception
        when no_data_found then
          raise_application_error(-20011,
             'pedido ' || p_pedido_id || ' nao existe');
      end fnc_travar_pedido;       

      procedure prc_movimentar_estoque (
        P-produto_id in number,
        p_delta      in number
      )
      is
      begin
        update produtos
        set estoque = nvl(estoque, 0) + p_delta
        where id = p_produto_id;
      end prc_movimentar_estoque;
      
      function fnc_total_pedido (p_pedido_id in number) return number
      is
        v_total number(12,2);
      begin
        select nvl(sum(quantidade * preco_unitario), 0)
        into v_total
        from itens_pedido
        where pedido_id = p_pedido_id
        
        return v_total
      end fnc_total-pedido;
      
      procedure prc_adicionar_item (
        P_pedido_id in number,
        p_produto_id in number,
        p_quantidade in number
      )
      is
        v_status pedidos.status%type;
        v_preco produtos.preco%type;
        v_estoque produtos.estoque%type;
      begin
        if p_quantidade is null or p_quantidade ,=0 then
          raise_applicatio_error(-20003, 'Quantidade deve ser maior que 0');
        end if;
        
        v_status := fnc_travar_pedido(p_pedido_id);
        
        begin
          select preco, nvl(estoque, 0)
          into v_precom, v_estoque
          from produtos
          where id = p_produto_id
            for update;
        exception
          when no_data_foun then
            raise_application_error(-20001,
               'produto ' || p-produto_id || ' nao existe');
       end;
       
       if v_preco is null then
         raise_application_error(-20004,
         'Produto ' || p_produto_id || 'esta sem preco');
       end if;
       
       if v_estoque < v_quantidade then
         raise_application_error(-20002,
         'Estoque insuficiente: disponivel ' || v_estoque ||
         ', solicitado ' || p_quantidade);
       end if;
       
       insert into itens_pedido (pedido_id, produto_id, quantidade, preco_unitario)
       values(p_pedido_id, p_produto_id, p_quantidadem v_preco);
       
       prc_movimentar_estoque(p_produto_id, -p_quantidade_id);
     end prc_adicionar_item;
     
     procedure prc_cancelar_pedido (p_pedido_id in number)
       is
               v_status pedidos.status%type;
       begin
         v_status := fnc_travar_pedido(p_pedido_id);
         
         if v_status = c_status_canceladothen
           raise_application_error(-20010,
           'Pedido ' || p_pedido_id || ' ja cancelado');
         end if;
         
         for r_item in (select produto_id, quantidade
                        from itens_pedido
                        where pedido_id = p_pedido_id
         loop
           prc_movimentar_estoque(r_item.produto_id, r_item.quantidade);
         end loop;
         
         update pedidos
         set status = c_status_cancelado
         where id = p_pedido_id;
       end prc_cancelar_pedido;
       
       procedure prc_resumo_cliente (
         p_cliente_id in number,
         p_qtd_pedidos out number,
         p_valor_total out number
       ) 
       is
       begin
         select count(distinct p.id),
                nvl(sum(i.quantidade * preco_unitario), 0)
         into p_qtd_pedidos, p_valor_total
         from pedidos p
         left join itens_pedido i on i.pedido_id = p.id
         where p.cliente_id = p_cliente_id
         and p.status <> c_status_cancelado;
      end prc_resumo_cliente;
      
end pkg_vendas;
/      

create table log_precos (
       id           number generated always as identity primary key,
       produto_id   number,
       preco_antes  number(12,2),
       preco_depois number(12,2),
       usuario      varchar2(128),
       data_hora    date
);

create or replace trigger trg_produtos_log_preco
after update of preco on produtos
for each row
begin
  insert into log_precos (produto_id, preco_antes, preco_depois, usuario, data_hora)
  values(:old.id, :old.preco, :new.preco, user, sysdate);
end;
/

begin
  update produtos set estoque = estoque -2 where id = 3;
  savepoint depois_estoque;
  
  insert into itens_pedido (pedido_id, produto_id, quantidade, preco_unitario)
  values (2, 3, 2, 89.90);
  
  commit;
exception
  when others then
    rollback;
    
    raise;
end;
/
                 
create or replace trigger trg_produtos_log_preco
after update of preco on produtos
for each row
  when ( old.preco <> new.preco
       or (old.preco is null     and new.preco is not null)
       or (old.preco is not null and new.preco is null))
  begin
    insert into log_precos (produto_id, preco_antes, preco_depois, usuario, data_hora)
    values (:old.id, :old.preco, :new.preco,
            sys_context('userenv','session_user'), sysdate);
end trg_produtos_log_preco;
/

select status from user_objects where object_name = 'TRG_PRODUTOS_LOG_PRECO';
select line, position, text from user_errors where name = 'TRG_PRODUTOS_LOG_PRECO';

SELECT line, position, text
  FROM user_errors
 WHERE name = 'TRG_PRODUTOS_LOG_PRECO'
 ORDER BY sequence;
/



declare
    v_max_antes number;
    v_total     number;
    v_novo_id   number;
    
    function qtd_log return number is
      v_n number;
    begin
      select count(*) into v_n from log_precos;
      return v_n;
    end;
    
    procedure passo (p_titulo varchar2, p_antes number) is
    begin
      dbms_output.put_line(p_titulo || 'linhas novas no log: ' || (qtd_log - p_antes));
    end;
begin
  select nvl(max(id), 0) into v_max_antes from log_precos;
  
  v_total := qtd_log;
  update produtos set preco = 130 where id = 3;
  passo('1. preco do produto 3 de 120 para 130        ', v_total);
  
  v_total := qtd_log;
  update produtos set preco = 130 where id = 3;
  passo('2. preco gravado com o mesmo valor           ', v_total);
  
  v_total := qtd_log;
  update produtos set preco = round(preco * 1.10, 2) where preco < 50;
  passo('3. +10% nos produtos abaixo de 50            ', v_total);
  
  v_total := qtd_log;
  insert into produtos (descricao, preco) values ('teste log', null)
         returning id into v_novo_id;
  update produtos set preco = 50 where id = v_novo_id;
  passo('4. preco de null para 50                     ', v_total);
  
  v_total := qtd_log;
  update produtos set estoque = estoque +1 where id = 3;
  passo('5. alteracao so de estoque                  ', v_total);
  
  dbms_output.put_line('--registros criados neste teste: ');
  for r in (select produto_id,
                   nvl(to_char(preco_antes),  'null') as antigo,
                   nvl(to_char(preco_depois), 'null') as novo,
                   usuario
              from log_precos
             where id > v_max_antes
             order by produto_id)
  loop
    dbms_output.put_line('produto ' || r.produto_id || ': ' ||
                         r.antigo || ' -> ' || r.novo || ' (' || r.usuario || ')');
  end loop;
  
  rollback;
end;
/

create or replace trigger trg_clientes_nome_maiusculo
before insert on clientes
for each row
begin
  :new.nome := upper(:new.nome);
end trg_clientes_nome_maiusculo;
/  

create or replace procedure prc_adicionar_item (
  p_pedido_id  in number,
  p_produto_id in number,
  p_quantidade in number
)
is
  v_status  pedidos.status%type;
  v_preco   produtos.preco%type;
  v_estoque produtos.estoque%type;
begin
 
  if p_quantidade is null or p_quantidade <= 0 then
    raise_application_error(-20003, 'quantidade deve ser maior que 0');
  end if;

  begin
    select status
      into v_status
      from pedidos
     where id = p_pedido_id
       for update;
  exception
    when no_data_found then
      raise_application_error(-20011, 'pedido ' || p_pedido_id || ' nao existe');
  end;

  begin
    select preco, nvl(estoque, 0)
      into v_preco, v_estoque
      from produtos
     where id = p_produto_id
       for update;
  exception
    when no_data_found then
      raise_application_error(-20001, 'produto ' || p_produto_id || ' nao existe');
  end;

  if v_preco is null then
    raise_application_error(-20004, 'produto ' || p_produto_id || ' esta sem preco');
  end if;

  if v_estoque < p_quantidade then
    raise_application_error(-20002,
      'estoque insuficiente: disponivel ' || v_estoque ||
      ', solicitado ' || p_quantidade);
  end if;

  insert into itens_pedido (pedido_id, produto_id, quantidade, preco_unitario)
  values (p_pedido_id, p_produto_id, p_quantidade, v_preco);

  update produtos
     set estoque = v_estoque - p_quantidade
   where id = p_produto_id;

end prc_adicionar_item;
/


declare
  v_antes  number;
  v_depois number;

  procedure erro is
  begin
    dbms_output.put_line('   ERRO ' || sqlcode || ' - ' || sqlerrm);
  end;
begin
  select estoque into v_antes from produtos where id = 3;

  dbms_output.put_line('--- 1. sucesso (2 un. do produto 3 no pedido 2)');
  prc_adicionar_item(2, 3, 2);
  select estoque into v_depois from produtos where id = 3;
  dbms_output.put_line('   estoque: ' || v_antes || ' -> ' || v_depois);

  dbms_output.put_line('--- 2. estoque insuficiente');
  begin
    prc_adicionar_item(2, 3, 999999);
  exception when others then erro;
  end;

  dbms_output.put_line('--- 3. produto inexistente');
  begin
    prc_adicionar_item(2, 999999, 1);
  exception when others then erro;
  end;

  dbms_output.put_line('--- 4. quantidade invalida');
  begin
    prc_adicionar_item(2, 3, 0);
  exception when others then erro;
  end;

  dbms_output.put_line('--- 5. pedido inexistente');
  begin
    prc_adicionar_item(999999, 3, 1);
  exception when others then erro;
  end;

  select estoque into v_depois from produtos where id = 3;
  dbms_output.put_line('estoque final (so o caso 1 baixou): ' || v_depois);

  rollback;
end;
/  

begin
  prc_adicionar_item(2, 3, 1);
end;
/

begin
  prc_adicionar_item(5, 3, 1);
end;
/  
 
select sid, blocking_session, event, seconds_in_wait
  from v$session
 where blocking_session is not null; 
  
rollback; 
  
select id from produtos where id = 3 for update;

select id from produtos where id = 3 for update wait 5; 

rollback; 
 
begin prc_adicionar_item(2, 3, 1); end;
/

begin prc_adicionar_item(5, 4, 1); end;
/

begin prc_adicionar_item(2, 4, 1); end;
/

begin prc_adicionar_item(5, 3, 1); end; 
/  
--rollback;

--rollback;

declare
  procedure tentar_travar_em_outra_transacao is
    pragma autonomous_transaction;
    v_id produtos.id%type;
  begin
    select id into v_id from produtos where id = 3 for update;
    rollback;
  end;
begin
  update produtos set estoque = estoque where id = 3;
  begin
    tentar_travar_em_outra_transacao;
  exception
    when others then
      dbms_output.put_line('Erro: ' || sqlcode || ' - ' || sqlerrm);
  end;
  rollback;
end;
/
 
create or replace procedure prc_log_erro (...)
is
  pragma autonomous_transaction;
begin
  insert into log_erros (...) values (...);
  commit;
exception
  when others then
    rollback;
end prc_log_erro;

exception
  when others then
    prc_log_erro(
      p_origem     => 'PRC_ADICIONAR_ITEM',
      p_codigo     => sqlcode,
      p_mensagem   => sqlerrm,
      p_backtrace  => dbms_utility.format_error_backtrace,
      p_parametros => 'pedido=' || p_pedido_id || ' produto=' || p_produto_id ||
                      ' quantidade=' || p_quantidade);
    raise;

create table vendas_teste as
select level as id,
       trunc(dbms_random.value(1, 5000)) as cliente_id,
       trunc(dbms_random.value(1, 500))  as produto_id,
       round(dbms_random.value(5, 2000), 2) as valor,
       date '2024-01-01' + trunc(dbms_random.value(0, 1000)) as data_venda
from dual
connect by level <= 100000;

explain plan for
select * from vendas_teste where cliente_id = 42;

select * from table(dbms_xplan.display);

create index ix_vendas_cliente on vendas_teste (cliente_id);

create index ix_nome_upper on clientes (upper(nome));
/

begin
  dbms_stats.gather_table_stats(ownname => user, tabname => 'vendas_teste');
end;
/

-- Lento: um UPDATE por linha 
for r un (select id from produtos where estoque = 0) loop 
    update ´produtos ativo = 'n' where id = r.id; 
end loop; 
 
-- Rápido: um único comando 
update produtos set ativo = 'n' where estoque = 0; 

/

begin
  execute immediate 'drop table vendas_teste purge';
exception
  when others then
    if sqlcode != -942 then raise; end if;
end;
/

create table vendas_teste (
  id             number       not null,
  cliente_id     number       not null,
  produto_id     number       not null,
  data_venda     date         not null,
  quantidade     number(10)   not null,
  preco_unitario number(12,2) not null,
  valor_total    number(14,2) not null,
  status         varchar2(20) not null,
  uf             char(2)      not null     
);

declare
  v_ini number := dbms_utility.get_time;
begin
  dbms_random.seed(42);
  
  insert /*+ append */ 
  /*into vendas_teste
         (id, cliente_id, produto_id, data_venda, quantidade, preco_unitario, valor_total, status, uf)
  select id,
         cliente_id,
         produto_id,
         data_venda,
         quantidade,
         preco_unitario,
         quantidade * preco_unitario,
         case when r_status < 0.70 then 'enviado'
              when r_status < 0.90 then 'pago'
              when r_status < 0.97 then 'aberto'
              else                      'cancelado'
        end,
        case when r_uf < 0.50 then 'SC'
             when r_uf < 0.75 then 'PR'
             when r_uf < 0.90 then 'RS'
             when r_uf < 0.97 then 'SP'          
             else                  'RJ'
      end
  from (select rownum                                               as id,
               trunc(dbms_random.value(1, 1001))                    as cliente_id,
               trunc(dbms_random.value(1, 23))                      as produto_id,
               date '2025-01-01' + trunc(dbms_random.value(0, 730)) as data_venda,
               trunc(dbms_random.value(1, 11))                      as quantidade,
               round(dbms_random.value(5, 500), 2)                  as preco_unitario,
               dbms_random.value                                    as r_status,
               dbms_random.value                                    as r_uf
          from (select level from dual connect by level <= 1000) a,
               (select level from dual connect by level <= 1000) b);
               
dbms_output.put_line('linhas inseridas: ' || sql%rowcount);
commit;
dbms_output.put_line('tempo de carga: ' ||
                     round((dbms_utility.get_time - v_ini) / 100, 1) || ' s');
end;  
  
select * from vendas_teste; 

select count(*)
  from vendas_teste;
/

explain plan for
select *
from vendas_teste
where cliente_id = 42;

select *
from table(dbms_xplan.display);

create index ix_vendas_cliente
on vendas_teste (cliente_id);

create index ix_vendas_data
on vendas_teste (data_venda);

explain plan for
select *
from vendas_teste
where trunc(data_venda) = date '2025-03-10';

select *
from table(dbms_xplan.display);

explain plan for
select *
from vendas_teste
where data_venda >= date '2025-03-10'
  and data_venda <  date '2025-03-11';   
  
create index ix_nome_upper
on clientes (upper(nome));
 
SELECT *
FROM clientes
WHERE UPPER(nome) = 'GUILHERME BUGMANN';

explain plan for
select *
from clientes
where upper(nome) = 'GUILHERME BUGMANN';

select *
from table(dbms_xplan.display);

--set timing on;

SELECT COUNT(*)
FROM vendas_teste;

begin
  for r in (
    select id
    from vendas_teste
    where id <= 100000
  ) loop

    update vendas_teste
       set status = 'enviado'
     where id = r.id;

  end loop;

  commit;
end;
/

update vendas_teste
   set status = 'enviado'
 where id <= 100000;

commit;
/

declare
  type t_precos is table of number index by varchar2(100);
  v_precos t_precos;
begin
  v_precos('mouse')   := 89.90;
  v_precos('teclado') := 149.90;
  dbms_output.put_line('moude custa ' || v_precos('mouse'));
end;
/

declare
  type t_ids is table of vendas_teste.id%type;
  v_ids t_ids;
  cursor c is select id from vendas_teste where valor_total < 10;
begin
  open c;
  loop
    fetch c bulk collect into v_ids limit 1000;
    exit when v_ids.count = 0;
    
    forall i in 1 .. v_ids.count
      update vendas_teste set valor_total = valor_total * 1.05 where id = v_ids(i);
  end loop;
  close c;
  commit;
end;
/

declare
  v_tabela varchar2(30) := 'clientes';
  v_total number;
begin
  execute immediate
    'select count(*) from ' || dbms_assert.simple_sql_name(v_tabela) || ' where upper(uf) = :uf'
    into v_total
    using upper('sc');
  dbms_output.put_line(v_total);
end;
/

declare
  type t_precos is table of produtos.preco%type
    index by produtos.descricao%type;
  
  v_precos t_precos;
  
begin
  
  for r in (select descricao, preco from produtos) loop
    v_precos(r.descricao) := r.preco;
  end loop;
  
  
  dbms_output.put_line('moude: ' || v_precos('a'));
  dbms_output.put_line('teclado: ' || v_precos('bbb'));
  
end;
/
    
declare
  v_n number;
begin
  select count(*) into v_n
    from user_constraints
   where table_name = 'vendas_teste' and constraint_type = 'P';

  if v_n = 0 then
    raise_application_error(-20100,
      'crie a PK de vendas_teste antes: alter table vendas_teste add constraint pk_vendas_teste primary key (id)');
  end if;

  select count(*) into v_n from vendas_teste where cliente_id <= 100;
  dbms_output.put_line('linhas que serao processadas: ' || v_n);             
end;
/

declare
  v_ini   number;
  v_linhas number;
  v_seg   number;
  v_t_linha number;
  v_t_bulk  number;
  v_t_sql   number;

  type t_limites is table of pls_integer;
  v_limites t_limites := t_limites(100, 1000, 10000);

  function agora return number is
  begin
    return dbms_utility.get_time;    
  end;
 
  procedure por_linha (p_linhas out number) is
  begin
    p_linhas := 0;
    for r in (select id from vendas_teste where cliente_id <= 100) loop
      update vendas_teste
         set preco_unitario = round(preco_unitario * 1.05, 2),
             valor_total    = quantidade * round(preco_unitario * 1.05, 2)
       where id = r.id;
      p_linhas := p_linhas + sql%rowcount;
    end loop;
  end por_linha;

  procedure em_lote (p_limite in pls_integer, p_linhas out number) is
    type t_ids is table of vendas_teste.id%type;
    v_ids t_ids;
    cursor c is select id from vendas_teste where cliente_id <= 100;
  begin
    p_linhas := 0;
    open c;
    loop
      fetch c bulk collect into v_ids limit p_limite;
      exit when v_ids.count = 0;

      forall i in 1 .. v_ids.count
        update vendas_teste
           set preco_unitario = round(preco_unitario * 1.05, 2),
               valor_total    = quantidade * round(preco_unitario * 1.05, 2)
         where id = v_ids(i);

      p_linhas := p_linhas + sql%rowcount;  
    end loop;
    close c;
  end em_lote;

  procedure sql_puro (p_linhas out number) is
  begin
    update vendas_teste
       set preco_unitario = round(preco_unitario * 1.05, 2),
           valor_total    = quantidade * round(preco_unitario * 1.05, 2)
     where cliente_id <= 100;
    p_linhas := sql%rowcount;
  end sql_puro;

begin
  for rodada in 1 .. 2 loop
    dbms_output.put_line('rodada ' || rodada ||
                         case when rodada = 1 then ' (inclui aquecimento)' end);

    v_ini := agora;  por_linha(v_linhas);  v_t_linha := (agora - v_ini) / 100;
    rollback;
    dbms_output.put_line('linha a linha          : ' || to_char(v_t_linha, 'fm990d00') ||
                         ' s | linhas: ' || v_linhas);

    v_ini := agora;  em_lote(1000, v_linhas);  v_t_bulk := (agora - v_ini) / 100;
    rollback;
    dbms_output.put_line('bulk collect + forall  : ' || to_char(v_t_bulk, 'FM990D00') ||
                         ' s | linhas: ' || v_linhas || ' (limit 1000)');

    v_ini := agora;  sql_puro(v_linhas);  v_t_sql := (agora - v_ini) / 100;
    rollback;
    dbms_output.put_line('update unico (sql puro): ' || to_char(v_t_sql, 'fm990d00') ||
                         ' s | linhas: ' || v_linhas);

    dbms_output.put_line('linha a linha / bulk   : ' ||
                         nvl(to_char(round(v_t_linha / nullif(v_t_bulk, 0), 1), 'fm990a0') || 'x', 'n/d'));
  end loop;

  dbms_output.put_line(' efeito do limit no bulk collect');
  for k in 1 .. v_limites.count loop
    v_ini := agora;  em_lote(v_limites(k), v_linhas);  v_seg := (agora - v_ini) / 100;
    rollback;
    dbms_output.put_line('limit ' || rpad(v_limites(k), 6) || ': ' ||
                         to_char(v_seg, 'fm990a00') || ' s');
  end loop;

  rollback;  
end;
/

declare
  type t_num is table of number;
    v_ped   t_num := t_num(2,   2,   5,   5,   999, 2,    5,   2);
    v_prod  t_num := t_num(3,   4,   999, 1,   3,   5,    6,   8);
    v_qtd   t_num := t_num(2,   0,   1,   3,   1,   1,    4,   -3);
    v_preco t_num := t_num(120, 120, 50,  10,  120, null, 15,  100);  
  
  type t_flags is table of boolean index by pls_integer;
  v_falhou t_flags;
  
  e_dml_errors exception;
  pragma exception_init(e_dml_errors, -24381);
  
  v_inseridas number := 0;
  v_idx       pls_integer;

  function descreve (p_i pls_integer) return varchar2 is
  begin
    return 'pedido=' || v_ped(p_i) ||
           ' produto=' || v_prod(p_i) ||
           ' qtd=' || v_qtd(p_i) ||
           ' preco=' || nvl(to_char(v_preco(p_i)), 'NULL');
  end descreve;
begin
  begin
    
    forall i in 1 .. v_ped.count save exceptions
      insert into itens_pedido (pedido_id, produto_id, quantidade, preco_unitario)
      values (v_ped(i), v_prod(i), v_qtd(i), v_preco(i));

    v_inseridas := sql%rowcount;

exception
    when e_dml_errors then
      v_inseridas := sql%rowcount;      

      dbms_output.put_line('linhas com ERRO: ' || sql%bulk_exceptions.count);
      for j in 1 .. sql%bulk_exceptions.count loop
        v_idx := sql%bulk_exceptions(j).error_index;   
        v_falhou(v_idx) := true;
        dbms_output.put_line(' linha ' || v_idx || ' -> ' ||
                             sqlerrm(-sql%bulk_exceptions(j).error_code));
        dbms_output.put_line('     dados: ' || descreve(v_idx));
      end loop;
  end;

  dbms_output.put_line('linhas inseridas com sucesso: ' || v_inseridas);
  for i in 1 .. v_ped.count loop
    if not v_falhou.exists(i) then
      dbms_output.put_line(' linha ' || i || ' -> OK   ' || descreve(i));
    end if;
  end loop;

  rollback; 
end;
/

create or replace procedure prc_buscar_clientes (
  p_nome     in  varchar2 default null,
  p_cidade   in  varchar2 default null,                                             
  p_uf       in  varchar2 default null,  
  p_clientes out sys_refcursor
)
is
  v_sql    varchar2(2000);
  v_nome   varchar2(4000);
  v_cidade varchar2(4000);
  v_uf     varchar2(100);           
                                           
  function padrao_like (p_texto in varchar2) return varchar2 is
    v_txt varchar2(4000) := trim(p_texto);
  begin
    if v_txt is null then
      return null;
    end if;
    v_txt := replace(v_txt, '\', '\\');
    v_txt := replace(v_txt, '%', '\%');
    v_txt := replace(v_txt, '_', '\_');
    return '%' || upper(v_txt) || '%';
  end padrao_like;
begin
  v_nome   := padrao_like(p_nome);
  v_cidade := padrao_like(p_cidade);

  if trim(p_uf) is not null then
    v_uf := upper(trim(p_uf));
    if length(v_uf) != 2 then
      raise_application_error(-20030, 'uf deve ter 2 letras');
    end if;
  end if;

  v_sql := 'select id, nome, email, cidade, uf, ativo, data_cadastro '
        || 'from clientes where 1 = 1';

  if v_nome is not null then
    v_sql := v_sql || q'[ and upper(nome) like :nome escape '\']';
  else
    v_sql := v_sql || ' and :nome is null';
  end if;

  if v_cidade is not null then
    v_sql := v_sql || q'[ and upper(cidade) like :cidade escape '\']';
  else
    v_sql := v_sql || ' and :cidade is null';
  end if;

  if v_uf is not null then
    v_sql := v_sql || ' and uf = :uf';
  else
    v_sql := v_sql || ' and :uf is null';
  end if;

  v_sql := v_sql || ' order by upper(nome), id';

  open p_clientes for v_sql using v_nome, v_cidade, v_uf;
end prc_buscar_clientes;
/

select status from user_objects where object_name = 'PRC_BUSCAR_CLIENTES';
select line, position, text from user_errors where name = 'PRC_BUSCAR_CLIENTES';

declare
  procedure listar (
    p_titulo in varchar2,
    p_nome   in varchar2 default null,
    p_cidade in varchar2 default null,
    p_uf     in varchar2 default null
  ) is
    v_cur    sys_refcursor;
    v_id     clientes.id%type;
    v_nome   clientes.nome%type;
    v_email  clientes.email%type;
    v_cidade clientes.cidade%type;
    v_uf     clientes.uf%type;
    v_ativo  clientes.ativo%type;
    v_data   clientes.data_cadastro%type;
    v_qtd    number := 0;
    v_ids    varchar2(200);
  begin
    prc_buscar_clientes(p_nome, p_cidade, p_uf, v_cur);
    loop
      fetch v_cur into v_id, v_nome, v_email, v_cidade, v_uf, v_ativo, v_data;
      exit when v_cur%notfound;
      v_qtd := v_qtd + 1;
      if v_qtd <= 10 then
        v_ids := v_ids || v_id || ' ';
      end if;
    end loop;
    close v_cur;

    dbms_output.put_line(rpad(p_titulo, 44) || '-> ' || v_qtd || ' linha(s)' ||
                         case when v_qtd between 1 and 10
                              then ' | ids: ' || trim(v_ids) end);
  exception
    when others then
      dbms_output.put_line(rpad(p_titulo, 44) || '-> erro ' || sqlerrm);
  end listar;
begin
  listar('1. nome contem "rod"',             p_nome   => 'rod');
  listar('2. cidade contem "blumen"',        p_cidade => 'blumen');
  listar('3. UF = PR',                       p_uf     => 'PR');
  listar('4. nome "r" + cidade "indaial" + SC',
         p_nome => 'r', p_cidade => 'indaial', p_uf => 'SC');
  listar('5. sem nenhum filtro');
  listar('6. nome = "%" (curinga escapado)', p_nome   => '%');
  listar('7. UF em minuscula ("pr")',        p_uf     => 'pr');
  listar('8. UF invalida ("S")',             p_uf     => 'S');
end;
/

begin
  execute immediate 'drop table categorias cascade constraints purge';
exception
  when others then
    if sqlcode != -942 then raise; end if; 
end;
/

create table categorias (
  id               number generated always as identity primary key,
  nome             varchar2(100) not null,
  categoria_pai_id number,
  constraint fk_categorias_pai
    foreign key (categoria_pai_id) references categorias (id),
  constraint ck_categorias_pai_diferente
    check (categoria_pai_id is null or categoria_pai_id <> id)
);

create index ix_categorias_pai on categorias (categoria_pai_id);

declare
  v_eletro  number;
  v_cel     number;
  v_comp    number;
  v_perif   number;
  v_casa    number;
  v_eletrod number;
  v_tmp     number;      

  procedure nova (p_nome in varchar2, p_pai in number, p_id out number) is
  begin
    insert into categorias (nome, categoria_pai_id)
    values (p_nome, p_pai)
    returning id into p_id;
  end nova;
begin
  nova('Eletronicos',            null,      v_eletro);   
  nova('Celulares',              v_eletro,  v_cel);      
  nova('Smartphones',            v_cel,     v_tmp);      
  nova('Acessorios de Celular',  v_cel,     v_tmp);      
  nova('Computadores',           v_eletro,  v_comp);    
  nova('Notebooks',              v_comp,    v_tmp);  
  nova('Perifericos',            v_comp,    v_perif);    
  nova('Teclados',               v_perif,   v_tmp);     
  nova('Mouses',                 v_perif,   v_tmp);     
  nova('Casa e Cozinha',         null,      v_casa);     
  nova('Eletrodomesticos',       v_casa,    v_eletrod);  
  nova('Geladeiras',             v_eletrod, v_tmp);      
  nova('Fogoes',                 v_eletrod, v_tmp);     
  nova('Utensilios',             v_casa,    v_tmp);  
  nova('Livros',                 null,      v_tmp);     
  commit;
end;
/

select id, nome, categoria_pai_id from categorias order by id;

select lpad(' ', 2 * (level - 1)) || nome as arvore,
       level                              as nivel,
       id,
       categoria_pai_id
  from categorias
 start with categoria_pai_id is null
 connect by prior id = categoria_pai_id
 order siblings by nome;

select id,
       nome,
       substr(sys_connect_by_path(nome, ' > '), 4) as caminho
  from categorias
 where connect_by_isleaf = 1
 start with categoria_pai_id is null
 connect by prior id = categoria_pai_id
 order siblings by nome;

select lpad(' ', 2 * (level - 1)) || nome as subarvore, level as nivel
  from categorias
 start with nome = 'Computadores'
 connect by prior id = categoria_pai_id
 order siblings by nome;

select level as distancia, nome
  from categorias
 start with nome = 'Teclados'
 connect by prior categoria_pai_id = id
 order by level desc;

select raiz,
       count(*) - 1         as descendentes 
  from (select connect_by_root nome as raiz    
  from categorias
 start with categoria_pai_id is null
 connect by prior id = categoria_pai_id)
 group by raiz
 order by raiz;

select level as nivel, count(*) as qtd
  from categorias
 start with categoria_pai_id is null
 connect by prior id = categoria_pai_id
 group by level
 order by level;

update categorias
   set categoria_pai_id = (select id from categorias where nome = 'teclados')
 where nome = 'eletronicos';

select nome
  from categorias
 start with nome = 'eletronicos'
 connect by prior id = categoria_pai_id;

select lpad(' ', 2 * (level - 1)) || nome as arvore,
       connect_by_iscycle                 as fecha_ciclo
  from categorias
 start with nome = 'eletronicos'
 connect by nocycle prior id = categoria_pai_id
 order siblings by nome;

rollback;   
/

grant create job to estudo;

select grantee, privilege
from dba_sys_privs
where grantee = 'ESTUDO'
and privilege = 'create job';

create table log_rotina (
  id number generated always as identity primary key,
  data_hora timestamp default systimestamp not null,
  usuario varchar2(128),
  descricao varchar2(200) not null
);
/

create or replace procedure prc_rotina_log
is
begin
  insert into log_rotina (usuario, descricao)
  values (sys_context('userenv', 'session_user'), 'rotina executada');
  commit;
end prc_rotina_log;
/

select status from user_objects where object_name = 'prc_rotina_log';
select line, position, text from user_errors where name = 'prc_rotina_log';

begin
  dbms_scheduler.drop_job(job_name => 'job_rotina_log', force => true);
exception
  when others then
    if sqlcode != -27475 then raise; end if;
end;
/

begin
  dbms_scheduler.create_job(
    job_name        => 'job_rotina_log',
    job_type        => 'stored_procedure',
    job_action      => 'prc_rotina_log',
    start_date      => systimestamp,
    repeat_interval => 'freq=minutely; interval=5',
    enabled         => true,
    auto_drop       => false,
    comments        => 'estudo: grava rotina executada a cada 5 minutos');
end;
/

select job_name, enabled, state, repeat_interval,
       last_start_date, next_run_date, run_count, failure_count
  from user_scheduler_jobs
 where job_name = 'job_rotina_log';

select id, to_char(data_hora, 'DD/MM/RRRR HH24:MI:SS') as data_hora,
       usuario, descricao
  from log_rotina
 order by id;
 
select to_char(log_date, 'DD/MM/RRRR HH24:MI:SS') as quando,
       status, error#, additional_info
  from user_scheduler_job_run_details
 where job_name = 'job_rotina_log'
 order by log_date desc;
 
begin
  dbms_scheduler.run_job(job_name => 'JOB_ROTINA_LOG', use_current_session => true);
end;
/

begin
  dbms_scheduler.drop_job(job_name => 'JOB_ROTINA_LOG', force => true);
end;
/

select count(*) as jobs_restantes
  from user_scheduler_jobs
 where job_name = 'JOB_ROTINA_LOG';

select count(*) as total_registros, max(data_hora) as ultimo
  from log_rotina;
/

SELECT object_name, object_type FROM user_objects WHERE status = 'INVALID'; 
 
SELECT DISTINCT name, type FROM user_source WHERE UPPER(text) LIKE '%PEDIDOS%'; 
 
SELECT c.table_name, c.constraint_name 
FROM user_constraints c 
JOIN user_constraints r ON r.constraint_name = c.r_constraint_name 
WHERE c.constraint_type = 'R' AND r.table_name = 'CLIENTES';   

create user relatorios identified by "senha_aqui";
grant create session to relatorios;

create user app_vendas identified by "senha_aqui";
grant create session to app_vendas;

GRANT SELECT ON pedidos TO relatorios; 
 
GRANT EXECUTE ON pkg_vendas TO app_vendas; 
 
REVOKE SELECT ON pedidos FROM relatorios;

SELECT * FROM clientes AS OF TIMESTAMP (SYSTIMESTAMP - INTERVAL '15' MINUTE); 
 
FLASHBACK TABLE clientes TO BEFORE DROP; 
/

select t.table_name,
       count(c.column_name) as qtd_colunas
  from user_tables t
  join user_tab_columns c on c.table_name = t.table_name
 where t.dropped = 'NO'
 group by t.table_name
 order by t.table_name;
 
select object_name, object_type, status, last_ddl_time
  from user_objects
 where object_name = 'PKG_VENDAS'
 order by object_type;

select name, type
  from user_dependencies
 where referenced_name = 'PEDIDOS'
   and referenced_type = 'TABLE'
 order by name, type;

alter table pedidos modify (status varchar2(30));

select object_name, object_type, status
  from user_objects
 where object_name = 'PKG_VENDAS'
 order by object_type;

select object_name, object_type, status
  from user_objects
 where status = 'INVALID'
 order by object_type, object_name;

alter package pkg_vendas compile body;

select object_name, object_type, status, last_ddl_time
  from user_objects
 where object_name = 'PKG_VENDAS'
 order by object_type;

select line, position, text
  from user_errors
 where name = 'PKG_VENDAS'
 order by type, sequence;

select pkg_vendas.fnc_total_pedido(2) as total_pedido_2 from dual;

alter table pedidos modify (status varchar2(20));
alter package pkg_vendas compile body;

select object_type, status
  from user_objects
 where object_name = 'PKG_VENDAS'
 order by object_type;

alter table pedidos rename column status to situacao;

select object_type, status
  from user_objects
 where object_name = 'PKG_VENDAS'
 order by object_type;

alter package pkg_vendas compile body;

select line, position, text
  from user_errors
 where name = 'PKG_VENDAS' and type = 'PACKAGE BODY'
 order by sequence;

alter package pkg_vendas compile body;

select object_type, status
  from user_objects
 where object_name = 'PKG_VENDAS'
 order by object_type;
/

select distinct name, type
  from user_source
 where upper(text) like '%PRODUTOS%'
 order by name, type;
 
select name, type, line, trim(text) as trecho
  from user_source
 where regexp_like(text, '(^|[^A-Za-z0-9_$#])produtos([^A-Za-z0-9_$#]|$)', 'i')
 order by name, type, line;

select name, type
  from user_dependencies
 where referenced_name = 'PRODUTOS'
   and referenced_type = 'TABLE'
 order by name, type;
/

grant create session to relatorios;

grant select on estudo.vw_vendas_cliente to relatorios;

SELECT *
FROM estudo.vw_vendas_cliente;

SELECT *
FROM estudo.clientes;

SELECT *
FROM estudo.pedidos;

SELECT *
FROM estudo.itens_pedido;

SELECT *
FROM dba_tab_privs
WHERE grantee = 'RELATORIOS';

SELECT *
FROM dba_sys_privs
WHERE grantee = 'RELATORIOS';
/

CREATE GLOBAL TEMPORARY TABLE horario_backup (
    horario TIMESTAMP
) ON COMMIT PRESERVE ROWS;

SELECT *
FROM clientes
WHERE cidade = 'Blumenau'
AND NOT EXISTS (
    SELECT 1
    FROM pedidos p
    WHERE p.cliente_id = clientes.id
);

INSERT INTO horario_backup
VALUES (SYSTIMESTAMP);

DELETE FROM clientes c
WHERE c.cidade = 'Blumenau'
AND NOT EXISTS (
    SELECT 1
    FROM pedidos p
    WHERE p.cliente_id = c.id
);

COMMIT;

SELECT *
FROM clientes
WHERE cidade = 'Blumenau';

DECLARE
    v_horario TIMESTAMP;
BEGIN

    SELECT horario
    INTO v_horario
    FROM horario_backup;

    EXECUTE IMMEDIATE '
        INSERT INTO clientes (
            nome,
            email,
            cidade,
            uf,
            data_nascimento,
            ativo,
            data_cadastro
        )
        SELECT
            nome,
            email,
            cidade,
            uf,
            data_nascimento,
            ativo,
            data_cadastro
        FROM clientes AS OF TIMESTAMP :1
        WHERE cidade = ''Blumenau''
    ' USING v_horario;

    COMMIT;
END;
/

SELECT *
FROM clientes
WHERE cidade = 'Blumenau';

DELETE FROM horario_backup;

COMMIT;
/

CREATE TABLE teste_flashback (
    id NUMBER PRIMARY KEY,
    nome VARCHAR2(100),
    valor NUMBER(10,2)
);

INSERT INTO teste_flashback VALUES (1, 'Produto A', 100);
INSERT INTO teste_flashback VALUES (2, 'Produto B', 200);
INSERT INTO teste_flashback VALUES (3, 'Produto C', 300);

COMMIT;

SELECT *
FROM teste_flashback;

DROP TABLE teste_flashback;

SELECT
    object_name,
    original_name,
    type,
    droptime
FROM user_recyclebin;

FLASHBACK TABLE teste_flashback TO BEFORE DROP;

SELECT *
FROM teste_flashback;
*/












