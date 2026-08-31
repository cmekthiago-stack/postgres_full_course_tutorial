-- returning usually returns back the rows immediately after  the insert, update, delete

--INSERT INTO products (name, category, price, stock, sku, description) 
 --VALUES ('camon', 'electronic', 234.12, 34, 'sku-111', 'an electronic gadget' )
--RETURNING id, name, category, price, stock, created_at;

--UPDATE products  
--SET stock = stock + 16  
--WHERE sku = 'sku-111'
--RETURNING id, name, stock;

DELETE FROM products
WHERE sku = 'sku-111'
RETURNING id, name, stock;

SELECT name, sku
FROM products
WHERE sku = 'sku-111';