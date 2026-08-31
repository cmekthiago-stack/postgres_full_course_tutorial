
--INSERT INTO products (name, category, price, stock, sku, description) 
 --VALUES ('crop-top', 'clothing', 123.51, 20, 'sku-101', 'women soft clothing' );

SELECT name, category, sku
FROM products
WHERE sku = 'sku-101';

DELETE FROM products
WHERE sku = 'sku-101';

SELECT name, category, sku
FROM products
WHERE sku = 'sku-101';