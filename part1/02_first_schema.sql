-- 1. Create the database (no IF NOT EXISTS)
CREATE DATABASE my_database;

-- 2. Then reconnect to my_database (in psql you would do: \c my_database)
-- After connecting to my_database, run:

CREATE SCHEMA IF NOT EXISTS basics;

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- Check schemas
SELECT schema_name
FROM information_schema.schemata
ORDER BY schema_name = 'basics';