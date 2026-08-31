
--One parent row can create many child rows
--One child row can only belong to one parent row

--One to many relationship
--One uer can have many posts
--One post can belong to only one user

-- users - patrent table
-- posts - child table

SELECT 
     users.name AS author_name,
     posts.title AS post_title,
     posts.status
FROM users
INNER JOIN posts
  ON users.id = posts.user_id
ORDER BY users.name, posts.title;

