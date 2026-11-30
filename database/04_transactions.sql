-- ==========================================
-- 04_TRANSACTIONS.SQL - COMMIT E ROLLBACK
-- ==========================================

-- 1) Transacao valida: baixa estoque de 1 unidade do produto 1 e confirma pedido 2
BEGIN;

UPDATE produtos
SET estoque = estoque - 1
WHERE produto_id = 1 AND estoque >= 1;

UPDATE pedidos
SET status = 'PAGO'
WHERE pedido_id = 2;

COMMIT;

SELECT produto_id, estoque FROM produtos WHERE produto_id = 1;
SELECT pedido_id, status FROM pedidos WHERE pedido_id = 2;

-- 2) Teste de falha / ROLLBACK:
-- Tenta subtrair uma quantidade maior que o estoque disponivel (ex: -50) e desfaz tudo
BEGIN;

UPDATE produtos
SET estoque = estoque - 50
WHERE produto_id = 4;

-- Simula falha de validacao (estoque ficaria negativo): aborta com ROLLBACK
ROLLBACK;

-- Confere que o estoque do produto 4 voltou ao original (12)
SELECT produto_id, nome, estoque FROM produtos WHERE produto_id = 4;
