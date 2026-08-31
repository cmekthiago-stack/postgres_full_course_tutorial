

-- multiple sql statements run as one safe unit


-- placing an order
-- reduce stock of that product
-- add order to orders table
-- creating payment records
-- transferring money
-- creating user records with related profile data

BEGIN;
UPDATE posts
SET status = 'published'
WHERE title = 'Postgres explained in depth'
    AND status = 'draft';

UPDATE posts
SET views = views + 50
WHERE title = 'Postgres explained in depth';

SELECT 
  title,
  status,
  views
FROM posts
WHERE title = 'Postgres explained in depth';

COMMIT;