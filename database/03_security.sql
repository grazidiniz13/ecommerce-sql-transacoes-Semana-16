-- ==========================================
-- 03_SECURITY.SQL - USUARIOS E PERMISSOES
-- ==========================================

-- Usuario Admin (leitura, escrita e exclusao)
CREATE USER loja_admin WITH PASSWORD 'SenhaAdminLoja#2026';
GRANT CONNECT ON DATABASE postgres TO loja_admin;
GRANT USAGE ON SCHEMA public TO loja_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO loja_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO loja_admin;

-- Usuario Analista (somente leitura - SELECT)
CREATE USER loja_analista WITH PASSWORD 'SenhaAnalistaLoja#2026';
GRANT CONNECT ON DATABASE postgres TO loja_analista;
GRANT USAGE ON SCHEMA public TO loja_analista;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO loja_analista;

-- ==========================================
-- TESTE DE PERMISSAO NEGADA (ANALISTA TENTANDO DELETE)
-- Se executado logado como loja_analista, retorna erro:
-- ERROR: permission denied for table pedidos
-- ==========================================
-- SET ROLE loja_analista;
-- DELETE FROM pedidos WHERE pedido_id = 4;
-- RESET ROLE;
