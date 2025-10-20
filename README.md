
# E-commerce Projeto de Modelo Lógico

Projeto: Modelagem lógica de banco de dados para cenário de e-commerce (PostgreSQL)

## Conteúdo
Este repositório contém:
- `schema.sql` — script de criação do esquema (schema) no PostgreSQL (schema `ecommerce`).
- `seed.sql` — script com dados de exemplo para popular o banco e permitir testes.
- `queries.sql` — consultas complexas que demonstram SELECT, WHERE, derived attributes, ORDER BY, HAVING e JOINs.
- Este `README.md`.

## Restrições e regras modeladas
- Clientes podem ser Pessoa Física (PF) ou Pessoa Jurídica (PJ) — exatamente um dos dois (constraint xor via CHECK).
- Um cliente pode possuir múltiplas formas de pagamento.
- Entregas (shipments) possuem `delivery_status` e `tracking_code`.
- Relação muitos-para-muitos entre produtos e fornecedores.
- Vendedores (vendors) e fornecedores (suppliers) podem apontar para a mesma pessoa (person), permitindo que um vendedor também seja fornecedor.

## Como usar
1. No PostgreSQL (>=13), crie um banco e rode:
   psql -U seu_usuario -d seu_banco -f schema.sql
   psql -U seu_usuario -d seu_banco -f seed.sql

2. Execute `queries.sql` para testar as consultas:
   psql -U seu_usuario -d seu_banco -f queries.sql


