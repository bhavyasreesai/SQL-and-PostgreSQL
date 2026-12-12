SELECT username,COUNT(*)
FROM users
JOIN (
SELECT user_id FROM photo_tags
UNION ALL 
SELECT user_id FROM caption_tags
) AS tags 
ON tags.user_id=users.id
GROUP BY username
ORDER BY COUNT(*) DESC;

--Table stores data; View presents existing data through a saved query

CREATE VIEW tags AS (
SELECT id,created_at,user_id,post_id,'photo_tag' AS type FROM photo_tags
UNION ALL 
SELECT id,created_at,user_id,post_id,'caption_tag' AS tag FROM caption_tags

);


--materialized view
CREATE MATERIALIZED VIEW  weekly_likes AS (
SELECT date_trunc('week',COALESCE(posts.created_at,comments.created_at)) AS week,
	COUNT (posts.id) AS num_posts,
	COUNT (comments.id) AS num_comments
FROM likes
 LEFT JOIN posts
ON likes.post_id=posts.id
 LEFT JOIN comments 
ON posts.id=comments.id
GROUP  BY week
ORDER BY week
) WITH DATA ;


SELECT * FROM weekly_likes;
REFRESH MATERIALIZED VIEW weekly_likes;
