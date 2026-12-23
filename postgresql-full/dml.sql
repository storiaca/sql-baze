-- SELECT * FROM videos;
-- join across 2 tables
-- SELECT v.title, c.handle
-- FROM videos AS v
-- JOIN channels AS c
-- ON v.channel_id = c.channel_id

-- left join across 2 tables
SELECT c.handle AS channel, coalesce(v.title, '(no videos)') AS video
FROM channels c
LEFT JOIN videos v
ON v.channel_id = c.channel_id