DROP TABLE IF EXISTS basics.value_examples;

CREATE TABLE basics.value_examples (

  id SERIAL PRIMARY KEY,
  nickname TEXT,
  bio TEXT,
  score INTEGER
);
INSERT INTO basics.value_examples (nickname, bio, score)
VALUES
  ('jdoe', 'I like pie', 5),
  ('', NULL, 10),
  (null, 'learning postgres', 0),
  ('susan', 'I like pie', NULL),
  ('joe', NULL, NULL);

--SELECT * FROM basics.value_examples;
 --SELECT * FROM basics.value_examples WHERE nickname IS NOT NULL;
SELECT *
FROM basics.value_examples
WHERE nickname = '';



  