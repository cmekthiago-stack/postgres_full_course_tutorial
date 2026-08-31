

INSERT INTO products (name, category, price, stock, sku, description )
 VALUES
  ('Product 1', 'Category 1', 10.99, 100, 'SKU-001', 'This is product 1'),
  ('Product 2', 'Category 1', 15.49, 100, 'SKU-002', 'This is product 2'),
  ('Product 3', 'Category 1', 12.00, 100, 'SKU-003', 'This is product 3'),
  ('Product 4', 'Category 1', 56.46, 100, 'SKU-004', 'This is product 4');

SELECT name, category, price, stock, sku
FROM products
WHERE sku IN ('SKU-001', 'SKU-002', 'SKU-003', 'SKU-004', 'SKU-005', 'SKU-006', 'SKU-007', 'SKU-008');