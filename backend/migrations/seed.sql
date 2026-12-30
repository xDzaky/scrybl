-- Seed data awal untuk Scrybl (selaras dengan ScryblMockData & CoursesScreen)

-- 7 Mata Pelajaran utama
INSERT OR IGNORE INTO courses (id, title, subtitle, aru_pose, sort_order) VALUES
  ('course-math', 'Matematika', 'Persamaan Kuadrat & Fungsi', 'math', 1),
  ('course-science', 'Sains (Fisika & Kimia)', 'Hukum Newton & Reaksi Dasar', 'science', 2),
  ('course-language', 'Bahasa & Literasi', 'Teks Argumentasi & Ide Pokok', 'language', 3),
  ('course-cs', 'Informatika', 'Algoritma & Struktur Data', 'cs', 4),
  ('course-economics', 'Ekonomi & Statistika', 'Permintaan, Penawaran & Data', 'economics', 5),
  ('course-art', 'Seni & Desain', 'Proporsi & Teori Warna', 'art', 6),
  ('course-history', 'Sejarah & Budaya', 'Peristiwa Dunia & Linimasa', 'history', 7);

-- Materi (Lessons) Matematika + sample mapel lain
INSERT OR IGNORE INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, sort_order, xp_reward) VALUES
  (
    'm1', 'course-math', 'Aljabar Dasar', 'Variabel, Koefisien & Operasi Linear', 'text',
    'Aljabar menggunakan huruf sebagai variabel untuk mewakili bilangan yang belum diketahui nilainya.',
    'ax + b = c  ⇒  x = (c − b) / a',
    'Pindah ruas mengubah tanda operasi (+ menjadi −, × menjadi ÷)',
    'Bayangkan timbangan dua sisi: apa pun yang kamu kurangi di sisi kiri, harus dikurangi juga di sisi kanan agar tetap seimbang.',
    'Cek kembali tanda negatif setiap kali memindahkan suku ke ruas seberang.',
    '', 1, 30
  ),
  (
    'm2', 'course-math', 'Persamaan Kuadrat', 'Diskriminan & Akar Persamaan', 'text',
    'Bentuk umum persamaan kuadrat dalam variabel x ditulis sebagai ax² + bx + c = 0 dengan syarat a ≠ 0.',
    'ax² + bx + c = 0   (a ≠ 0)  |  D = b² − 4ac',
    'D = b² − 4ac bernilai nol',
    'Bayangkan bola yang memantul tepat menyentuh lantai satu kali—itulah saat D = 0. Titik sentuhnya cuma satu (akar kembar), bukan dua!',
    'Saat menghitung b² − 4ac, selalu kurung bilangan negatif agar tidak salah tanda.',
    '', 2, 40
  ),
  (
    'm3', 'course-math', 'Fungsi & Grafik (Video)', 'Visualisasi Parabola & Titik Puncak', 'video',
    'Video pembelajaran fokus penuh tanpa maskot Aru agar siswa konsentrasi memahami bentuk kurva parabola.',
    'f(x) = ax² + bx + c',
    '', '', '',
    'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
    3, 45
  ),
  (
    'm4', 'course-math', 'Geometri Analitik', 'Jarak Dua Titik & Gradien Garis', 'text',
    'Geometri analitik menggabungkan aljabar dan koordinat Kartesius untuk menghitung jarak dan kemiringan garis.',
    'd = √((x₂ − x₁)² + (y₂ − y₁)²)',
    'Gradien m = (y₂ − y₁) / (x₂ − x₁)',
    'Anggap gradien seperti tingkat curamnya tangga: semakin besar nilai m, semakin curam tangganya.',
    'Pastikan urutan titik (x₂ − x₁) konsisten dengan (y₂ − y₁).',
    '', 4, 50
  ),
  (
    's1', 'course-science', 'Hukum Newton II', 'Gaya, Massa & Percepatan', 'text',
    'Percepatan sebuah benda berbanding lurus dengan gaya total yang bekerja dan berbanding terbalik dengan massanya.',
    'F = m × a',
    'Massa harus dalam satuan kilogram (kg)',
    'Mendorong troli kosong jauh lebih mudah daripada troli penuh belanjaan—itulah mengapa massa lebih besar membuat percepatan lebih kecil.',
    'Jangan lupa ubah massa dari gram ke kilogram (dibagi 1000) sebelum menghitung.',
    '', 1, 35
  ),
  (
    'l1', 'course-language', 'Teks Argumentasi', 'Membedakan Fakta & Opini', 'text',
    'Teks argumentasi yang kuat memadukan data faktual yang dapat diverifikasi dengan penalaran logis.',
    'Fakta = Data terukur + Dapat diverifikasi',
    'Kalimat fakta tidak memakai kata sifat subjektif',
    'Fakta itu seperti foto kamera (semua orang melihat angka yang sama), sedangkan opini seperti ulasan rasa makanan.',
    'Cari angka, tanggal, atau sumber resmi sebagai penanda kalimat fakta.',
    '', 1, 30
  );

-- Contoh Exam + Soal (selaras dengan ExamSimulatorScreen)
INSERT OR IGNORE INTO exams (id, course_id, title, description, duration_minutes) VALUES
  ('exam-math-1', 'course-math', 'Tryout Matematika — Bab Aljabar & Kuadrat', 'Simulasi ujian fokus penuh tanpa maskot Aru.', 20);

INSERT OR IGNORE INTO exam_questions (id, exam_id, question_number, topic, question, options_json, correct_index, explanation) VALUES
  ('eq-1', 'exam-math-1', 1, 'Aljabar Dasar', 'Jika 3x − 5 = 10, maka nilai dari 2x + 1 adalah…', '["9","11","13","15"]', 1, '3x = 15 → x = 5, sehingga 2(5) + 1 = 11.'),
  ('eq-2', 'exam-math-1', 2, 'Fungsi Kuadrat', 'Jika grafik f(x) = x² − 6x + k menyinggung sumbu-x, maka nilai k adalah…', '["6","9","12","−9"]', 1, 'Menyinggung sumbu-x berarti D = 0 → (−6)² − 4(1)(k) = 0 → 36 = 4k → k = 9.'),
  ('eq-3', 'exam-math-1', 3, 'Trigonometri', 'Nilai dari sin 30° + cos 60° adalah…', '["0,5","1","√3","1,5"]', 1, 'sin 30° = 0,5 dan cos 60° = 0,5, sehingga jumlahnya 1.');

-- Akun leaderboard sample (password tidak bisa dipakai login langsung, hanya data liga)
INSERT OR IGNORE INTO users (id, email, password_hash, display_name, role, xp_weekly, xp_monthly, xp_total, streak_days) VALUES
  ('seed-u1', 'rafi@scrybl.app', 'seeded-no-login', 'Rafi Pratama', 'student', 1680, 4710, 8200, 21),
  ('seed-u2', 'nadia@scrybl.app', 'seeded-no-login', 'Nadia Aulia', 'student', 1510, 5420, 9100, 18),
  ('seed-u3', 'dika@scrybl.app', 'seeded-no-login', 'Dika Kurnia', 'student', 1120, 4120, 6400, 11),
  ('seed-u4', 'salsa@scrybl.app', 'seeded-no-login', 'Salsa Putri', 'student', 980, 3690, 5300, 9),
  ('seed-u5', 'bima@scrybl.app', 'seeded-no-login', 'Bima Wijaya', 'student', 845, 3250, 4800, 6);
