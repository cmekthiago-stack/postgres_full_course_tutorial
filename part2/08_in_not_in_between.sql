
-- IN -> one value must match one item from the list
-- NOT IN -> one value must not match any item from the list
-- BETWEEN -> one value must be between two values/ inside a range

--SELECT name, category, price
--FROM products
--WHERE category IN ('clothing', 'furniture');

--SELECT name, category, price
--FROM products
--WHERE category NOT IN ('clothing', 'furniture');

SELECT name, price
FROM products
WHERE price BETWEEN 3000 AND 5000;

SELECT name, category, price, stock
FROM products
WHERE category NOT IN ('clothing', 'furniture')
  AND price BETWEEN 3000 AND 5000
AND stock > 10;
