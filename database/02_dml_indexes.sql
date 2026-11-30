-- ==========================================
-- 02_DML_INDEXES.SQL - DADOS DE TESTE E INDICES
-- ==========================================

-- 5 Clientes
INSERT INTO clientes (nome, email, cidade) VALUES
    ('Ana Clara', 'ana.clara@exemplo.com', 'Sao Luis'),
    ('Bruno Costa', 'bruno.costa@exemplo.com', 'Imperatriz'),
    ('Carla Mendes', 'carla.mendes@exemplo.com', 'Sao Luis'),
    ('Diego Silva', 'diego.silva@exemplo.com', 'Caxias'),
    ('Elena Rocha', 'elena.rocha@exemplo.com', 'Timon');

-- 5 Produtos
INSERT INTO produtos (nome, preco, estoque) VALUES
    ('Mouse Sem Fio', 85.00, 30),
    ('Teclado Mecanico', 240.00, 15),
    ('Headset Gamer', 190.00, 20),
    ('Webcam Full HD', 160.00, 12),
    ('Suporte Notebook', 75.00, 40);

-- 5 Pedidos
INSERT INTO pedidos (cliente_id, data_pedido, status) VALUES
    (1, '2026-11-10 10:00:00', 'PAGO'),
    (2, '2026-11-12 14:30:00', 'PENDENTE'),
    (3, '2026-11-15 09:15:00', 'PAGO'),
    (4, '2026-11-18 16:45:00', 'CANCELADO'),
    (5, '2026-11-20 11:20:00', 'PAGO');

-- 5 Itens de pedido
INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, preco_unitario) VALUES
    (1, 1, 2, 85.00),
    (2, 2, 1, 240.00),
    (3, 3, 1, 190.00),
    (4, 4, 1, 160.00),
    (5, 5, 2, 75.00);

-- ==========================================
-- INDICES PARA OTIMIZACAO
-- ==========================================

-- 1) Indice simples: busca por e-mail do cliente
CREATE INDEX idx_clientes_email ON clientes (email);

-- 2) Indice composto: consultas por data_pedido e status
CREATE INDEX idx_pedidos_data_status ON pedidos (data_pedido, status);

-- Analise de plano de execucao:
EXPLAIN SELECT * FROM pedidos WHERE data_pedido >= '2026-11-01' AND status = 'PAGO';
