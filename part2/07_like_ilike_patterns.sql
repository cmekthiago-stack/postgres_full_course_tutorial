
-- like - case sensitive match
-- ilike - case insensitive match
-- % - any number of characters
-- _ - single character

-- the % after Wireless means anything can come after it

SELECT name, price
FROM products
WHERE name like 'Wireless%';


-- smartphone, SMARTPHONE, SmartPhone
SELECT name, category, price
FROM products
WHERE name ilike '%smartphone';

SELECT name, category, description
FROM products
WHERE description ilike '%chair%'
  OR description ilike '%chair%';
