
CREATE EXTENSION IF NOT EXISTS pgcrypto;

DROP TABLE IF EXISTS post_tags;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS posts;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL
);

CREATE TABLE tags (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE posts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES users(id),
  title TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'draft'
         CHECK (status IN ('draft', 'published')),
  views INTEGER NOT NULL DEFAULT 0 CHECK (views >= 0)       
);

CREATE TABLE comments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  post_id UUID NOT NULL REFERENCES posts(id),
  body TEXT NOT NULL
);

CREATE TABLE post_tags (
  post_id UUID NOT NULL REFERENCES posts(id),
  tag_id UUID NOT NULL REFERENCES tags(id),
  PRIMARY KEY (post_id, tag_id)
);

INSERT INTO users (name)
 VALUES
  ('Bob Smith'),
  ('Alice Johnson');

INSERT INTO posts (user_id, title, status, views)
SELECT id, 'Postgres explained in depth', 'published', 100 
FROM users 
WHERE name = 'Bob Smith';

INSERT INTO posts (user_id, title, status, views)
SELECT id, 'Indexes for beginners', 'draft', 80 
FROM users 
WHERE name = 'Bob Smith';

INSERT INTO posts (user_id, title, status, views)
SELECT id, 'Backend APIs with postgreSQL', 'published', 180 
FROM users 
WHERE name = 'Alice Johnson';

INSERT INTO tags (name)
 VALUES 
  ('SQL'),
  ('Backend');



INSERT INTO post_tags (post_id, tag_id)
SELECT p.id, t.id 
FROM posts p, tags t
WHERE p.title = 'Postgres explained in depth' AND t.name = 'SQL';

INSERT INTO post_tags (post_id, tag_id)
SELECT p.id, t.id 
FROM posts p, tags t
WHERE p.title = 'Indexes for beginners'
      AND t.name = 'SQL';

INSERT INTO post_tags (post_id, tag_id)
SELECT p.id, t.id 
FROM posts p, tags t
WHERE p.title = 'Backend APIs with postgreSQL' AND t.name = 'Backend';


INSERT INTO comments (post_id, body)
SELECT id, 'This is a great post!'
FROM posts
WHERE title = 'Postgres explained in depth';

INSERT INTO comments (post_id, body)
SELECT id, 'Please add more examples'
FROM posts
WHERE title = 'Backend APIs with postgreSQL';

SELECT 'Part 3 reduced database reset and sample data inserted successfully.' AS message;