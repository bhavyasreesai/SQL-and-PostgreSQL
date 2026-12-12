CREATE INDEX ON users (username);

--CREATE INDEX INDEX_USERNAME ON users (username);
--DROP INDEX INDEX_USERNAME;

-- WITH INDEX : 007
EXPLAIN ANALYZE SELECT *
FROM users
WHERE username='Emil30'

--DROP INDEX USERS_USERNAME_IDX;

SELECT *
FROM pg_extension
WHERE extname = 'pageinspect';

CREATE EXTENSION IF NOT EXISTS pageinspect;
SELECT *
FROM bt_metap('users_username_idx');
--find index
SELECT indexname,indexdef
FROM pg_indexes
WHERE tablename='users';
--its size
SELECT 
pg_size_pretty( pg_relation_size('users_username_idx')
)
AS index_size
--its metadata
CREATE EXTENSION IF NOT EXISTS pageinspect; 

SELECT* 
FROM bt_metap('users_username_idx');

