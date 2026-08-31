
-- limit -> limit the number of rows returned
-- offset -> skip the number of rows

--SELECT name, price
--FROM products
--ORDER BY name ASC
--LIMIT 5;


SELECT name, price
FROM products
ORDER BY name ASC
LIMIT 5 OFFSET 0;

SELECT name, price
FROM products
ORDER BY name ASC
LIMIT 5 OFFSET 5;

SELECT name, price
FROM products
ORDER BY name ASC
LIMIT 5 OFFSET 10;