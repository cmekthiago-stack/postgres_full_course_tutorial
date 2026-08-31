

CREATE EXTENSION IF NOT EXISTS pgcrypto;

DROP TABLE IF EXISTS products;

CREATE TABLE products (

  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

  name TEXT NOT NULL,

  category TEXT NOT NULL,

  price NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
 
  stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),

  is_active BOOLEAN NOT NULL DEFAULT TRUE,

  sku TEXT UNIQUE,

  description TEXT,

  created_at TIMESTAMP NOT NULL DEFAULT NOW(),

  updated_at TIMESTAMP NOT NULL DEFAULT NOW()

);

INSERT INTO products (name, category, price, stock, is_active, sku, description) 
 VALUES
  ('Mechanical keyboard', 'electronics', 3499.00, 15, TRUE, 'SKU-123', 'A mechanical keyboard with RGB lighting'),
  ('Cotton hoodie', 'clothing', 6998.00, 30, TRUE, 'SKU-125', 'A soft cotton hoodie with front pocket'),
  ('Laptop', 'electronics', 5999.00, 5, FALSE, 'SKU-234', 'A high-performance laptop with a 15-inch screen'),
  ('Office chair', 'furniture', 6998.00, 30, TRUE, 'SKU-124', 'An ergonomic office chair with lumbar support'),
  ('Wooden desk', 'furniture', 8999.00, 12, TRUE, 'SKU-126', 'A solid wood writing desk with drawers'),
  ('Bookshelf', 'furniture', 4599.00, 20, FALSE, 'SKU-127', 'A 5-tier wooden bookshelf'),
  ('Sofa bed', 'furniture', 12999.00, 8, TRUE, 'SKU-128', NULL),
  ('Coffee table', 'furniture', 3499.00, 25, TRUE, 'SKU-129', 'A modern glass-top coffee table'),
  ('Smartphone', 'electronics', 3999.00, 10, FALSE, 'SKU-345', 'A smartphone with a 6.1-inch screen and 64GB of storage'),
  ('Gaming mouse', 'electronics', 1499.00, 20, TRUE, 'SKU-456', NULL),
  ('Wireless headphones', 'electronics', 2999.00, 10, FALSE, 'SKU-789', 'Wireless headphones with noise cancellation');

SELECT * FROM products;