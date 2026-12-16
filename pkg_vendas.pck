create or replace package pkg_vendas as

       c_status_aberto constant    varchar2(20) := 'aberto';
       c_status_cancelado constant varchar2(20) := 'cancelado';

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
       
      procedure prc_pedidos_cliente (
        p_cliente_id in number,
        p_pedidos    out sys_refcursor
    );
end pkg_vendas;
/
create or replace package body pkg_vendas as

       function fnc_travar_pedido (p_pedido_id in number)
         return pedidos.status%type
       is
         v_status pedidos.status%type;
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
        p_produto_id in number,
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
        where pedido_id = p_pedido_id;

        return v_total;
      end fnc_total_pedido;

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
        if p_quantidade is null or p_quantidade  <= 0 then
          raise_application_error(-20003, 'Quantidade deve ser maior que 0');
        end if;

        v_status := fnc_travar_pedido(p_pedido_id);

        begin
          select preco, nvl(estoque, 0)
          into v_preco, v_estoque
          from produtos
          where id = p_produto_id
            for update;
        exception
          when no_data_found then
            raise_application_error(-20001,
               'produto ' || p_produto_id || ' nao existe');
       end;

       if v_preco is null then
         raise_application_error(-20004,
         'Produto ' || p_produto_id || 'esta sem preco');
       end if;

       if v_estoque < p_quantidade then
         raise_application_error(-20002,
         'Estoque insuficiente: disponivel ' || v_estoque ||
         ', solicitado ' || p_quantidade);
       end if;

       insert into itens_pedido (pedido_id, produto_id, quantidade, preco_unitario)
       values(p_pedido_id, p_produto_id, p_quantidade, v_preco);

       prc_movimentar_estoque(p_produto_id, -p_quantidade);
     end prc_adicionar_item;

     procedure prc_cancelar_pedido (p_pedido_id in number)
       is
               v_status pedidos.status%type;
       begin
         v_status := fnc_travar_pedido(p_pedido_id);

         if v_status = c_status_cancelado then
           raise_application_error(-20010,
           'Pedido ' || p_pedido_id || ' ja cancelado');
         end if;

         for r_item in (select produto_id, quantidade
                        from itens_pedido
                        where pedido_id = p_pedido_id)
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
      
      procedure prc_pedidos_cliente (
        p_cliente_id in  number,
        p_pedidos    out sys_refcursor
    )
    is
    begin
        open p_pedidos for
            select p.id,
                   p.data_pedido,
                   p.status,
                   count(i.id) as qtd_itens,
                   nvl(sum(i.quantidade * i.preco_unitario), 0) as total
              from pedidos p
              left join itens_pedido i on i.pedido_id = p.id
             where p.cliente_id = p_cliente_id
             group by p.id, p.data_pedido, p.status
             order by p.data_pedido desc, p.id desc;
    end prc_pedidos_cliente;

end pkg_vendas;
/
