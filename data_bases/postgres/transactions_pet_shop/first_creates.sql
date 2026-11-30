-- Borramos tablas si existen para empezar desde cero
DROP TABLE IF EXISTS shipping;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS customers;

SET search_path TO transactions_pet_shops;

-- 1. Tabla de Clientes
CREATE TABLE customers (
  customer_id VARCHAR(50) PRIMARY KEY, 
  name VARCHAR(100), 
  last_purchase DATE
);

-- 2. Tabla de Inventario
CREATE TABLE inventory (
  product_id VARCHAR(50) PRIMARY KEY, 
  product_name VARCHAR(100), 
  quantity INTEGER CHECK (quantity >= 0)
);

-- 3. Tabla de Órdenes
CREATE TABLE orders (
  order_id VARCHAR(50) PRIMARY KEY, 
  customer_id VARCHAR(50) REFERENCES customers(customer_id), 
  total DECIMAL(10, 2), 
  status VARCHAR(20), 
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 4. Tabla de Envíos
CREATE TABLE shipping (
  shipping_id SERIAL PRIMARY KEY, 
  order_id VARCHAR(50) REFERENCES orders(order_id), 
  address VARCHAR(255), 
  status VARCHAR(20)
);