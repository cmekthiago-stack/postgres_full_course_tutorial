

DROP TABLE IF EXISTS basics.sales;

CREATE TABLE basics.sales (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  price NUMERIC(10, 2) NOT NULL
);
INSERT INTO basics.sales (title, price) VALUES
 ('Apple iPhone 13', 999.99),
 ('Samsung Galaxy S22', 899.99),
 ('Google Pixel 6', 799.99);

SELECT * FROM basics.sales;