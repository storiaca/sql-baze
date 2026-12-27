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
SELECT co.comment_id,
  v.title video, 
  uploader.handle AS uploader,
  coalesce(c.handle, '(channel deleted)') as commenter, 
  co.body AS comment, 
  parent.body AS parent_comment,
  parent_channel.handle AS parent_commenter
FROM comments co
LEFT JOIN channels c
  ON co.channel_id = c.channel_id
JOIN videos v
  ON v.video_id = co.video_id
JOIN channels uploader
  ON v.channel_id = uploader.channel_id
LEFT JOIN comments parent
  ON co.reply_to = parent.comment_id
LEFT JOIN channels parent_channel
  on parent.channel_id = parent_channel.channel_id