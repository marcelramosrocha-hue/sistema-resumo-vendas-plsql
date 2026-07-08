CREATE OR REPLACE PROCEDURE prc_busca_vendedor_marcel (
    p_id_vendedor IN NUMBER
) AS
    v_nome          vendedores.nome_vendedor%TYPE;
    v_total_vendas  NUMBER(10,2);
BEGIN
    SELECT ven.nome_vendedor, SUM(vda.valor_venda)
      INTO v_nome, v_total_vendas
      FROM vendedores ven         
     INNER JOIN vendas vda ON ven.id_vendedor = vda.id_vendedor
     WHERE ven.id_vendedor = p_id_vendedor
     GROUP BY ven.nome_vendedor;

    DBMS_OUTPUT.PUT_LINE('Vendedor: ' || v_nome || ' | Total: R$ ' || v_total_vendas);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('⚠️ Código ' || p_id_vendedor || ' não encontrado ou sem vendas.');
END;
/