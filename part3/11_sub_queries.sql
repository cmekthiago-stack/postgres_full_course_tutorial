
-- query inside another query
-- sub query is always in () and it is always in the WHERE clause
-- runs the inner query first and then the outer query

-- which posts are performing better than the average

SELECT
    title,
    status,
    views
FROM posts
WHERE views > (
      SELECT
        AVG(views)
      FROM posts
)
ORDER BY views DESC;


    



