
-- null -> missing/unknown value
-- u can't compare null with anything
-- u can't check null using = null

-- IS NULL
-- IS NOT NULL

SELECT name, description
FROM products
WHERE description IS NULL;

SELECT name, description
FROM products
WHERE description IS NOT NULL;