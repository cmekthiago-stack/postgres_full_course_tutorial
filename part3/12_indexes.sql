

SELECT 
  id, 
  title,
  status
FROM posts
WHERE status = 'published';

--idx - index
--posts - table
--status - column
CREATE INDEX IF NOT EXISTS idx_posts_status ON posts(status);

SELECT 
  id, 
  title,
  status
FROM posts
WHERE status = 'published'
ORDER BY views DESC;

-- composite index
CREATE INDEX IF NOT EXISTS idx_posts_status_views ON posts(status, views DESC);

SELECT 
  title,
  status,
  views
FROM posts
WHERE user_id = (
    SELECT id 
    FROM users 
    WHERE name = 'Bob Smith'
);

CREATE INDEX IF NOT EXISTS idx_posts_users_id
ON posts(user_id);