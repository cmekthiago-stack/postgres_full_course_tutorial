

-- calculate one result from man rows
-- count, sum, avg, min, max
-- count() - count the number of rows
-- sum() - sum of all values
-- avg() - average of all values
-- min() - minimum value
-- max() - maximum value

SELECT 
    COUNT(*) AS total_posts,
    count(*) FILTER (WHERE status = 'published') AS published_posts,
    count(*) FILTER (WHERE status = 'draft') AS draft_posts,
    sum(views) AS total_views,
    avg(views) AS average_views,
    min(views) AS min_views,
    max(views) AS max_views
FROM posts;

