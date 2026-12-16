-- DROP TABLE IF EXISTS videos;
-- DROP TABLE IF EXISTS channels;

CREATE TABLE IF NOT EXISTS channels (
  channel_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  handle text NOT NULL UNIQUE,
  email text NOT NULL UNIQUE,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS videos (
  video_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  title text NOT NULL,
  description text,
  duration_sec integer CHECK (duration_sec > 0),
  slug text NOT NULL UNIQUE CHECK (length(slug) BETWEEN 1 AND 50),
  channel_id integer NOT NULL REFERENCES channels(channel_id) ON DELETE CASCADE
);

-- DROP TABLE comments;
CREATE TABLE IF NOT EXISTS comments (
  comment_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  channel_id integer NOT NULL REFERENCES channels(channel_id) ON DELETE SET NULL,
  video_id integer NOT NULL REFERENCES videos(video_id) ON DELETE CASCADE,
  reply_to integer REFERENCES comments(comment_id) ON DELETE CASCADE,
  body text NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (channel_id, video_id, created_at)
);