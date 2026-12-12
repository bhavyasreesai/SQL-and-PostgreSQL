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

--PostgreSQL uses configurable cost parameters, including:
-- seq_page_cost
-- random_page_cost
-- cpu_tuple_cost
-- cpu_index_tuple_cost
-- cpu_operator_cost

--CPU and disk work: Yes, these are important parts of the cost model.

--Query cost means the estimated amount of computational work PostgreSQL expects to perform to execute a query plan.
--Cost tells PostgreSQL how expensive a plan is estimated to be.
--So, just as a financial budget estimates how much money something may require, query cost estimates how much computational work a query plan may require.
--Cost is not measured in milliseconds or bytes. It's an internal, relative estimate used by PostgreSQL's plann

EXPLAIN
SELECT username,contents
FROM users
JOIN comments 
ON comments.user_id=users.id
WHERE username='Alyson14';

EXPLAIN ANALYSE
SELECT username,contents
FROM users
JOIN comments 
ON comments.user_id=users.id
WHERE username='Alyson14';
