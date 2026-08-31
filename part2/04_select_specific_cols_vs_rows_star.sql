
--SELECT name
--FROM products;

--AS creates an alias for the output of that column name
-- makes the col name easy to read

SELECT 
   name AS "product_name",
   price AS "price of product",
   stock AS "quantity in stock"  
FROM products;

