-- SELECT * FROM videos;
-- join across 2 tables
-- SELECT v.title, c.handle
-- FROM videos AS v
-- JOIN channels AS c
-- ON v.channel_id = c.channel_id

-- left join across 2 tables
-- SELECT c.handle AS channel, coalesce(v.title, '(no videos)') AS video
-- FROM channels c
-- LEFT JOIN videos v
-- ON v.channel_id = c.channel_id

-- all comments with the commenter's username
-- a comment can be on a video even if the channel was deleted
-- SELECT coalesce(c.handle, '(channel deleted)') as commenter, co.body as comment
-- FROM comments co
-- LEFT JOIN channels c
-- ON co.channel_id = c.channel_id

-- join across 3+ tables
SELECT v.title video, coalesce(c.handle, '(channel deleted)') as commenter, co.body as comment
FROM comments co
LEFT JOIN channels c
  ON co.channel_id = c.channel_id
JOIN videos v
  ON v.video_id = co.video_id