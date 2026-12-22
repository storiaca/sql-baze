-- SELECT * FROM videos;
-- join across 2 tables
SELECT v.title, c.handle
FROM videos AS v
JOIN channels AS c
ON v.channel_id = c.channel_id

-- left join across 2 tables
SELECT v.title AS video, c.handle AS channel
FROM videos v
JOIN channels c
ON v.channel_id = c.channel_id