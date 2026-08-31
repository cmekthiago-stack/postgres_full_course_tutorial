
-- group by creates groups of rows and allows you to aggregate data
-- WHERE -> filters rows before aggregation/grouping
-- HAVING -> filters rows after aggregation/grouping

-- SELECT column1, column2, aggregate_function(column3)
-- FROM table_name
-- WHERE condition
-- GROUP BY column1, column2
-- HAVING aggregate_function(condition)
-- ORDER BY column1, column2;

-- find authors who have written at least two tables

SELECT 
  u.name AS author_name,
  count(p.id) AS total_posts,
  sum(p.views) AS total_views
FROM users AS u
  LEFT JOIN posts AS p
  ON  u.id = p.user_id 
GROUP BY u.id, u.name
HAVING count(p.id) >= 2
ORDER BY total_posts DESC;