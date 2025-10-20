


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


