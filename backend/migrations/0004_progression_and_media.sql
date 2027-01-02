-- Migration 0004: Media URLs on lessons + accurate daily XP / streak / level progression tracking

ALTER TABLE lessons ADD COLUMN image_url TEXT NOT NULL DEFAULT '';
ALTER TABLE lessons ADD COLUMN level_group TEXT NOT NULL DEFAULT '';
ALTER TABLE lessons ADD COLUMN chapter_name TEXT NOT NULL DEFAULT '';

ALTER TABLE users ADD COLUMN last_active_date TEXT NOT NULL DEFAULT '';
ALTER TABLE users ADD COLUMN xp_today_date TEXT NOT NULL DEFAULT '';
