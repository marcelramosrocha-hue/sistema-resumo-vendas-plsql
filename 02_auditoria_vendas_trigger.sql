-- ====================================================================
-- PROJETO: SISTEMA DE AUDITORIA AUTOMÁTICA COM GATILHOS (TRIGGERS)
-- OBJETIVO: Rastrear alterações de valores na tabela de vendas
-- ====================================================================

-- 1. Criação da tabela de LOG para armazenar o histórico
CREATE TABLE log_vendas (
    id_log          NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_venda        NUMBER,
    valor_antigo    NUMBER(10,2),
    valor_novo      NUMBER(10,2),
    usuario_alterou VARCHAR2(100),
    data_alteracao  DATE
);

-- 2. Criação do Gatilho (Trigger) de Auditoria
CREATE OR REPLACE TRIGGER trg_audita_vendas
AFTER UPDATE ON vendas
FOR EACH ROW
BEGIN
    INSERT INTO log_vendas (
        id_venda, 
        valor_antigo, 
        valor_novo, 
        usuario_alterou, 
        data_alteracao
    ) VALUES (
        :OLD.id_venda,       -- Captura o ID da venda antes da alteração
        :OLD.valor_venda,    -- Captura o valor antigo (:OLD)
        :NEW.valor_venda,    -- Captura o valor novo inserido (:NEW)
        USER,                -- Identifica o usuário do banco que realizou a ação
        SYSDATE              -- Registra o momento exato do carimbo de data/hora
    );
END;
/