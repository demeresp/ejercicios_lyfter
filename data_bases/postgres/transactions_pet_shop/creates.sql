SET search_path TO transactions_pet_shops;

-- Creacion de Cliente
INSERT INTO customers (customer_id, name) 
VALUES ('C001', 'Juan Pérez');

-- Creacion de producto en el inventario
INSERT INTO inventory (product_id, product_name, quantity) 
VALUES ('P001', 'Laptop Gamer', 1);