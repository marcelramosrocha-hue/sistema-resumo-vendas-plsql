CREATE OR REPLACE PROCEDURE prc_resumo_vendas_marcel AS
    CURSOR c_resumo_vendas IS
        SELECT ven.nome_vendedor, SUM(vda.valor_venda) AS total_vendido
          FROM vendedores ven
          JOIN vendas vda ON ven.id_vendedor = vda.id_vendedor
         GROUP BY ven.nome_vendedor;
          
    v_nome          vendedores.nome_vendedor%TYPE;
    v_total_vendas  NUMBER(10,2);
BEGIN
    OPEN c_resumo_vendas;
    LOOP
        FETCH c_resumo_vendas INTO v_nome, v_total_vendas;
        EXIT WHEN c_resumo_vendas%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('Vendedor: ' || v_nome || ' - Total: R$ ' || v_total_vendas);
    END LOOP;
    CLOSE c_resumo_vendas;
END;
/