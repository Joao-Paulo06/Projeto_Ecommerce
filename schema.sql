


CREATE SCHEMA IF NOT EXISTS ecommerce;
SET search_path = ecommerce;


CREATE TABLE person (
    person_id SERIAL PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    email VARCHAR(200),
    phone VARCHAR(30)
);


CREATE TABLE client (
    client_id SERIAL PRIMARY KEY,
    person_id INT REFERENCES person(person_id),
    type CHAR(2) NOT NULL CHECK (type IN ('PF','PJ')),
    cpf VARCHAR(14),
    cnpj VARCHAR(18),
    created_at TIMESTAMP DEFAULT now(),
    CONSTRAINT cpf_cnpj_xor CHECK ( (cpf IS NULL) <> (cnpj IS NULL) )
);


CREATE TABLE address (
    address_id SERIAL PRIMARY KEY,
    client_id INT REFERENCES client(client_id),
    street VARCHAR(200) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100),
    zip_code VARCHAR(20),
    is_billing BOOLEAN DEFAULT FALSE,
    is_shipping BOOLEAN DEFAULT FALSE
);


CREATE TABLE payment_method (
    payment_method_id SERIAL PRIMARY KEY,
    client_id INT REFERENCES client(client_id) ON DELETE CASCADE,
    type VARCHAR(50) NOT NULL, 
    provider VARCHAR(100),
    details JSONB, 
    created_at TIMESTAMP DEFAULT now()
);


CREATE TABLE supplier (
    supplier_id SERIAL PRIMARY KEY,
    person_id INT REFERENCES person(person_id),
    company_name VARCHAR(200) NOT NULL,
    contact_info VARCHAR(200)
);


CREATE TABLE vendor (
    vendor_id SERIAL PRIMARY KEY,
    person_id INT REFERENCES person(person_id),
    seller_code VARCHAR(50) UNIQUE,
    active BOOLEAN DEFAULT TRUE
);


CREATE TABLE product (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12,2) NOT NULL CHECK (price >= 0)
);


CREATE TABLE product_supplier (
    product_id INT REFERENCES product(product_id) ON DELETE CASCADE,
    supplier_id INT REFERENCES supplier(supplier_id) ON DELETE CASCADE,
    supplier_sku VARCHAR(100),
    cost NUMERIC(12,2) CHECK (cost >= 0),
    PRIMARY KEY (product_id, supplier_id)
);


CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES product(product_id) UNIQUE,
    quantity INT NOT NULL DEFAULT 0 CHECK (quantity >= 0),
    last_update TIMESTAMP DEFAULT now()
);


CREATE TABLE "order" (
    order_id SERIAL PRIMARY KEY,
    client_id INT REFERENCES client(client_id),
    seller_id INT REFERENCES vendor(vendor_id),
    order_date TIMESTAMP DEFAULT now(),
    status VARCHAR(50) DEFAULT 'created'
);


CREATE TABLE order_item (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES "order"(order_id) ON DELETE CASCADE,
    product_id INT REFERENCES product(product_id),
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    quantity INT NOT NULL CHECK (quantity > 0)
);


CREATE TABLE shipment (
    shipment_id SERIAL PRIMARY KEY,
    order_id INT UNIQUE REFERENCES "order"(order_id) ON DELETE CASCADE,
    shipped_date TIMESTAMP,
    delivery_status VARCHAR(50) NOT NULL DEFAULT 'pending', 
    tracking_code VARCHAR(100),
    carrier VARCHAR(100)
);


CREATE TABLE payment (
    payment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES "order"(order_id) ON DELETE CASCADE,
    payment_method_id INT REFERENCES payment_method(payment_method_id),
    amount NUMERIC(12,2) NOT NULL CHECK (amount >= 0),
    paid_at TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending' 
);


CREATE VIEW vw_order_totals AS
SELECT o.order_id,
       o.client_id,
       o.order_date,
       SUM(oi.unit_price * oi.quantity) AS total_value
FROM "order" o
JOIN order_item oi ON oi.order_id = o.order_id
GROUP BY o.order_id, o.client_id, o.order_date;
