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
