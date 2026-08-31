

-- left join keeps all rows from the left table
-- if the right table has matching data, postgreSQL will return the matching data
-- if the right table doesn't have a match, it will return null

-- posts -> left table
-- comments -> right table

--not all posts will have comments
-- but all comments will have a post

SELECT     
    posts.title AS post_title,   
    comments.body AS comment_body
FROM posts
LEFT JOIN comments
  ON posts.id = comments.post_id
ORDER BY posts.title;