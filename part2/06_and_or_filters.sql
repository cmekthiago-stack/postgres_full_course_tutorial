--AND-> every condition must be true
--OR-> at least one condition must be true
--NOT-> negates a condition

--SELECT name, category, price
--FROM products
--WHERE category = 'electronics' AND price > 3000;

--SELECT name, category, price
--FROM products
--WHERE category = 'electronics' OR category = 'furniture';



--SELECT name, category, price
--FROM products
--WHERE NOT category = 'electronics';

--SELECT name, category, price, stock
--FROM products
--WHERE (category = 'electronics' OR category = 'furniture')
   --AND stock >= 20;


SELECT name, price, stock, is_active
FROM products
WHERE is_active = TRUE   
   AND (price > 3000 OR stock >= 20);