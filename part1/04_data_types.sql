DROP TABLE IF EXISTS basics.products_basic;

CREATE TABLE basics.products_basic (

  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  stock INTEGER DEFAULT 0,
  total_views BIGINT DEFAULT 0,
  price NUMERIC(10, 2),
  is_acive BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);
INSERT INTO basics.products_basic (name, description, stock, total_views, price, is_acive)
VALUES
  ('Product 1', 'Ofice desk', 10, 100, 9.99, TRUE),
  ('Product 2', 'desktop', 20, 200, 19.99, FALSE);

SELECT * FROM basics.products_basic;

SELECT id, name, price, is_acive 
FROM basics.products_basic
WHERE is_acive;
