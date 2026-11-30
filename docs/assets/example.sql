-- Выполнять в новой учебной базе PostgreSQL.
BEGIN;
CREATE TABLE products (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE order_items (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(id),
    quantity INTEGER NOT NULL CHECK (quantity > 0)
);
INSERT INTO products (name, price) VALUES ('Клавиатура', 2500), ('Мышь', 1200);
INSERT INTO order_items (product_id, quantity) VALUES (1, 2), (2, 1);
COMMIT;
SELECT p.name, o.quantity FROM products p JOIN order_items o ON o.product_id = p.id;
