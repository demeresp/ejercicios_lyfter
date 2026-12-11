SET search_path TO transactions_buys_exe1;

CREATE TABLE IF NOT EXISTS products (
	product_id INTEGER PRIMARY KEY,
	name VARCHAR(100),
	price DECIMAL(10, 2),
	amount_in_stock INTEGER DEFAULT NULL
);

CREATE TABLE IF NOT EXISTS users (
	user_id INTEGER PRIMARY KEY,
	name VARCHAR (100),
	user_email VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS bills (
	bill_id INTEGER PRIMARY KEY,
	purchease_date DATE NOT NULL,
	status VARCHAR(20) DEFAULT 'Completed',
	total_amount DECIMAL(100, 1) NOT NULL,
	user_id INTEGER NOT NULL REFERENCES users(user_id)
);

CREATE TABLE IF NOT EXISTS bill_items (
    bill_item_id SERIAL PRIMARY KEY,
    bill_id INTEGER REFERENCES bills(bill_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0)
);

--ALTER TABLE bills DROP COLUMN user_name;

--ALTER TABLE bills 
--ADD COLUMN user_id INTEGER NOT NULL REFERENCES users(user_id);

--ALTER TABLE bills
--ALTER COLUMN bill_id ADD GENERATED ALWAYS AS IDENTITY;

--ALTER TABLE bills DROP COLUMN IF EXISTS user_name;

--ALTER TABLE bills ADD COLUMN IF NOT EXISTS user_id INTEGER REFERENCES users(user_id);

--ALTER TABLE bills ADD COLUMN IF NOT EXISTS status VARCHAR(20) DEFAULT 'Completed';

ALTER TABLE bill_items
ADD COLUMN delivered BOOLEAN DEFAULT FALSE;