


SET search_path = ecommerce;


INSERT INTO person(full_name, email, phone) VALUES
('Ana Silva', 'ana@example.com', '1199999-0001'),
('Empresa ABC', 'contato@abc.com.br', '1133333-0001'),
('Carlos Pereira', 'carlos@example.com', '1198888-0002'),
('Fornecedor X', 'vendas@fornecedorx.com', '1144444-0003'),
('Vendedor Joao', 'joao.vendas@example.com', '1197777-0004'),
('Fornecedor & Vendedor', 'fv@example.com', '1196666-0005');


INSERT INTO client(person_id, type, cpf, cnpj) VALUES
(1, 'PF', '111.111.111-11', NULL),
(3, 'PF', '222.222.222-22', NULL),
(2, 'PJ', NULL, '12.345.678/0001-99');


