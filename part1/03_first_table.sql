DROP TABLE IF EXISTS basics.students;

CREATE TABLE basics.students (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  age INTEGER CHECK (age >= 18),
  email TEXT UNIQUE NOT NULL,
  created_at TIMESTAMP NULL DEFAULT NOW()
);

INSERT INTO basics.students (name, age, email)
VALUES
  ('Clinton', 23, 'clinton@gmail.com'),
  ('Sandra', 25, 'sandra23@gmail.com'),
  ('John', 30, 'john@gmail.com');

SELECT * FROM basics.students ORDER BY id;