# Projeto de Banco de Dados — Sistema de E-commerce (PostgreSQL)

## Estrutura dos Scripts
- `database/01_ddl.sql`: criação das tabelas (`clientes`, `produtos`, `pedidos`, `itens_pedido`), chaves primárias/estrangeiras e restrições (`NOT NULL`, `UNIQUE`, `CHECK`).
- `database/02_dml_indexes.sql`: inserção de dados de teste (5 registros por tabela principal) e criação de índices simples (`idx_clientes_email`) e composto (`idx_pedidos_data_status`).
- `database/03_security.sql`: criação dos usuários `loja_admin` e `loja_analista` e teste de bloqueio de `DELETE` para o perfil analista.
- `database/04_transactions.sql`: simulação de baixa de estoque com `BEGIN` / `COMMIT` e reversão de falha com `ROLLBACK`.

## Reflexão: Excesso de Índices e Princípio do Menor Privilégio
- **Impacto de criar índices em excesso:** índices deixam consultas de leitura (`SELECT`) mais rápidas, mas ocupam espaço extra em disco e tornam operações de escrita (`INSERT`, `UPDATE` e `DELETE`) mais lentas, já que o banco precisa atualizar os índices toda vez que os dados mudam.
- **Por que o princípio do menor privilégio é fundamental:** conceder apenas as permissões necessárias limita o impacto de erros humanos ou acessos indevidos. Um usuário analista restrito a `SELECT`, por exemplo, não consegue apagar ou alterar registros de clientes, produtos ou pedidos por engano.
