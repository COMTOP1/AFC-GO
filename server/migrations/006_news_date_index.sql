-- Speeds up finding the latest news article, which sorts by date and then by
-- id so that articles with the same date have a fixed order.
--
-- Safe to run more than once. It can be run before or after deploying the
-- server:
--   psql "$DATABASE_URL" -f server/migrations/006_news_date_index.sql
CREATE INDEX IF NOT EXISTS news_date_id_idx ON news (date, id);
