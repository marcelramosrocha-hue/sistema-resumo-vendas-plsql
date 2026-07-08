CREATE TABLE vendedores (
    id_vendedor NUMBER PRIMARY KEY,
    nome_vendedor VARCHAR2(100) NOT NULL
);

CREATE TABLE vendas (
    id_venda NUMBER PRIMARY KEY,
    id_vendedor NUMBER NOT NULL,
    valor_venda NUMBER(10,2) NOT NULL,
    CONSTRAINT fk_vendedor FOREIGN KEY (id_vendedor) REFERENCES vendedores(id_vendedor)
);