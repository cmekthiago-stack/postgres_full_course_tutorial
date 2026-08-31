

SELECT name, price, stock, sku
FROM products
WHERE sku = 'SKU-234';

UPDATE products
SET price = 6000.99,
    stock = 12
WHERE sku = 'SKU-234';

SELECT name, price, stock, sku
FROM products
WHERE sku = 'SKU-234';