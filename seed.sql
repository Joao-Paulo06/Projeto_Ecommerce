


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


INSERT INTO address(client_id, street, city, state, zip_code, is_billing, is_shipping) VALUES
(1,'Rua A, 100','Sao Paulo','SP','01000-000', TRUE, TRUE),
(2,'Av B, 200','Rio de Janeiro','RJ','20000-000', TRUE, TRUE),
(3,'Alameda C, 300','Belo Horizonte','MG','30000-000', TRUE, TRUE);


INSERT INTO payment_method(client_id, type, provider, details) VALUES
(1, 'credit_card', 'Visa', '{"last4":"4242", "brand":"Visa"}'),
(1, 'pix', 'bank', '{"key":"ana@pix"}'),
(3, 'boleto', 'bank','{}'),
(2, 'bank_transfer', 'BankCorp', '{}');


INSERT INTO supplier(person_id, company_name, contact_info) VALUES
(4, 'Fornecedor X Ltda', 'vendas@fornecedorx.com'),
(6, 'Fornecedor & Vendedor Ltda', 'fv@example.com');


INSERT INTO vendor(person_id, seller_code, active) VALUES
(5, 'SELLER001', TRUE),
(6, 'SELLER002', TRUE);


INSERT INTO product(sku, name, description, price) VALUES
('SKU-100','Camiseta Azul','Camiseta 100% algodao', 49.90),
('SKU-101','Calca Jeans','Calca com modelagem reta', 199.90),
('SKU-102','Tenis Esportivo','Tenis para corrida', 349.90),
('SKU-103','Meia Esportiva','Kit 3 pares', 29.90),
('SKU-104','Boné','Boné com logo', 59.90);


INSERT INTO product_supplier(product_id, supplier_id, supplier_sku, cost) VALUES
(1,1,'FX-100', 20.00),
(2,1,'FX-101', 80.00),
(3,2,'FV-102', 180.00),
(4,2,'FV-103', 8.00),
(5,1,'FX-104', 25.00);


INSERT INTO inventory(product_id, quantity) VALUES
(1, 100),
(2, 50),
(3, 30),
(4, 200),
(5, 80);


INSERT INTO "order"(client_id, seller_id, order_date, status) VALUES
(1, 5, now() - interval '10 days', 'delivered'),
(1, 6, now() - interval '2 days', 'shipped'),
(3, 5, now() - interval '1 days', 'created'),
(2, 5, now() - interval '5 days', 'delivered');

INSERT INTO order_item(order_id, product_id, unit_price, quantity) VALUES
(1, 1, 49.90, 2),
(1, 4, 29.90, 3),
(2, 3, 349.90, 1),
(2, 5, 59.90, 1),
(3, 2, 199.90, 1),
(4, 1, 49.90, 1),
(4, 3, 349.90, 2);


INSERT INTO shipment(order_id, shipped_date, delivery_status, tracking_code, carrier) VALUES
(1, now() - interval '9 days', 'delivered', 'TRK12345', 'Correios'),
(2, now() - interval '1 days', 'in_transit', 'TRK67890', 'LogExpress'),
(4, now() - interval '4 days', 'delivered', 'TRK54321', 'Correios');


INSERT INTO payment(order_id, payment_method_id, amount, paid_at, status) VALUES
(1, 1, 49.90*2 + 29.90*3, now() - interval '9 days', 'completed'),
(2, 2, 349.90 + 59.90, now() - interval '1 days', 'completed'),
(4, 4, 49.90 + 349.90*2, now() - interval '4 days', 'completed');
