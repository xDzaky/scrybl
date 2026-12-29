-- Migration 0002: Sinkronisasi fitur terbaru mobile Scrybl (commit 713a3dc)
-- Aman & additive untuk database produksi D1

-- 1. Kolom profil, progres harian, & kustomisasi pada users
ALTER TABLE users ADD COLUMN username TEXT NOT NULL DEFAULT '';
ALTER TABLE users ADD COLUMN school TEXT NOT NULL DEFAULT '';
ALTER TABLE users ADD COLUMN phone TEXT NOT NULL DEFAULT '';
ALTER TABLE users ADD COLUMN avatar_url TEXT NOT NULL DEFAULT '';
ALTER TABLE users ADD COLUMN favorite_subjects_json TEXT NOT NULL DEFAULT '["Matematika","Informatika"]';
ALTER TABLE users ADD COLUMN xp_today INTEGER NOT NULL DEFAULT 0;
ALTER TABLE users ADD COLUMN daily_completed INTEGER NOT NULL DEFAULT 0;
ALTER TABLE users ADD COLUMN daily_target INTEGER NOT NULL DEFAULT 5;
ALTER TABLE users ADD COLUMN accuracy_percent INTEGER NOT NULL DEFAULT 85;
ALTER TABLE users ADD COLUMN selected_accent_theme TEXT NOT NULL DEFAULT 'Cobalt';
ALTER TABLE users ADD COLUMN unlocked_themes_json TEXT NOT NULL DEFAULT '["Cobalt"]';
ALTER TABLE users ADD COLUMN selected_avatar_frame TEXT NOT NULL DEFAULT 'Polos';
ALTER TABLE users ADD COLUMN unlocked_frames_json TEXT NOT NULL DEFAULT '["Polos"]';
ALTER TABLE users ADD COLUMN completed_subjects_json TEXT NOT NULL DEFAULT '[]';

-- 2. Kolom pengaturan real-time & izin galeri pada user_settings
ALTER TABLE user_settings ADD COLUMN reminder_hour INTEGER NOT NULL DEFAULT 19;
ALTER TABLE user_settings ADD COLUMN reminder_minute INTEGER NOT NULL DEFAULT 30;
ALTER TABLE user_settings ADD COLUMN haptic_feedback INTEGER NOT NULL DEFAULT 1;
ALTER TABLE user_settings ADD COLUMN auto_play_next INTEGER NOT NULL DEFAULT 1;
ALTER TABLE user_settings ADD COLUMN data_saver_mode INTEGER NOT NULL DEFAULT 0;
ALTER TABLE user_settings ADD COLUMN login_alerts INTEGER NOT NULL DEFAULT 1;
ALTER TABLE user_settings ADD COLUMN share_progress INTEGER NOT NULL DEFAULT 1;
ALTER TABLE user_settings ADD COLUMN home_widget_enabled INTEGER NOT NULL DEFAULT 0;
ALTER TABLE user_settings ADD COLUMN gallery_access_granted INTEGER NOT NULL DEFAULT 0;

-- 3. Weekly Quests (Misi Mingguan)
CREATE TABLE IF NOT EXISTS weekly_quests (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  subtitle TEXT NOT NULL,
  target INTEGER NOT NULL DEFAULT 1,
  reward_xp INTEGER NOT NULL DEFAULT 100,
  sort_order INTEGER NOT NULL DEFAULT 0,
  is_active INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS user_weekly_quests (
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  quest_id TEXT NOT NULL REFERENCES weekly_quests(id) ON DELETE CASCADE,
  progress INTEGER NOT NULL DEFAULT 0,
  claimed INTEGER NOT NULL DEFAULT 0,
  updated_at TEXT NOT NULL DEFAULT (datetime('now')),
  PRIMARY KEY (user_id, quest_id)
);

-- 4. Study Planner (Jadwal Belajar Mingguan)
CREATE TABLE IF NOT EXISTS study_plans (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  day_code TEXT NOT NULL CHECK (day_code IN ('Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min')),
  subject TEXT NOT NULL,
  topic TEXT NOT NULL,
  time TEXT NOT NULL DEFAULT '19:30',
  done INTEGER NOT NULL DEFAULT 0,
  created_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE INDEX IF NOT EXISTS idx_study_plans_user ON study_plans(user_id, day_code);

-- 5. Study Groups (Grup Belajar / Kelas)
CREATE TABLE IF NOT EXISTS study_groups (
  code TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  subject TEXT NOT NULL,
  owner_id TEXT REFERENCES users(id) ON DELETE SET NULL,
  created_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS study_group_members (
  group_code TEXT NOT NULL REFERENCES study_groups(code) ON DELETE CASCADE,
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  joined_at TEXT NOT NULL DEFAULT (datetime('now')),
  PRIMARY KEY (group_code, user_id)
);

-- 6. Bank Rumus (Formula Bank)
CREATE TABLE IF NOT EXISTS formulas (
  id TEXT PRIMARY KEY,
  category TEXT NOT NULL,
  title TEXT NOT NULL,
  formula TEXT NOT NULL,
  note TEXT NOT NULL DEFAULT '',
  sort_order INTEGER NOT NULL DEFAULT 0
);

-- 7. Catatan Inline per Paragraf (Text Lesson)
CREATE TABLE IF NOT EXISTS paragraph_notes (
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  note_key TEXT NOT NULL,
  content TEXT NOT NULL,
  updated_at TEXT NOT NULL DEFAULT (datetime('now')),
  PRIMARY KEY (user_id, note_key)
);

-- 8. Katalog Toko XP (Tema, Bingkai Avatar, Streak Freeze)
CREATE TABLE IF NOT EXISTS xp_shop_items (
  id TEXT PRIMARY KEY,
  item_type TEXT NOT NULL CHECK (item_type IN ('theme', 'frame', 'freeze')),
  name TEXT NOT NULL,
  cost_xp INTEGER NOT NULL DEFAULT 0,
  color_hex TEXT NOT NULL DEFAULT '#1D4ED8',
  description TEXT NOT NULL DEFAULT '',
  sort_order INTEGER NOT NULL DEFAULT 0
);

-- ─── SEED DATA BARU (Selaras dengan Flutter Mobile) ──────────────

-- Update urutan & nama 12 Mata Pelajaran
UPDATE courses SET title = 'Bahasa Indonesia', sort_order = 3 WHERE id = 'course-language';
UPDATE courses SET sort_order = 9 WHERE id = 'course-cs';
UPDATE courses SET sort_order = 10 WHERE id = 'course-economics';
UPDATE courses SET sort_order = 11 WHERE id = 'course-art';
UPDATE courses SET sort_order = 12 WHERE id = 'course-history';

INSERT OR IGNORE INTO courses (id, title, subtitle, aru_pose, sort_order) VALUES
  ('course-english', 'Bahasa Inggris', 'Reading, Grammar & Conversation', 'language', 4),
  ('course-japanese', 'Bahasa Jepang', 'Hiragana, Katakana & Percakapan', 'language', 5),
  ('course-arabic', 'Bahasa Arab', 'Kosakata & Nahwu/Sharaf Dasar', 'language', 6),
  ('course-mandarin', 'Bahasa Mandarin', 'Pinyin, Nada & Hanzi Dasar (汉字)', 'language', 7),
  ('course-rpl', 'Rekayasa Perangkat Lunak (RPL)', 'Git, Database SQL, OOP & UI/UX', 'cs', 8);

-- 4 Misi Mingguan
INSERT OR IGNORE INTO weekly_quests (id, title, subtitle, target, reward_xp, sort_order) VALUES
  ('q1', 'Selesaikan 3 Bab Sains', 'Hukum Newton, Usaha & Energi, Reaksi Kimia', 3, 150, 1),
  ('q2', 'Gunakan Mode Feynman 2×', 'Jelaskan ulang materi pakai bahasamu sendiri', 2, 100, 2),
  ('q3', 'Jaga Streak 7 Hari Berturut-turut', 'Aktif belajar minimal 1 sesi setiap hari', 7, 200, 3),
  ('q4', 'Selesaikan 1 Simulasi Ujian', 'Latih fokus dengan Exam Simulator', 1, 120, 4);

-- 12 Rumus di Bank Rumus
INSERT OR IGNORE INTO formulas (id, category, title, formula, note, sort_order) VALUES
  ('f1', 'Matematika', 'Diskriminan Persamaan Kuadrat', 'D = b² − 4ac', 'D > 0: 2 akar beda • D = 0: akar kembar • D < 0: tidak real.', 1),
  ('f2', 'Matematika', 'Rumus ABC', 'x = (−b ± √D) / 2a', 'Digunakan untuk mencari akar ax² + bx + c = 0.', 2),
  ('f3', 'Matematika', 'Teorema Pythagoras', 'c² = a² + b²', 'Berlaku pada segitiga siku-siku dengan c sisi miring.', 3),
  ('f4', 'Fisika', 'Hukum Newton II', 'ΣF = m · a', 'Gaya (N) = massa (kg) × percepatan (m/s²).', 4),
  ('f5', 'Fisika', 'Energi Kinetik', 'Ek = ½ · m · v²', 'Satuan SI energi adalah Joule (J).', 5),
  ('f6', 'Fisika', 'Kecepatan GLB', 'v = s / t', 'Jarak tempuh (m) dibagi waktu tempuh (s).', 6),
  ('f7', 'Kimia', 'Jumlah Mol (Massa)', 'n = m / Mr', 'Massa zat (gram) dibagi massa molekul relatif.', 7),
  ('f8', 'Kimia', 'Molaritas Larutan', 'M = n / V', 'Jumlah mol zat terlarut per liter larutan.', 8),
  ('f9', 'Ekonomi', 'Elastisitas Permintaan', 'Ed = (%ΔQd) / (%ΔP)', 'Ed > 1: elastis • Ed < 1: inelastis • Ed = 1: uniter.', 9),
  ('f10', 'Ekonomi', 'Laba / Keuntungan', 'π = TR − TC', 'Total pendapatan dikurangi total biaya.', 10),
  ('f11', 'RPL', 'Query SQL Dasar', 'SELECT col FROM tbl WHERE cond;', 'Gunakan ORDER BY dan LIMIT untuk merapikan hasil.', 11),
  ('f12', 'RPL', 'Alur Git Aman', 'git pull → add → commit → push', 'Selalu pull perubahan tim sebelum push agar minim konflik.', 12);

-- Katalog Toko XP
INSERT OR IGNORE INTO xp_shop_items (id, item_type, name, cost_xp, color_hex, description, sort_order) VALUES
  ('theme-cobalt', 'theme', 'Cobalt', 0, '#1D4ED8', 'Biru klasik khas Scrybl', 1),
  ('theme-emerald', 'theme', 'Emerald', 250, '#059669', 'Hijau segar menenangkan', 2),
  ('theme-violet', 'theme', 'Violet', 300, '#7C3AED', 'Ungu fokus & kreatif', 3),
  ('theme-amber', 'theme', 'Amber', 350, '#D97706', 'Oranye hangat energik', 4),
  ('frame-polos', 'frame', 'Polos', 0, '#CBD5E1', 'Tampilan bersih standar', 5),
  ('frame-neon', 'frame', 'Neon Cobalt', 180, '#3B82F6', 'Lingkaran biru menyala', 6),
  ('frame-emerald', 'frame', 'Emerald Glow', 220, '#10B981', 'Cincin hijau modern', 7),
  ('frame-gold', 'frame', 'Emas Juara', 400, '#F59E0B', 'Bingkai emas spesial', 8),
  ('freeze-1', 'freeze', 'Streak Freeze (1× Pakai)', 150, '#0284C7', 'Lindungi streak otomatis 1 hari', 9);

-- Default Grup Belajar (RPL2A)
INSERT OR IGNORE INTO study_groups (code, name, subject, owner_id) VALUES
  ('RPL2A', 'Kelas RPL 2 • Squad Scrybl', 'Rekayasa Perangkat Lunak (RPL)', 'seed-u1');
