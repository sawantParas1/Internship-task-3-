-- On MySQL
SELECT COUNT(*) FROM users;

-- On Postgres
SELECT COUNT(*) FROM users;


SELECT column_name, data_type, is_nullable, column_default
  FROM information_schema.columns
 WHERE table_name = 'dept';


SELECT conname, pg_get_constraintdef(oid) FROM pg_constraint
  WHERE conrelid = 'users'::regclass;


SELECT MD5(GROUP_CONCAT(name, email ORDER BY id SEPARATOR '|')) AS hash_val
  FROM users;


SELECT MD5(string_agg(name || email, '|' ORDER BY id)) AS hash_val
  FROM users;

