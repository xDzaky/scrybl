-- Migration 0005: Import 12 Cloudflare R2 Video Lessons + 308 Math Topics (SMP & SMA Kelas 10-12)
-- Generated automatically by backend/scripts/generate-math-and-video-sql.mjs

UPDATE courses SET subtitle = 'SMP & SMA Kelas 10–12 (312 Materi & Video)' WHERE id = 'course-math';

-- ─── 1. 12 Micro-Learning Videos (hosted on Cloudflare R2) ─────
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('m3', 'course-math', 'Fungsi & Grafik Kuadrat (Video)', 'Visualisasi Parabola, Diskriminan & Titik Puncak', 'video', 'Penjelasan visual fungsi kuadrat, syarat a ≠ 0, rumus diskriminan D = b² − 4ac, tiga kondisi grafik, contoh soal, dan tips tanda kurung.', 'f(x) = ax² + bx + c  |  D = b² − 4ac', '', '', '', 'https://scrybl-admin.pages.dev/api/media/videos/Vidio_Matematika.mp4', '', 'Video', 'Micro-Learning', 3, 45)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  video_url = excluded.video_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('vid-science', 'course-science', 'Usaha & Energi Mekanik (Video)', 'Usaha, Energi Kinetik, Potensial & Kekekalan Energi', 'video', 'Penjelasan visual konsep Usaha (W = F × s), Energi Kinetik (Ek = ½mv²), Energi Potensial (Ep = mgh), dan Hukum Kekekalan Energi Mekanik.', 'W = F × s  |  Em = Ep + Ek', '', '', '', 'https://scrybl-admin.pages.dev/api/media/videos/Vidio_Sains.mp4', '', 'Video', 'Micro-Learning', 2, 45)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  video_url = excluded.video_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('vid-language', 'course-language', 'Analisis Wacana: Kohesi & Koherensi (Video)', 'Kepaduan Bentuk & Makna Antarparagraf', 'video', 'Penjelasan visual Analisis Wacana: membedakan kohesi (kepaduan bentuk/kata penghubung) dan koherensi (kepaduan makna/logika antarparagraf).', 'Wacana Utuh = Kohesi (Bentuk) + Koherensi (Makna)', '', '', '', 'https://scrybl-admin.pages.dev/api/media/videos/Vidio_Bahasa_Indonesia.mp4', '', 'Video', 'Micro-Learning', 2, 45)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  video_url = excluded.video_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('vid-english', 'course-english', 'Reading Comprehension Mastery (Video)', 'Skimming, Scanning & Context Clues', 'video', 'Penjelasan visual strategi Reading Comprehension: Skimming untuk Main Idea, Scanning untuk detail spesifik, dan Context Clues.', 'Skimming (Main Idea) • Scanning (Specific Detail)', '', '', '', 'https://scrybl-admin.pages.dev/api/media/videos/Vidio_Bahasa_Inggris.mp4', '', 'Video', 'Micro-Learning', 1, 45)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  video_url = excluded.video_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('vid-japanese', 'course-japanese', 'Salam & Jikoshoukai Bahasa Jepang (Video)', 'Salam Harian, Perkenalan 3 Langkah & Etika Ojigi', 'video', 'Penjelasan visual salam berdasarkan waktu (Ohayou gozaimasu, Konnichiwa, Konbanwa), perkenalan diri 3 langkah, dan etika Ojigi.', 'Hajimemashite • Watashi wa [Nama] desu • Yoroshiku', '', '', '', 'https://scrybl-admin.pages.dev/api/media/videos/Vidio_Bahasa_Jepang.mp4', '', 'Video', 'Micro-Learning', 1, 45)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  video_url = excluded.video_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('vid-arabic', 'course-arabic', '3 Pilar Ilmu Nahwu: Isim, Fiil & Huruf (Video)', 'Membedah Struktur Dasar Kalimah Bahasa Arab', 'video', 'Penjelasan visual 3 pilar kata dalam ilmu Nahwu: Isim (kata benda), Fi''il (kata kerja: Madhi, Mudhari, Amr), dan Huruf (kata penghubung).', 'اِسْمٌ (Isim) • فِعْلٌ (Fi''il) • حَرْفٌ (Harf)', '', '', '', 'https://scrybl-admin.pages.dev/api/media/videos/Vidio_Bahasa_Arab.mp4', '', 'Video', 'Micro-Learning', 1, 45)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  video_url = excluded.video_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('vid-mandarin', 'course-mandarin', 'Sapaan & 4 Nada Bahasa Mandarin (Video)', 'Nǐ hǎo, Wǒ jiào, Ungkapan Sopan & Tips Nada', 'video', 'Penjelasan visual sapaan bahasa Mandarin (Nǐ hǎo, Nín hǎo, Zǎoshang hǎo), pola perkenalan Wǒ jiào, dan 4 nada dasar Pinyin.', 'Nǐ hǎo (你好) • Wǒ jiào [Nama] • Xièxie (谢谢)', '', '', '', 'https://scrybl-admin.pages.dev/api/media/videos/Vidio_Bahasa_Mandarin.mp4', '', 'Video', 'Micro-Learning', 1, 45)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  video_url = excluded.video_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('vid-rpl', 'course-rpl', 'Object-Oriented Programming & 4 Pilar OOP (Video)', 'Class vs Object, Encapsulation, Inheritance, Polymorphism', 'video', 'Penjelasan visual konsep Object-Oriented Programming: perbedaan Class vs Object, atribut & method, serta 4 pilar utama OOP.', 'Encapsulation • Inheritance • Polymorphism • Abstraction', '', '', '', 'https://scrybl-admin.pages.dev/api/media/videos/Vidio_RPL.mp4', '', 'Video', 'Micro-Learning', 1, 45)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  video_url = excluded.video_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('vid-cs', 'course-cs', '4 Struktur Data Dasar (Video)', 'Array, Stack (LIFO), Queue (FIFO) & Map/Dictionary', 'video', 'Penjelasan visual 4 struktur data dasar: Array berindeks nol, Stack (LIFO), Queue (FIFO), dan Map/Dictionary (Key-Value).', 'Stack = LIFO • Queue = FIFO • Map = Key → Value', '', '', '', 'https://scrybl-admin.pages.dev/api/media/videos/Vidio_Informatika.mp4', '', 'Video', 'Micro-Learning', 1, 45)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  video_url = excluded.video_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('vid-economics', 'course-economics', 'Mean, Median & Modus Statistika (Video)', 'Ukuran Pemusatan Data Tunggal & Berkelompok', 'video', 'Penjelasan visual 3 ukuran pemusatan data: Mean (rata-rata), Median (nilai tengah tahan outlier), dan Modus (nilai tersering).', 'x̄ = Σx / n  |  Median = Nilai Tengah  |  Modus = Frekuensi Tertinggi', '', '', '', 'https://scrybl-admin.pages.dev/api/media/videos/Vidio_Ekonomi.mp4', '', 'Video', 'Micro-Learning', 1, 45)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  video_url = excluded.video_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('vid-art', 'course-art', 'Tipografi & Hierarki Visual (Video)', 'Serif, Sans-Serif, Display, Whitespace & Aturan 2 Font', 'video', 'Penjelasan visual Tipografi & Hierarki: 3 keluarga font, 3 tingkat hierarki visual (Headline, Subjudul, Body), dan peran whitespace.', 'Hierarki = Ukuran + Kontras + Whitespace (Maks 2 Font)', '', '', '', 'https://scrybl-admin.pages.dev/api/media/videos/Vidio_Seni_Desain.mp4', '', 'Video', 'Micro-Learning', 1, 45)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  video_url = excluded.video_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('vid-history', 'course-history', 'Era Pergerakan Nasional Indonesia (Video)', 'Budi Utomo (1908), Indische Partij & Sumpah Pemuda (1928)', 'video', 'Penjelasan visual Era Pergerakan Nasional: pergeseran strategi dari kedaerahan ke organisasi modern hingga Sumpah Pemuda 1928.', '1908 Budi Utomo → 1912 Indische Partij → 1928 Sumpah Pemuda', '', '', '', 'https://scrybl-admin.pages.dev/api/media/videos/Vidio_Sejarah_Budaya.mp4', '', 'Video', 'Micro-Learning', 1, 45)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  video_url = excluded.video_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  xp_reward = excluded.xp_reward;

-- ─── 2. 308 Materi Matematika (SMP + SMA Kelas 10-12) ──────────
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-001', 'course-math', 'Koordinat Kartesius Dasar', 'SMP • Koordinat Kartesius', 'text', '# Koordinat Kartesius Dasar

![Koordinat Kartesius Dasar](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/01_Koordinat_Kartesius/01_koordinat_kartesius_dasar.webp)

## Inti Materi
Koordinat Kartesius adalah cara menentukan **posisi suatu titik** pada bidang datar memakai dua garis tegak lurus:
- **Sumbu X (absis):** garis mendatar (kiri negatif, kanan positif).
- **Sumbu Y (ordinat):** garis tegak (bawah negatif, atas positif).
- **Titik pusat O(0, 0):** perpotongan sumbu X dan sumbu Y.

Setiap titik ditulis sebagai pasangan berurutan **(x, y)** — baca **kanan/kiri dulu (x)**, baru **atas/bawah (y)**.

## 4 Kuadran
| Kuadran | Tanda (x, y) | Letak |
| :--- | :--- | :--- |
| Kuadran I | (+, +) | Kanan atas |
| Kuadran II | (-, +) | Kiri atas |
| Kuadran III | (-, -) | Kiri bawah |
| Kuadran IV | (+, -) | Kanan bawah |

## Contoh Soal
Tentukan letak titik **A(3, 2)**!
- Mulai dari O(0, 0).
- Geser **3 langkah ke kanan** (sumbu X = 3).
- Naik **2 langkah ke atas** (sumbu Y = 2).
- Karena keduanya positif, titik A berada di **Kuadran I**.

> **Tips Dazi:** Ingat urutan abjad: **X dulu, baru Y** — seperti jalan mendatar menuju tangga dulu, baru naik/turun!', '', 'Koordinat Kartesius adalah cara menentukan **posisi suatu titik** pada bidang datar memakai dua garis tegak lurus:', 'Koordinat Kartesius adalah cara menentukan **posisi suatu titik** pada bidang datar memakai dua garis tegak lurus:', '**Tips Dazi:** Ingat urutan abjad: **X dulu, baru Y** — seperti jalan mendatar menuju tangga dulu, baru naik/turun!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/01_Koordinat_Kartesius/01_koordinat_kartesius_dasar.webp', 'SMP', 'Koordinat Kartesius', 11, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-002', 'course-math', 'Satuan Panjang', 'SMP • Pengukuran', 'text', '# Satuan Panjang

![Tangga Satuan Panjang](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/02_Pengukuran/02_satuan_panjang.webp)

## Inti Materi
Satuan panjang dipakai untuk mengukur jarak, tinggi, atau lebar suatu benda. Satuan standar internasionalnya adalah **meter (m)**.

Urutan tangga dari terbesar ke terkecil:
`km → hm → dam → m → dm → cm → mm`

## Aturan Tangga
- **Turun 1 tangga:** dikali **10** (`×10`)
- **Naik 1 tangga:** dibagi **10** (`÷10`)

## Contoh Soal
1. **3 km = ... m**
   Turun 3 tangga (`km → hm → dam → m`): `3 × 10 × 10 × 10 = 3.000 m`.
2. **250 cm = ... m**
   Naik 2 tangga (`cm → dm → m`): `250 ÷ 100 = 2,5 m`.

> **Tips Dazi:** Jembatan keledai urutan tangga: **K**ucing **H**itam **Da**lam **M**obil **D**esi **C**antik **M**ondar-mandir!', '- **Turun 1 tangga:** dikali **10** (`×10`)', '- **Turun 1 tangga:** dikali **10** (`×10`)', 'Satuan panjang dipakai untuk mengukur jarak, tinggi, atau lebar suatu benda. Satuan standar internasionalnya adalah **meter (m)**.', '**Tips Dazi:** Jembatan keledai urutan tangga: **K**ucing **H**itam **Da**lam **M**obil **D**esi **C**antik **M**ondar-mandir!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/02_Pengukuran/02_satuan_panjang.webp', 'SMP', 'Pengukuran', 12, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-003', 'course-math', 'Satuan Luas', 'SMP • Pengukuran', 'text', '# Satuan Luas

![Satuan Luas](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/02_Pengukuran/03_satuan_luas.webp)

## Inti Materi
Satuan luas mengukur **permukaan datar** (pangkat 2 / persegi), seperti luas lantai, kertas, atau lapangan.

Urutan tangga:
`km² → hm² → dam² → m² → dm² → cm² → mm²`

## Aturan Tangga
Karena pangkat **2** (dua dimensi: panjang × lebar), setiap pindah 1 tangga nilainya nolnya **2**:
- **Turun 1 tangga:** dikali **100** (`×100`)
- **Naik 1 tangga:** dibagi **100** (`÷100`)

Catatan khusus tanah/sawah:
- `1 hm² = 1 hektare (ha)`
- `1 dam² = 1 are`

## Contoh Soal
1. **2 m² = ... cm²**
   Turun 2 tangga (`m² → dm² → cm²`): `2 × 100 × 100 = 20.000 cm²`.
2. **50.000 cm² = ... m²**
   Naik 2 tangga: `50.000 ÷ 10.000 = 5 m²`.

> **Tips Dazi:** Lihat pangkatnya! Pangkat **2** berarti setiap satu tangga nolnya ditambah/dikurang **2** (`100`).', 'Karena pangkat **2** (dua dimensi: panjang × lebar), setiap pindah 1 tangga nilainya nolnya **2**:', 'Karena pangkat **2** (dua dimensi: panjang × lebar), setiap pindah 1 tangga nilainya nolnya **2**:', 'Satuan luas mengukur **permukaan datar** (pangkat 2 / persegi), seperti luas lantai, kertas, atau lapangan.', '**Tips Dazi:** Lihat pangkatnya! Pangkat **2** berarti setiap satu tangga nolnya ditambah/dikurang **2** (`100`).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/02_Pengukuran/03_satuan_luas.webp', 'SMP', 'Pengukuran', 13, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-004', 'course-math', 'Satuan Volume', 'SMP • Pengukuran', 'text', '# Satuan Volume

![Satuan Volume](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/02_Pengukuran/04_satuan_volume.webp)

## Inti Materi
Satuan volume mengukur **isi atau ruang** di dalam bangun 3 dimensi (pangkat 3 / kubik), seperti isi botol, akuarium, atau bak mandi.

Urutan tangga kubik:
`km³ → hm³ → dam³ → m³ → dm³ → cm³ → mm³`

## Aturan Tangga & Hubungan dengan Liter
- **Turun 1 tangga:** dikali **1.000** (`×1.000`)
- **Naik 1 tangga:** dibagi **1.000** (`÷1.000`)

Wajib ingat hubungan kubik dan liter:
- **1 dm³ = 1 Liter (L)**
- **1 cm³ = 1 mililiter (mL) = 1 cc**
- **1 m³ = 1.000 Liter**

## Contoh Soal
Sebuah akuarium berisi **0,5 m³** air. Berapa liter air tersebut?
- Turun 1 tangga dari `m³` ke `dm³`: `0,5 × 1.000 = 500 dm³`.
- Karena `1 dm³ = 1 L`, maka isinya **500 Liter**.

> **Tips Dazi:** Pangkat **3** artinya setiap satu tangga kali/bagi **1.000** (tiga angka nol)!', '- **Turun 1 tangga:** dikali **1.000** (`×1.000`)', '- **Turun 1 tangga:** dikali **1.000** (`×1.000`)', 'Satuan volume mengukur **isi atau ruang** di dalam bangun 3 dimensi (pangkat 3 / kubik), seperti isi botol, akuarium, atau bak mandi.', '**Tips Dazi:** Pangkat **3** artinya setiap satu tangga kali/bagi **1.000** (tiga angka nol)!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/02_Pengukuran/04_satuan_volume.webp', 'SMP', 'Pengukuran', 14, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-005', 'course-math', 'Konversi Satuan', 'SMP • Pengukuran', 'text', '# Konversi Satuan

![Konversi Satuan](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/02_Pengukuran/05_konversi_satuan.webp)

## Inti Materi
Konversi satuan adalah mengubah satu satuan ukur ke satuan lain tanpa mengubah nilai aslinya. Agar tidak tertukar antara panjang, luas, dan volume, selalu cek **pangkatnya**.

## Perbandingan Cepat
| Besaran | Satuan Dasar | Pangkat | Turun 1 Tangga | Naik 1 Tangga |
| :--- | :--- | :--- | :--- | :--- |
| Panjang | m | 1 | `×10` | `÷10` |
| Luas | m² | 2 | `×100` | `÷100` |
| Volume | m³ | 3 | `×1.000` | `÷1.000` |

## Contoh Soal
Ubah **1,5 m + 50 cm** menjadi **cm**:
- Samakan satuan dulu: `1,5 m = 150 cm`.
- Jumlahkan: `150 cm + 50 cm = 200 cm`.

> **Tips Dazi:** Jangan pernah menjumlahkan atau mengurangkan angka yang satuannya masih berbeda. Samakan dulu!', '', 'Konversi satuan adalah mengubah satu satuan ukur ke satuan lain tanpa mengubah nilai aslinya. Agar tidak tertukar antara panjang, luas, dan volume, selalu cek **pangkatnya**.', 'Konversi satuan adalah mengubah satu satuan ukur ke satuan lain tanpa mengubah nilai aslinya. Agar tidak tertukar antara panjang, luas, dan volume, selalu cek **pangkatnya**.', '**Tips Dazi:** Jangan pernah menjumlahkan atau mengurangkan angka yang satuannya masih berbeda. Samakan dulu!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/02_Pengukuran/05_konversi_satuan.webp', 'SMP', 'Pengukuran', 15, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-006', 'course-math', 'Skala dan Peta', 'SMP • Pengukuran', 'text', '# Skala dan Peta

![Skala dan Peta](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/02_Pengukuran/06_skala_dan_peta.webp)

## Inti Materi
**Skala** menunjukkan perbandingan antara **jarak pada peta (JP)** dengan **jarak sebenarnya (JS)** di dunia nyata.

Misalnya skala `1 : 100.000` artinya **1 cm di peta** mewakili **100.000 cm (1 km) sebenarnya**.

## Rumus Penting
- **Skala = JP ÷ JS** *(samakan satuannya ke cm dulu)*
- **JP = Skala × JS**
- **JS = JP ÷ Skala**

## Contoh Soal
Jarak Kota A ke Kota B di peta adalah **5 cm** dengan skala **1 : 2.000.000**. Berapa km jarak sebenarnya?
- `JS = 5 × 2.000.000 = 10.000.000 cm`
- Ubah cm ke km (naik 5 tangga, `÷100.000`): **`100 km`**.

> **Tips Dazi:** Saat menghitung skala, ubah dulu jarak sebenarnya (km/m) menjadi **cm** supaya satuannya sama!', '- **Skala = JP ÷ JS** *(samakan satuannya ke cm dulu)*', '- **Skala = JP ÷ JS** *(samakan satuannya ke cm dulu)*', '**Skala** menunjukkan perbandingan antara **jarak pada peta (JP)** dengan **jarak sebenarnya (JS)** di dunia nyata.', '**Tips Dazi:** Saat menghitung skala, ubah dulu jarak sebenarnya (km/m) menjadi **cm** supaya satuannya sama!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/02_Pengukuran/06_skala_dan_peta.webp', 'SMP', 'Pengukuran', 16, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-007', 'course-math', 'Waktu dan Kecepatan', 'SMP • Pengukuran', 'text', '# Waktu dan Kecepatan

![Waktu dan Kecepatan](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/02_Pengukuran/07_waktu_dan_kecepatan.webp)

## Inti Materi
Hubungan antara **Jarak (J)**, **Kecepatan (K)**, dan **Waktu (W)** mudah dihafal pakai **Segitiga J-K-W** (J di atas, K dan W di bawah). Tutup huruf yang ingin dicari!

## Rumus Segitiga J-K-W
- **J = K × W** *(mencari Jarak)*
- **K = J ÷ W** *(mencari Kecepatan)*
- **W = J ÷ K** *(mencari Waktu)*

Konversi waktu dasar:
- `1 jam = 60 menit`
- `1 menit = 60 detik`
- `1 jam = 3.600 detik`

## Contoh Soal
Sebuah mobil melaju dengan kecepatan **60 km/jam** selama **2 jam 30 menit**. Berapa jarak yang ditempuh?
- Ubah waktu ke jam: `2 jam 30 menit = 2,5 jam`.
- `J = K × W = 60 × 2,5 = 150 km`.

> **Tips Dazi:** Cek kesesuaian satuan! Jika kecepatan pakai **km/jam**, maka jarak harus **km** dan waktu harus **jam**.', '- **J = K × W** *(mencari Jarak)*', '- **J = K × W** *(mencari Jarak)*', 'Hubungan antara **Jarak (J)**, **Kecepatan (K)**, dan **Waktu (W)** mudah dihafal pakai **Segitiga J-K-W** (J di atas, K dan W di bawah). Tutup huruf yang ingin dicari!', '**Tips Dazi:** Cek kesesuaian satuan! Jika kecepatan pakai **km/jam**, maka jarak harus **km** dan waktu harus **jam**.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/02_Pengukuran/07_waktu_dan_kecepatan.webp', 'SMP', 'Pengukuran', 17, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-008', 'course-math', 'Massa dan Berat dalam Konteks Pengukuran', 'SMP • Pengukuran', 'text', '# Massa dan Berat dalam Konteks Pengukuran

![Massa dan Berat](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/02_Pengukuran/08_massa_dan_berat.webp)

## Inti Materi
Dalam keseharian kita sering bilang "berat", padahal dalam Matematika & IPA keduanya berbeda:
- **Massa (kg, gram):** banyaknya isi materi pada benda. **Nilainya selalu tetap** di Bumi maupun di Bulan. Diukur dengan **neraca/timbangan**.
- **Berat (Newton / N):** gaya tarik gravitasi pada benda. Nilainya **bisa berubah** jika gravitasinya berbeda. Diukur dengan **neraca pegas**.

## Tangga & Konversi Satuan Massa
`kg → hg (ons) → dag → g → dg → cg → mg`
- Turun 1 tangga: `×10`
- Naik 1 tangga: `÷10`
- **1 ton = 1.000 kg**
- **1 kuintal = 100 kg**
- **1 kg = 10 ons (hg)**

## Contoh Soal
Ibu membeli **2 ton** beras dan **3 kuintal** gula. Berapa kg total belanjaan?
- `2 ton = 2 × 1.000 = 2.000 kg`
- `3 kuintal = 3 × 100 = 300 kg`
- Total = **`2.300 kg`**.

> **Tips Dazi:** Ingat, di Indonesia **1 ons = 1 hg = 100 gram**!', '', 'Dalam keseharian kita sering bilang "berat", padahal dalam Matematika & IPA keduanya berbeda:', 'Dalam keseharian kita sering bilang "berat", padahal dalam Matematika & IPA keduanya berbeda:', '**Tips Dazi:** Ingat, di Indonesia **1 ons = 1 hg = 100 gram**!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/02_Pengukuran/08_massa_dan_berat.webp', 'SMP', 'Pengukuran', 18, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-009', 'course-math', 'Volume Kubus dan Balok', 'SMP • Geometri dan Bangun Ruang', 'text', '# Volume Kubus dan Balok

![Volume Kubus dan Balok](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/01_volume_kubus_dan_balok.webp)

## Inti Materi
Volume menunjukkan **seberapa besar isi atau ruang** yang bisa ditampung oleh bangun 3 dimensi.

- **Kubus:** semua rusuknya sama panjang (`s`).
  - Rumus: **`V = s³ = s × s × s`**
- **Balok:** punya panjang (`p`), lebar (`l`), dan tinggi (`t`).
  - Rumus: **`V = p × l × t`**

## Contoh Soal
1. Sebuah kubus memiliki rusuk **4 cm**. Berapa volumenya?
   `V = 4 × 4 × 4 = 64 cm³`.
2. Sebuah balok berukuran panjang **6 cm**, lebar **3 cm**, dan tinggi **4 cm**. Berapa volumenya?
   `V = 6 × 3 × 4 = 72 cm³`.

> **Tips Dazi:** Jangan lupa satuan volume selalu berpangkat tiga (misalnya `cm³`, `m³`, atau `liter`).', '', 'Volume menunjukkan **seberapa besar isi atau ruang** yang bisa ditampung oleh bangun 3 dimensi.', 'Volume menunjukkan **seberapa besar isi atau ruang** yang bisa ditampung oleh bangun 3 dimensi.', '**Tips Dazi:** Jangan lupa satuan volume selalu berpangkat tiga (misalnya `cm³`, `m³`, atau `liter`).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/01_volume_kubus_dan_balok.webp', 'SMP', 'Geometri dan Bangun Ruang', 19, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-010', 'course-math', 'Prisma dan Limas', 'SMP • Geometri dan Bangun Ruang', 'text', '# Prisma dan Limas

![Prisma dan Limas](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/02_prisma_dan_limas.webp)

## Inti Materi
Cara paling mudah membedakan prisma dan limas adalah melihat **bentuk atasnya**:
- **Prisma:** alas dan tutupnya **sama bentuk dan ukuran** (seperti tenda segitiga atau kotak).
  - Rumus volume: **`V = Luas Alas × t`**
- **Limas:** bagian atasnya **meruncing ke satu titik puncak** (seperti piramida).
  - Rumus volume: **`V = ⅓ × Luas Alas × t`**

*(Catatan: `t` adalah tinggi bangun tegak lurus dari alas ke tutup atau titik puncak.)*

## Contoh Soal
Sebuah limas segiempat memiliki luas alas **36 cm²** dan tinggi **10 cm**. Berapa volumenya?
- `V = ⅓ × 36 × 10 = 12 × 10 = 120 cm³`.

> **Tips Dazi:** Bangun yang punya **titik puncak runcing** (limas atau kerucut) selalu memakai faktor **`⅓`**!', '', 'Cara paling mudah membedakan prisma dan limas adalah melihat **bentuk atasnya**:', 'Cara paling mudah membedakan prisma dan limas adalah melihat **bentuk atasnya**:', '**Tips Dazi:** Bangun yang punya **titik puncak runcing** (limas atau kerucut) selalu memakai faktor **`⅓`**!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/02_prisma_dan_limas.webp', 'SMP', 'Geometri dan Bangun Ruang', 20, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-011', 'course-math', 'Jaring-jaring Bangun Ruang', 'SMP • Geometri dan Bangun Ruang', 'text', '# Jaring-jaring Bangun Ruang

![Jaring-jaring Bangun Ruang](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/03_jaring_jaring_bangun_ruang.webp)

## Inti Materi
**Jaring-jaring** adalah bentuk **bentangan datar** yang terbentuk jika sebuah bangun ruang dibuka pada rusuk-rusuknya tanpa memutus sisi-sisinya.

- **Jaring-jaring kubus:** terdiri dari **6 persegi** yang sama besar (kongruen). Saat dilipat mengikuti garis putus-putus, akan kembali menjadi kubus utuh.
- **Jaring-jaring balok:** terdiri dari **6 persegi panjang**, yaitu **3 pasang sisi berhadapan** yang sama besar dan sejajar.

## Contoh Penerapan
Menghitung jumlah kertas kado yang dibutuhkan untuk membungkus sebuah kotak kardus jauh lebih mudah jika kamu membayangkannya sebagai jaring-jaring!

> **Tips Dazi:** Pada jaring-jaring balok, beri warna yang sama untuk **pasangan sisi yang berhadapan** supaya tidak bingung saat melipat.', '', '**Jaring-jaring** adalah bentuk **bentangan datar** yang terbentuk jika sebuah bangun ruang dibuka pada rusuk-rusuknya tanpa memutus sisi-sisinya.', '**Jaring-jaring** adalah bentuk **bentangan datar** yang terbentuk jika sebuah bangun ruang dibuka pada rusuk-rusuknya tanpa memutus sisi-sisinya.', '**Tips Dazi:** Pada jaring-jaring balok, beri warna yang sama untuk **pasangan sisi yang berhadapan** supaya tidak bingung saat melipat.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/03_jaring_jaring_bangun_ruang.webp', 'SMP', 'Geometri dan Bangun Ruang', 21, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-012', 'course-math', 'Transformasi Geometri', 'SMP • Geometri dan Bangun Ruang', 'text', '# Transformasi Geometri

![Transformasi Geometri](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/04_transformasi_geometri.webp)

## Inti Materi
Transformasi geometri adalah **perubahan posisi atau ukuran** suatu titik atau bangun di bidang koordinat. Ada **4 jenis utama**:

1. **Translasi (Geser):** memindahkan bangun ke arah dan jarak tertentu. Bentuk dan ukuran **tetap**.
2. **Refleksi (Cermin):** memantulkan bangun terhadap garis cermin. Jarak titik asal ke cermin = jarak bayangan ke cermin.
3. **Rotasi (Putar):** memutar bangun terhadap titik pusat (misalnya `O(0,0)`) sebesar sudut tertentu (misalnya `90°`). Bentuk dan ukuran **tetap**.
4. **Dilatasi (Skala):** memperbesar atau memperkecil bangun dengan faktor skala `k`. Bentuk tetap sama, **ukuran berubah**.

> **Tips Dazi:** Hafalkan kata kuncinya: **Translasi = Geser**, **Refleksi = Cermin**, **Rotasi = Putar**, **Dilatasi = Ukuran (Skala)**.', '', 'Transformasi geometri adalah **perubahan posisi atau ukuran** suatu titik atau bangun di bidang koordinat. Ada **4 jenis utama**:', 'Transformasi geometri adalah **perubahan posisi atau ukuran** suatu titik atau bangun di bidang koordinat. Ada **4 jenis utama**:', '**Tips Dazi:** Hafalkan kata kuncinya: **Translasi = Geser**, **Refleksi = Cermin**, **Rotasi = Putar**, **Dilatasi = Ukuran (Skala)**.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/04_transformasi_geometri.webp', 'SMP', 'Geometri dan Bangun Ruang', 22, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-013', 'course-math', 'Perbandingan Panjang, Luas, dan Volume', 'SMP • Geometri dan Bangun Ruang', 'text', '# Perbandingan Panjang, Luas, dan Volume

![Perbandingan Panjang, Luas, dan Volume](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_01_perbandingan_panjang_luas_volume.webp)

## Inti Materi
Jika semua sisi bangun diperbesar atau diperkecil dengan **faktor skala `k`**:
- **Panjang (1D):** berubah menjadi **`k`** kali semula.
- **Luas (2D):** berubah menjadi **`k²`** kali semula.
- **Volume (3D):** berubah menjadi **`k³`** kali semula.

## Contoh (k = 2)
- Panjang semula 1 → menjadi **2** (`2¹`).
- Luas semula 1 → menjadi **4** (`2²`).
- Volume semula 1 → menjadi **8** (`2³`).

> **Tips Dazi:** Lihat dimensinya: 1D → `k`, 2D → `k²`, 3D → `k³`!', '', 'Jika semua sisi bangun diperbesar atau diperkecil dengan **faktor skala `k`**:', 'Jika semua sisi bangun diperbesar atau diperkecil dengan **faktor skala `k`**:', '**Tips Dazi:** Lihat dimensinya: 1D → `k`, 2D → `k²`, 3D → `k³`!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_01_perbandingan_panjang_luas_volume.webp', 'SMP', 'Geometri dan Bangun Ruang', 23, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-014', 'course-math', 'Teorema Pythagoras Lanjutan', 'SMP • Geometri dan Bangun Ruang', 'text', '# Teorema Pythagoras Lanjutan

![Teorema Pythagoras Lanjutan](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_02_teorema_pythagoras_lanjutan.webp)

## Inti Materi
Pada setiap **segitiga siku-siku**, kuadrat sisi miring (hipotenusa `c`) sama dengan jumlah kuadrat dua sisi penyikunya (`a` dan `b`):
**`a² + b² = c²`**

## Tripel Pythagoras Populer
Pasangan bilangan bulat yang selalu membentuk segitiga siku-siku:
- `3 - 4 - 5` (dan kelipatannya: `6 - 8 - 10`, `9 - 12 - 15`)
- `5 - 12 - 13`
- `8 - 15 - 17`
- `7 - 24 - 25`

> **Tips Dazi:** Sisi miring `c` selalu sisi **terpanjang** dan berada tepat **di depan sudut 90°**!', '', 'Pada setiap **segitiga siku-siku**, kuadrat sisi miring (hipotenusa `c`) sama dengan jumlah kuadrat dua sisi penyikunya (`a` dan `b`):', 'Pada setiap **segitiga siku-siku**, kuadrat sisi miring (hipotenusa `c`) sama dengan jumlah kuadrat dua sisi penyikunya (`a` dan `b`):', '**Tips Dazi:** Sisi miring `c` selalu sisi **terpanjang** dan berada tepat **di depan sudut 90°**!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_02_teorema_pythagoras_lanjutan.webp', 'SMP', 'Geometri dan Bangun Ruang', 24, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-015', 'course-math', 'Teorema Thales', 'SMP • Geometri dan Bangun Ruang', 'text', '# Teorema Thales

![Teorema Thales](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_03_teorema_thales.webp)

## Inti Materi
Jika pada segitiga `ABC` terdapat garis `DE` yang **sejajar dengan alas `BC`**, maka garis itu memotong sisi lainnya secara **sebanding**:
**`AD ÷ DB = AE ÷ EC`**

## Contoh
Jika `AD = 4 cm`, `DB = 2 cm`, dan `AE = 6 cm`, maka:
`4 / 2 = 6 / EC` → `2 = 6 / EC` → **`EC = 3 cm`**.

> **Tips Dazi:** Selalu cek tanda panah sejajar (`DE // BC`) sebelum memakai perbandingan Thales!', '', 'Jika pada segitiga `ABC` terdapat garis `DE` yang **sejajar dengan alas `BC`**, maka garis itu memotong sisi lainnya secara **sebanding**:', 'Jika pada segitiga `ABC` terdapat garis `DE` yang **sejajar dengan alas `BC`**, maka garis itu memotong sisi lainnya secara **sebanding**:', '**Tips Dazi:** Selalu cek tanda panah sejajar (`DE // BC`) sebelum memakai perbandingan Thales!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_03_teorema_thales.webp', 'SMP', 'Geometri dan Bangun Ruang', 25, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-016', 'course-math', 'Lingkaran dan Unsur-unsurnya', 'SMP • Geometri dan Bangun Ruang', 'text', '# Lingkaran dan Unsur-unsurnya

![Unsur-unsur Lingkaran](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_04_lingkaran.webp)

## Unsur Penting
- **Jari-jari (`r`):** jarak dari titik pusat ke tepi lingkaran.
- **Diameter (`d`):** garis lurus melalui titik pusat (`d = 2r`).
- **Tali busur:** ruas garis yang menghubungkan dua titik di tepi lingkaran.
- **Busur:** lengkungan pada tepi lingkaran.
- **Juring:** daerah irisan pizza yang dibatasi dua jari-jari dan satu busur.
- **Tembereng:** daerah yang dibatasi tali busur dan busur.

## Rumus Dasar
- Keliling: **`K = 2πr`** (atau `πd`)
- Luas: **`L = πr²`**

> **Tips Dazi:** Pakai **`π = 22/7`** kalau `r` kelipatan 7, dan **`π = 3,14`** untuk lainnya!', '- Keliling: **`K = 2πr`** (atau `πd`)', '- Keliling: **`K = 2πr`** (atau `πd`)', '', '**Tips Dazi:** Pakai **`π = 22/7`** kalau `r` kelipatan 7, dan **`π = 3,14`** untuk lainnya!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_04_lingkaran.webp', 'SMP', 'Geometri dan Bangun Ruang', 26, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-017', 'course-math', 'Sudut Pusat dan Sudut Keliling', 'SMP • Geometri dan Bangun Ruang', 'text', '# Sudut Pusat dan Sudut Keliling

![Sudut Pusat dan Sudut Keliling](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_05_sudut_pusat_dan_sudut_keliling.webp)

## Inti Materi
Jika **sudut pusat** (`∠AOB`) dan **sudut keliling** (`∠ACB`) menghadap **busur yang sama**:
- **`Sudut Pusat = 2 × Sudut Keliling`**
- **`Sudut Keliling = ½ × Sudut Pusat`**

## Contoh
Jika `∠ACB = 40°`, maka `∠AOB = 2 × 40° = 80°`.

> **Tips Dazi:** Pastikan kedua sudut sama-sama membuka ke arah **busur AB yang sama**!', '', 'Jika **sudut pusat** (`∠AOB`) dan **sudut keliling** (`∠ACB`) menghadap **busur yang sama**:', 'Jika **sudut pusat** (`∠AOB`) dan **sudut keliling** (`∠ACB`) menghadap **busur yang sama**:', '**Tips Dazi:** Pastikan kedua sudut sama-sama membuka ke arah **busur AB yang sama**!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_05_sudut_pusat_dan_sudut_keliling.webp', 'SMP', 'Geometri dan Bangun Ruang', 27, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-018', 'course-math', 'Panjang Busur Lingkaran', 'SMP • Geometri dan Bangun Ruang', 'text', '# Panjang Busur Lingkaran

![Panjang Busur Lingkaran](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_06_panjang_busur.webp)

## Inti Materi
**Panjang busur** adalah sebagian dari **keliling lingkaran**, sebanding dengan besar sudut pusatnya (`α`):

**`Panjang Busur = (α ÷ 360°) × 2πr`**

## Contoh Soal
Diketahui `α = 60°` dan `r = 7 cm`:
`(60° ÷ 360°) × 2 × (22/7) × 7 = 1/6 × 44 ≈ 7,33 cm`.

> **Tips Dazi:** Busur = pinggir/lengkung → selalu pakai rumus **Keliling (`2πr`)**!', '', '**Panjang busur** adalah sebagian dari **keliling lingkaran**, sebanding dengan besar sudut pusatnya (`α`):', '**Panjang busur** adalah sebagian dari **keliling lingkaran**, sebanding dengan besar sudut pusatnya (`α`):', '**Tips Dazi:** Busur = pinggir/lengkung → selalu pakai rumus **Keliling (`2πr`)**!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_06_panjang_busur.webp', 'SMP', 'Geometri dan Bangun Ruang', 28, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-019', 'course-math', 'Luas Juring Lingkaran', 'SMP • Geometri dan Bangun Ruang', 'text', '# Luas Juring Lingkaran

![Luas Juring Lingkaran](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_07_luas_juring.webp)

## Inti Materi
**Luas juring** adalah sebagian dari **luas lingkaran** (seperti luas satu potong pizza):

**`Luas Juring = (α ÷ 360°) × πr²`**

## Contoh Soal
Jika `α = 90°` (seperempat lingkaran) dan `r = 7 cm`:
`(90° ÷ 360°) × (22/7) × 7 × 7 = ¼ × 154 = 38,5 cm²`.

> **Tips Dazi:** Juring = daerah/isi potongan → selalu pakai rumus **Luas (`πr²`)**!', '', '**Luas juring** adalah sebagian dari **luas lingkaran** (seperti luas satu potong pizza):', '**Luas juring** adalah sebagian dari **luas lingkaran** (seperti luas satu potong pizza):', '**Tips Dazi:** Juring = daerah/isi potongan → selalu pakai rumus **Luas (`πr²`)**!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_07_luas_juring.webp', 'SMP', 'Geometri dan Bangun Ruang', 29, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-020', 'course-math', 'Garis Singgung Lingkaran', 'SMP • Geometri dan Bangun Ruang', 'text', '# Garis Singgung Lingkaran

![Garis Singgung Lingkaran](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_08_garis_singgung_lingkaran.webp)

## Inti Materi
Garis singgung hanya menyentuh lingkaran di **satu titik** dan selalu **tegak lurus (90°)** terhadap jari-jari di titik singgung tersebut.

Karena membentuk segitiga siku-siku `OAB`, kita pakai Pythagoras:
**`AB = √(OB² − r²)`**

## Contoh
Jika jarak pusat ke titik luar `OB = 10 cm` dan `r = 6 cm`:
`AB = √(10² − 6²) = √(100 − 36) = √64 = 8 cm`.

> **Tips Dazi:** Ingat sudut 90° selalu berada di **titik singgung**, jadi sisi miringnya adalah `OB`!', '', 'Garis singgung hanya menyentuh lingkaran di **satu titik** dan selalu **tegak lurus (90°)** terhadap jari-jari di titik singgung tersebut.', 'Garis singgung hanya menyentuh lingkaran di **satu titik** dan selalu **tegak lurus (90°)** terhadap jari-jari di titik singgung tersebut.', '**Tips Dazi:** Ingat sudut 90° selalu berada di **titik singgung**, jadi sisi miringnya adalah `OB`!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_08_garis_singgung_lingkaran.webp', 'SMP', 'Geometri dan Bangun Ruang', 30, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-021', 'course-math', 'Teorema-teorema Lingkaran', 'SMP • Geometri dan Bangun Ruang', 'text', '# Teorema-teorema Lingkaran

![Teorema-teorema Lingkaran](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_09_teorema_lingkaran.webp)

## 3 Teorema Wajib Hafal
1. **Sudut menghadap diameter = `90°`:** setiap segitiga di dalam setengah lingkaran selalu siku-siku.
2. **Sudut keliling menghadap busur sama:** besarnya **sama persis** (`∠ACB = ∠ADB`).
3. **Segi empat tali busur:** jumlah dua sudut yang **saling berhadapan** selalu **`180°`** (`∠A + ∠C = 180°`).

> **Tips Dazi:** Sebelum menghitung panjang sudut yang rumit, cek dulu apakah ada diameter atau segi empat tali busur!', '', '', '', '**Tips Dazi:** Sebelum menghitung panjang sudut yang rumit, cek dulu apakah ada diameter atau segi empat tali busur!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_09_teorema_lingkaran.webp', 'SMP', 'Geometri dan Bangun Ruang', 31, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-022', 'course-math', 'Teorema Geometri dan Pembuktian', 'SMP • Geometri dan Bangun Ruang', 'text', '# Teorema Geometri dan Pembuktian

![Teorema Geometri dan Pembuktian](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_10_teorema_geometri_pembuktian.webp)

## Alur Pembuktian Deduktif (4 Tahap)
1. **Diketahui (Premis):** fakta awal yang diberikan soal.
2. **Dibuktikan (Tujuan):** pernyataan yang ingin ditunjukkan kebenarannya.
3. **Langkah Logika:** menghubungkan fakta memakai definisi, sifat, atau teorema (contoh: sudut berseberangan dalam pada garis sejajar).
4. **Kesimpulan (Terbukti ✓):** pernyataan akhir yang sah.

> **Tips Dazi:** Pembuktian bukan menebak dari gambar — setiap langkah harus punya **alasan matematis**!', '', '', '', '**Tips Dazi:** Pembuktian bukan menebak dari gambar — setiap langkah harus punya **alasan matematis**!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_10_teorema_geometri_pembuktian.webp', 'SMP', 'Geometri dan Bangun Ruang', 32, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-023', 'course-math', 'Bangun Ruang Sisi Lengkung', 'SMP • Geometri dan Bangun Ruang', 'text', '# Bangun Ruang Sisi Lengkung

![Bangun Ruang Sisi Lengkung](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_11_bangun_ruang_sisi_lengkung.webp)

## 3 Bangun Utama
1. **Tabung:** alas & tutup berupa lingkaran sama besar, 1 sisi selimut lengkung.
2. **Kerucut:** alas lingkaran, puncak runcing, 1 selimut lengkung (membentuk juring bila dibuka).
3. **Bola:** hanya 1 sisi lengkung penuh, tanpa alas, tutup, maupun rusuk.

> **Tips Dazi:** Ketiga bangun ini semuanya memakai konstanta **`π` (`22/7` atau `3,14`)** karena punya unsur lingkaran!', '', '', '', '**Tips Dazi:** Ketiga bangun ini semuanya memakai konstanta **`π` (`22/7` atau `3,14`)** karena punya unsur lingkaran!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_11_bangun_ruang_sisi_lengkung.webp', 'SMP', 'Geometri dan Bangun Ruang', 33, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-024', 'course-math', 'Tabung (Silinder)', 'SMP • Geometri dan Bangun Ruang', 'text', '# Tabung (Silinder)

![Tabung](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_12_tabung.webp)

## Rumus Penting
- **Volume:** **`V = πr²t`** *(luas alas × tinggi)*
- **Luas selimut:** **`2πrt`** *(persegi panjang saat dibuka)*
- **Luas permukaan lengkap:** **`L = 2πr(r + t)`**

## Contoh Soal
Tabung berjari-jari `r = 7 cm` dan tinggi `t = 10 cm`:
- `V = (22/7) × 7 × 7 × 10 = 1.540 cm³`.

> **Tips Dazi:** Jika tabung **tanpa tutup**, luas permukaannya hanya **`πr² + 2πrt`** (alasnya cuma 1)!', '- **Volume:** **`V = πr²t`** *(luas alas × tinggi)*', '- **Volume:** **`V = πr²t`** *(luas alas × tinggi)*', '', '**Tips Dazi:** Jika tabung **tanpa tutup**, luas permukaannya hanya **`πr² + 2πrt`** (alasnya cuma 1)!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_12_tabung.webp', 'SMP', 'Geometri dan Bangun Ruang', 34, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-025', 'course-math', 'Kerucut', 'SMP • Geometri dan Bangun Ruang', 'text', '# Kerucut

![Kerucut](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_13_kerucut.webp)

## Rumus Penting
- **Garis pelukis (`s`):** **`s² = r² + t²`** *(Pythagoras)*
- **Volume:** **`V = ⅓πr²t`**
- **Luas permukaan:** **`L = πr(r + s)`** *(luas alas + luas selimut)*

## Contoh Soal
Jika `r = 3 cm` dan `t = 4 cm`:
- `s = √(3² + 4²) = 5 cm` (tripel Pythagoras!).
- `V = ⅓ × 3,14 × 9 × 4 = 37,68 cm³`.

> **Tips Dazi:** Ingat semua bangun berpuncak runcing (kerucut & limas) memakai faktor **`⅓`** pada volumenya!', '- **Garis pelukis (`s`):** **`s² = r² + t²`** *(Pythagoras)*', '- **Garis pelukis (`s`):** **`s² = r² + t²`** *(Pythagoras)*', '', '**Tips Dazi:** Ingat semua bangun berpuncak runcing (kerucut & limas) memakai faktor **`⅓`** pada volumenya!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_13_kerucut.webp', 'SMP', 'Geometri dan Bangun Ruang', 35, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-026', 'course-math', 'Bola', 'SMP • Geometri dan Bangun Ruang', 'text', '# Bola

![Bola](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_14_bola.webp)

## Rumus Penting
- **Volume bola:** **`V = 4/3 πr³`**
- **Luas permukaan bola penuh:** **`L = 4πr²`**
- **Luas setengah bola padat (pejal):** **`L = 3πr²`** *(kulit luar `2πr²` + lingkaran alas `πr²`)*

## Contoh Soal
Sebuah bola memiliki jari-jari `r = 7 cm`. Luas permukaannya:
`L = 4 × (22/7) × 7 × 7 = 616 cm²`.

> **Tips Dazi:** Bedakan setengah bola **berongga** (`2πr²`) dan setengah bola **padat** (`3πr²`)!', '- **Volume bola:** **`V = 4/3 πr³', '- **Volume bola:** **`V = 4/3 πr³', '', '**Tips Dazi:** Bedakan setengah bola **berongga** (`2πr²`) dan setengah bola **padat** (`3πr²`)!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_14_bola.webp', 'SMP', 'Geometri dan Bangun Ruang', 36, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-027', 'course-math', 'Ringkasan Luas Permukaan & Volume Bangun Ruang', 'SMP • Geometri dan Bangun Ruang', 'text', '# Ringkasan Luas Permukaan & Volume Bangun Ruang

![Ringkasan Volume dan Luas Permukaan](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_15_luas_permukaan_volume_bangun_ruang.webp)

## Tabel Hafalan Cepat
| Bangun Ruang | Volume (`V`) | Luas Permukaan (`L`) |
| :--- | :--- | :--- |
| **Tabung** | `πr²t` | `2πr(r + t)` |
| **Kerucut** | `⅓πr²t` | `πr(r + s)` |
| **Bola** | `4/3 πr³` | `4πr²` |
| **Kubus** | `s³` | `6s²` |
| **Balok** | `p × l × t` | `2(pl + pt + lt)` |

> **Tips Dazi:** Simpan halaman ini sebagai *cheat sheet* sebelum ulangan semester!', '', '', '', '**Tips Dazi:** Simpan halaman ini sebagai *cheat sheet* sebelum ulangan semester!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/03_Geometri_dan_Bangun_Ruang/b3_15_luas_permukaan_volume_bangun_ruang.webp', 'SMP', 'Geometri dan Bangun Ruang', 37, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-028', 'course-math', 'Pengumpulan Data', 'SMP • Statistika dan Peluang', 'text', '# Pengumpulan Data

![Pengumpulan Data](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/09_pengumpulan_data.webp)

## Inti Materi
**Data** adalah informasi nyata (berupa angka atau keterangan) yang kita kumpulkan untuk menjawab suatu pertanyaan atau penelitian.

## 3 Cara Utama Mengumpulkan Data
1. **Wawancara:** bertanya langsung secara lisan kepada narasumber (contoh: bertanya hobi kepada teman sekelas satu per satu).
2. **Angket / Kuesioner:** membagikan daftar pertanyaan tertulis untuk diisi responden (contoh: Google Form survei ekstrakurikuler).
3. **Observasi / Pengamatan:** mengamati dan mencatat langsung objek atau kejadian (contoh: menghitung jumlah kendaraan yang lewat depan sekolah selama 10 menit).

## Contoh Penerapan
Jika kamu ingin tahu warna seragam olahraga favorit dari **150 siswa**, cara paling cepat dan rapi adalah menggunakan **angket / kuesioner**.

> **Tips Dazi:** Data sedikit → wawancara. Data banyak → angket. Peristiwa langsung → observasi!', '', '**Data** adalah informasi nyata (berupa angka atau keterangan) yang kita kumpulkan untuk menjawab suatu pertanyaan atau penelitian.', '**Data** adalah informasi nyata (berupa angka atau keterangan) yang kita kumpulkan untuk menjawab suatu pertanyaan atau penelitian.', '**Tips Dazi:** Data sedikit → wawancara. Data banyak → angket. Peristiwa langsung → observasi!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/09_pengumpulan_data.webp', 'SMP', 'Statistika dan Peluang', 38, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-029', 'course-math', 'Tabel Frekuensi', 'SMP • Statistika dan Peluang', 'text', '# Tabel Frekuensi

![Tabel Frekuensi](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/10_tabel_frekuensi.webp)

## Inti Materi
**Tabel frekuensi** digunakan untuk merapikan data mentah agar mudah dibaca. **Frekuensi** artinya **berapa kali suatu data muncul**.

Komponen tabel:
- **Nilai / Kategori:** jenis data yang dicatat.
- **Turus (tally):** garis hitung per kelompok 5 (`||||` + garis miring) agar tidak salah hitung.
- **Frekuensi:** angka total dari turus.

## Contoh
Dari 16 siswa:
| Nilai Ulangan | Frekuensi |
| :---: | :---: |
| 70 | 4 |
| 80 | 7 |
| 90 | 5 |
| **Total** | **16** |

> **Tips Dazi:** Selalu cek jumlah kolom **Frekuensi** di baris Total — harus sama persis dengan jumlah semua data awal!', '', '**Tabel frekuensi** digunakan untuk merapikan data mentah agar mudah dibaca. **Frekuensi** artinya **berapa kali suatu data muncul**.', '**Tabel frekuensi** digunakan untuk merapikan data mentah agar mudah dibaca. **Frekuensi** artinya **berapa kali suatu data muncul**.', '**Tips Dazi:** Selalu cek jumlah kolom **Frekuensi** di baris Total — harus sama persis dengan jumlah semua data awal!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/10_tabel_frekuensi.webp', 'SMP', 'Statistika dan Peluang', 39, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-030', 'course-math', 'Diagram Batang', 'SMP • Statistika dan Peluang', 'text', '# Diagram Batang

![Diagram Batang](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/11_diagram_batang.webp)

## Inti Materi
**Diagram batang** menampilkan data menggunakan batang-batang persegi panjang (tegak atau mendatar) yang terpisah. Sangat cocok untuk **membandingkan jumlah antar kategori**.

## Bagian Penting
- **Sumbu mendatar (X):** nama kategori (contoh: Membaca, Olahraga, Musik, Menggambar).
- **Sumbu tegak (Y):** nilai / frekuensi (jumlah siswa).
- **Tinggi batang:** mewakili besarnya data.

## Contoh Pembacaan
Pada grafik Hobi Siswa Kelas 7:
- Olahraga = **12 siswa** (paling banyak)
- Menggambar = **6 siswa** (paling sedikit)
- Selisih Olahraga dan Menggambar = `12 - 6 = 6 siswa`.

> **Tips Dazi:** Beri **jarak antar batang** dan pastikan lebar setiap batang sama agar pembaca tidak bingung!', '', '**Diagram batang** menampilkan data menggunakan batang-batang persegi panjang (tegak atau mendatar) yang terpisah. Sangat cocok untuk **membandingkan jumlah antar kategori**.', '**Diagram batang** menampilkan data menggunakan batang-batang persegi panjang (tegak atau mendatar) yang terpisah. Sangat cocok untuk **membandingkan jumlah antar kategori**.', '**Tips Dazi:** Beri **jarak antar batang** dan pastikan lebar setiap batang sama agar pembaca tidak bingung!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/11_diagram_batang.webp', 'SMP', 'Statistika dan Peluang', 40, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-031', 'course-math', 'Diagram Garis', 'SMP • Statistika dan Peluang', 'text', '# Diagram Garis

![Diagram Garis](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/12_diagram_garis.webp)

## Inti Materi
**Diagram garis** menghubungkan titik-titik data dengan garis lurus. Paling cocok untuk melihat **perubahan atau perkembangan dari waktu ke waktu** (misalnya suhu harian, tinggi badan, atau hasil penjualan bulanan).

## Contoh Pembacaan
Pada grafik Perubahan Suhu Harian:
- Senin: 26°C | Selasa: 28°C | Rabu: 27°C | Kamis: 31°C | Jumat: 29°C
- Suhu **tertinggi:** Kamis (31°C)
- Suhu **terendah:** Senin (26°C)
- Kenaikan terbesar terjadi dari **Rabu ke Kamis** (`+4°C`).

> **Tips Dazi:** Garis menanjak = data **naik**. Garis menurun = data **turun**. Garis datar = data **tetap**.', '', '**Diagram garis** menghubungkan titik-titik data dengan garis lurus. Paling cocok untuk melihat **perubahan atau perkembangan dari waktu ke waktu** (misalnya suhu harian, tinggi ba', '**Diagram garis** menghubungkan titik-titik data dengan garis lurus. Paling cocok untuk melihat **perubahan atau perkembangan dari waktu ke waktu** (misalnya suhu harian, tinggi badan, atau hasil penjualan bulanan).', '**Tips Dazi:** Garis menanjak = data **naik**. Garis menurun = data **turun**. Garis datar = data **tetap**.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/12_diagram_garis.webp', 'SMP', 'Statistika dan Peluang', 41, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-032', 'course-math', 'Diagram Lingkaran', 'SMP • Statistika dan Peluang', 'text', '# Diagram Lingkaran

![Diagram Lingkaran](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/13_diagram_lingkaran.webp)

## Inti Materi
**Diagram lingkaran** menunjukkan porsi tiap bagian dibandingkan **total keseluruhan**.
- Dalam persen: **total = 100%**
- Dalam derajat sudut: **total = 360°**

## Rumus Penting
- **Besar Sudut = (Bagian ÷ Total) × 360°**
- **Persentase = (Bagian ÷ Total) × 100%**

## Contoh Soal
Dari 40 siswa, **10 siswa** suka Musik. Berapa persen dan derajat sudut juring Musik?
- Persen: `(10 ÷ 40) × 100% = 25%`
- Sudut: `(10 ÷ 40) × 360° = 90°` (tepat seperempat lingkaran!).

> **Tips Dazi:** Sebelum selesai menggambar, cek apakah semua persen berjumlah **100%** atau semua sudut berjumlah **360°**!', '- **Besar Sudut = (Bagian ÷ Total) × 360°', '- **Besar Sudut = (Bagian ÷ Total) × 360°', '**Diagram lingkaran** menunjukkan porsi tiap bagian dibandingkan **total keseluruhan**.', '**Tips Dazi:** Sebelum selesai menggambar, cek apakah semua persen berjumlah **100%** atau semua sudut berjumlah **360°**!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/13_diagram_lingkaran.webp', 'SMP', 'Statistika dan Peluang', 42, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-033', 'course-math', 'Mean (Rata-rata)', 'SMP • Statistika dan Peluang', 'text', '# Mean (Rata-rata)

![Mean (Rata-rata)](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/14_mean_rata_rata.webp)

## Inti Materi
**Mean** adalah nilai rata-rata jika semua data **dikumpulkan lalu dibagi sama rata** ke setiap data.

## Rumus
`Mean = Jumlah Semua Data ÷ Banyak Data`

## Contoh Soal
Nilai kuis 5 kali milik Dika adalah: **4, 6, 8, 6, 6**. Berapa rata-ratanya?
- Jumlah semua data: `4 + 6 + 8 + 6 + 6 = 30`
- Banyak data: `5`
- Mean = `30 ÷ 5 = 6`.

> **Tips Dazi:** Bayangkan setiap angka sebagai tumpukan balok — mean adalah **tinggi yang sama** jika balok diratakan!', 'Mean = Jumlah Semua Data ÷ Banyak Data', 'Mean = Jumlah Semua Data ÷ Banyak Data', '**Mean** adalah nilai rata-rata jika semua data **dikumpulkan lalu dibagi sama rata** ke setiap data.', '**Tips Dazi:** Bayangkan setiap angka sebagai tumpukan balok — mean adalah **tinggi yang sama** jika balok diratakan!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/14_mean_rata_rata.webp', 'SMP', 'Statistika dan Peluang', 43, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-034', 'course-math', 'Median (Nilai Tengah)', 'SMP • Statistika dan Peluang', 'text', '# Median (Nilai Tengah)

![Median (Nilai Tengah)](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/15_median.webp)

## Inti Materi
**Median** adalah data yang posisinya **tepat di tengah** setelah semua data **diurutkan dari terkecil ke terbesar**.

## Dua Kasus
1. **Jumlah data GANJIL:** ambil 1 angka tepat di tengah.
   Contoh: `5, 6, 7, [8], 9, 9, 10` → Median = **8**.
2. **Jumlah data GENAP:** jumlahkan 2 angka tengah lalu bagi 2.
   Contoh: `5, 6, [7, 9], 10, 12` → Median = `(7 + 9) ÷ 2 = 8`.

> **Tips Dazi:** Kesalahan paling sering adalah lupa mengurutkan data! **Urutkan dulu**, baru cari yang tengah!', '', '**Median** adalah data yang posisinya **tepat di tengah** setelah semua data **diurutkan dari terkecil ke terbesar**.', '**Median** adalah data yang posisinya **tepat di tengah** setelah semua data **diurutkan dari terkecil ke terbesar**.', '**Tips Dazi:** Kesalahan paling sering adalah lupa mengurutkan data! **Urutkan dulu**, baru cari yang tengah!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/15_median.webp', 'SMP', 'Statistika dan Peluang', 44, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-035', 'course-math', 'Modus (Data Terbanyak)', 'SMP • Statistika dan Peluang', 'text', '# Modus (Data Terbanyak)

![Modus (Data Terbanyak)](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/16_modus.webp)

## Inti Materi
**Modus** adalah nilai atau kategori yang **paling sering muncul** (frekuensinya paling tinggi).

Catatan penting:
- Data boleh punya **lebih dari 1 modus** jika sama-sama terbanyak.
- Data bisa **tidak punya modus** jika semua angka muncul sama banyaknya.

## Contoh Soal
Diketahui data nilai: `70, 80, 90, 70, 90, 90, 80`.
- `70` muncul 2 kali
- `80` muncul 2 kali
- `90` muncul **3 kali** (terbanyak!)
Jadi, **Modus = 90**.

> **Tips Dazi:** Bedakan 3M dengan cepat: **Mean** = rata-rata, **Median** = tengah, **Modus** = paling banyak muncul!', '', '**Modus** adalah nilai atau kategori yang **paling sering muncul** (frekuensinya paling tinggi).', '**Modus** adalah nilai atau kategori yang **paling sering muncul** (frekuensinya paling tinggi).', '**Tips Dazi:** Bedakan 3M dengan cepat: **Mean** = rata-rata, **Median** = tengah, **Modus** = paling banyak muncul!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/16_modus.webp', 'SMP', 'Statistika dan Peluang', 45, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-036', 'course-math', 'Pengenalan Peluang', 'SMP • Statistika dan Peluang', 'text', '# Pengenalan Peluang

![Pengenalan Peluang](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/17_pengenalan_peluang.webp)

## Inti Materi
**Peluang** mengukur seberapa besar kemungkinan suatu kejadian akan terjadi. Nilainya selalu berada di antara **0 sampai 1**:
- **0 (Mustahil):** tidak mungkin terjadi (contoh: matahari terbit dari barat besok).
- **0,5 / 50% (Sama mungkin):** kemungkinan terjadi dan tidak terjadi sama besar (contoh: muncul Angka saat lempar 1 koin).
- **1 (Pasti terjadi):** pasti terjadi 100% (contoh: hari Senin diikuti hari Selasa).

## Rumus Dasar
`P(A) = n(A) ÷ n(S)`
- `P(A)` = peluang kejadian A
- `n(A)` = banyaknya hasil yang diinginkan (kejadian A)
- `n(S)` = banyaknya seluruh hasil yang mungkin

## Contoh Soal
Sebuah dadu dilempar sekali. Berapa peluang muncul **mata dadu genap**?
- Ruang sampel `S = {1, 2, 3, 4, 5, 6}` → `n(S) = 6`
- Bilangan genap `A = {2, 4, 6}` → `n(A) = 3`
- `P(A) = 3 ÷ 6 = 1/2 = 0,5`.

> **Tips Dazi:** Kalau jawaban peluangmu lebih dari 1 atau negatif, berarti pasti ada yang salah hitung!', 'P(A) = n(A) ÷ n(S)', 'P(A) = n(A) ÷ n(S)', '**Peluang** mengukur seberapa besar kemungkinan suatu kejadian akan terjadi. Nilainya selalu berada di antara **0 sampai 1**:', '**Tips Dazi:** Kalau jawaban peluangmu lebih dari 1 atau negatif, berarti pasti ada yang salah hitung!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/17_pengenalan_peluang.webp', 'SMP', 'Statistika dan Peluang', 46, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-037', 'course-math', 'Ruang Sampel Sederhana', 'SMP • Statistika dan Peluang', 'text', '# Ruang Sampel Sederhana

![Ruang Sampel Sederhana](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/18_ruang_sampel_sederhana.webp)

## Inti Materi
- **Ruang sampel (S):** himpunan **semua hasil yang mungkin terjadi** dari suatu percobaan.
- **Titik sampel:** setiap anggota di dalam ruang sampel.
- **Banyak ruang sampel — n(S):** jumlah seluruh titik sampel.

## Contoh Percobaan Sederhana
1. **Melempar 1 koin:**
   `S = {A, G}` (A = Angka, G = Gambar) → **`n(S) = 2`**
2. **Melempar 1 dadu:**
   `S = {1, 2, 3, 4, 5, 6}` → **`n(S) = 6`**
3. **Melempar 2 koin sekaligus:**
   `S = {AA, AG, GA, GG}` → **`n(S) = 4`**

> **Tips Dazi:** Tulis ruang sampel pakai kurung kurawal `{ ... }` supaya jelas mana himpunan dan berapa jumlah anggotanya `n(S)`!', '', '- **Ruang sampel (S):** himpunan **semua hasil yang mungkin terjadi** dari suatu percobaan.', '- **Ruang sampel (S):** himpunan **semua hasil yang mungkin terjadi** dari suatu percobaan.', '**Tips Dazi:** Tulis ruang sampel pakai kurung kurawal `{ ... }` supaya jelas mana himpunan dan berapa jumlah anggotanya `n(S)`!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/18_ruang_sampel_sederhana.webp', 'SMP', 'Statistika dan Peluang', 47, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-038', 'course-math', 'Distribusi Frekuensi (Data Berkelompok)', 'SMP • Statistika dan Peluang', 'text', '# Distribusi Frekuensi (Data Berkelompok)

![Distribusi Frekuensi](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b2_05_distribusi_frekuensi.webp)

## Inti Materi
Jika jumlah data sangat banyak, kita mengelompokkannya ke dalam **interval kelas** (rentang yang panjangnya sama).

Komponen penting:
- **Interval nilai:** rentang kelas (contoh: `51 – 60`, `61 – 70`).
- **Titik tengah:** nilai tengah dari interval, dihitung dengan `(batas bawah + batas atas) ÷ 2`.
- **Frekuensi:** banyaknya data yang masuk ke dalam interval tersebut.

## Contoh
Untuk interval `51 – 60`:
- Titik tengah = `(51 + 60) ÷ 2 = 55,5`.
- Jika ada 4 siswa yang mendapat nilai antara 51 sampai 60, maka frekuensinya **4**.

> **Tips Dazi:** Pastikan **panjang setiap interval sama** dan tidak ada nilai yang tumpang tindih atau terlewat!', '', 'Jika jumlah data sangat banyak, kita mengelompokkannya ke dalam **interval kelas** (rentang yang panjangnya sama).', 'Jika jumlah data sangat banyak, kita mengelompokkannya ke dalam **interval kelas** (rentang yang panjangnya sama).', '**Tips Dazi:** Pastikan **panjang setiap interval sama** dan tidak ada nilai yang tumpang tindih atau terlewat!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b2_05_distribusi_frekuensi.webp', 'SMP', 'Statistika dan Peluang', 48, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-039', 'course-math', 'Histogram', 'SMP • Statistika dan Peluang', 'text', '# Histogram

![Histogram](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b2_06_histogram.webp)

## Inti Materi
**Histogram** adalah grafik batang yang menampilkan **data berkelompok** (distribusi frekuensi).

Perbedaan utama dengan diagram batang biasa:
- Pada **diagram batang**, batang-batangnya **diberi jarak** (karena datanya berupa kategori terpisah).
- Pada **histogram**, batang-batangnya **saling menempel tanpa jarak** (karena sumbu X berupa rentang angka yang bersambung).

## Contoh Pembacaan
Pada histogram nilai ulangan dengan tepi kelas `50,5 – 60,5 – 70,5 – 80,5 – 90,5`:
- Frekuensi tertinggi ada di kelas **`70,5 – 80,5`** sebanyak **12 siswa**.
- Total seluruh siswa = `4 + 8 + 12 + 6 = 30 siswa`.

> **Tips Dazi:** Lihat celahnya — **tanpa jarak = histogram**, ada jarak antar batang = diagram batang!', '', '**Histogram** adalah grafik batang yang menampilkan **data berkelompok** (distribusi frekuensi).', '**Histogram** adalah grafik batang yang menampilkan **data berkelompok** (distribusi frekuensi).', '**Tips Dazi:** Lihat celahnya — **tanpa jarak = histogram**, ada jarak antar batang = diagram batang!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b2_06_histogram.webp', 'SMP', 'Statistika dan Peluang', 49, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-040', 'course-math', 'Diagram Batang Ganda', 'SMP • Statistika dan Peluang', 'text', '# Diagram Batang Ganda

![Diagram Batang Ganda](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b2_07_diagram_batang_ganda.webp)

## Inti Materi
**Diagram batang ganda** menempatkan dua (atau lebih) batang berdampingan pada setiap kategori untuk **membandingkan dua kelompok data sekaligus**.

Hal wajib ada:
- **Warna berbeda** untuk tiap kelompok (contoh: biru = Kelas 7A, hijau toska = Kelas 7B).
- **Legenda (keterangan warna)** agar pembaca langsung tahu arti masing-masing batang.

## Contoh Pembacaan
Dari grafik Nilai Rata-rata Kelas 7A vs 7B:
- Pada mapel **MTK**, Kelas 7B (`82`) unggul **4 poin** dari Kelas 7A (`78`).
- Pada mapel **IPA**, Kelas 7A (`84`) unggul **5 poin** dari Kelas 7B (`79`).

> **Tips Dazi:** Selalu cek **legenda** dulu sebelum membaca angka agar tidak tertukar kelompoknya!', '', '**Diagram batang ganda** menempatkan dua (atau lebih) batang berdampingan pada setiap kategori untuk **membandingkan dua kelompok data sekaligus**.', '**Diagram batang ganda** menempatkan dua (atau lebih) batang berdampingan pada setiap kategori untuk **membandingkan dua kelompok data sekaligus**.', '**Tips Dazi:** Selalu cek **legenda** dulu sebelum membaca angka agar tidak tertukar kelompoknya!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b2_07_diagram_batang_ganda.webp', 'SMP', 'Statistika dan Peluang', 50, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-041', 'course-math', 'Box Plot (Diagram Kotak Garis)', 'SMP • Statistika dan Peluang', 'text', '# Box Plot (Diagram Kotak Garis)

![Box Plot](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b2_08_box_plot.webp)

## Inti Materi
**Box Plot** (diagram kotak garis) meringkas penyebaran data dengan menampilkan **5 angka kunci**:
1. **Min:** nilai terkecil.
2. **Q1 (Kuartil Bawah):** batas 25% data pertama (ujung kiri kotak).
3. **Q2 (Median):** nilai tengah 50% (garis tebal di dalam kotak).
4. **Q3 (Kuartil Atas):** batas 75% data (ujung kanan kotak).
5. **Maks:** nilai terbesar.

Garis di luar kiri dan kanan kotak disebut **whisker**. Panjang kotak menunjukkan **`IQR = Q3 − Q1`** (rentang 50% data tengah).

> **Tips Dazi:** Semakin **lebar kotak** di tengah, semakin **beragam (menyebar)** nilai data siswa!', '', '**Box Plot** (diagram kotak garis) meringkas penyebaran data dengan menampilkan **5 angka kunci**:', '**Box Plot** (diagram kotak garis) meringkas penyebaran data dengan menampilkan **5 angka kunci**:', '**Tips Dazi:** Semakin **lebar kotak** di tengah, semakin **beragam (menyebar)** nilai data siswa!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b2_08_box_plot.webp', 'SMP', 'Statistika dan Peluang', 51, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-042', 'course-math', 'Kuartil (Q1, Q2, Q3)', 'SMP • Statistika dan Peluang', 'text', '# Kuartil (Q1, Q2, Q3)

![Kuartil](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b2_09_kuartil.webp)

## Inti Materi
**Kuartil** adalah tiga nilai pemisah yang membagi data terurut menjadi **4 bagian sama besar** (masing-masing **25%**):
- **Q1 (Kuartil Bawah):** nilai tengah dari separuh data bagian kiri.
- **Q2 (Median):** nilai tengah seluruh data.
- **Q3 (Kuartil Atas):** nilai tengah dari separuh data bagian kanan.

## Contoh Soal
Diketahui data sudah terurut: `4, 5, 6, 7, 8, 9, 10`
- Cari **Q2 (tengah)** dulu: **`7`**.
- Separuh kiri: `4, 5, 6` → tengahnya **`Q1 = 5`**.
- Separuh kanan: `8, 9, 10` → tengahnya **`Q3 = 9`**.

> **Tips Dazi:** Wajib **urutkan data dari terkecil ke terbesar** sebelum menentukan Q2, Q1, dan Q3!', '', '**Kuartil** adalah tiga nilai pemisah yang membagi data terurut menjadi **4 bagian sama besar** (masing-masing **25%**):', '**Kuartil** adalah tiga nilai pemisah yang membagi data terurut menjadi **4 bagian sama besar** (masing-masing **25%**):', '**Tips Dazi:** Wajib **urutkan data dari terkecil ke terbesar** sebelum menentukan Q2, Q1, dan Q3!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b2_09_kuartil.webp', 'SMP', 'Statistika dan Peluang', 52, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-043', 'course-math', 'Jangkauan Interkuartil (IQR)', 'SMP • Statistika dan Peluang', 'text', '# Jangkauan Interkuartil (IQR)

![Jangkauan Interkuartil](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b2_10_jangkauan_interkuartil_iqr.webp)

## Inti Materi
- **Jangkauan (Range):** selisih nilai terbesar dan terkecil (`Maks − Min`).
- **Jangkauan Interkuartil (IQR):** selisih antara kuartil atas dan kuartil bawah (**50% data di bagian tengah**).

Rumus:
**`IQR = Q3 − Q1`**

Keunggulan IQR adalah tidak mudah terpengaruh oleh nilai yang terlalu ekstrem (outlier).

## Contoh Soal
Jika `Q1 = 65` dan `Q3 = 85`:
- **`IQR = 85 − 65 = 20`**.

> **Tips Dazi:** Ingat bedanya: Range = ujung ke ujung (`Maks − Min`), IQR = kotak tengah (`Q3 − Q1`).', '', '- **Jangkauan (Range):** selisih nilai terbesar dan terkecil (`Maks − Min`).', '- **Jangkauan (Range):** selisih nilai terbesar dan terkecil (`Maks − Min`).', '**Tips Dazi:** Ingat bedanya: Range = ujung ke ujung (`Maks − Min`), IQR = kotak tengah (`Q3 − Q1`).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b2_10_jangkauan_interkuartil_iqr.webp', 'SMP', 'Statistika dan Peluang', 53, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-044', 'course-math', 'Peluang Teoretis', 'SMP • Statistika dan Peluang', 'text', '# Peluang Teoretis

![Peluang Teoretis](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b2_11_peluang_teoretis.webp)

## Inti Materi
**Peluang teoretis** dihitung menggunakan **penalaran atau teori matematika** tanpa perlu melakukan percobaan berkali-kali.

Rumus:
**`P(A) = n(A) ÷ n(S)`**
- `n(A)` = banyaknya anggota kejadian yang diinginkan.
- `n(S)` = banyaknya seluruh anggota ruang sampel.

## Contoh Soal
Satu dadu bermata 6 dilempar. Berapa peluang teoretis muncul **mata dadu genap**?
- `S = {1, 2, 3, 4, 5, 6}` → `n(S) = 6`
- `A = {2, 4, 6}` → `n(A) = 3`
- **`P(A) = 3/6 = 1/2 = 50%`**.

> **Tips Dazi:** Peluang teoretis menganggap setiap hasil punya kesempatan yang **adil dan sama besar**.', '', '**Peluang teoretis** dihitung menggunakan **penalaran atau teori matematika** tanpa perlu melakukan percobaan berkali-kali.', '**Peluang teoretis** dihitung menggunakan **penalaran atau teori matematika** tanpa perlu melakukan percobaan berkali-kali.', '**Tips Dazi:** Peluang teoretis menganggap setiap hasil punya kesempatan yang **adil dan sama besar**.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b2_11_peluang_teoretis.webp', 'SMP', 'Statistika dan Peluang', 54, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-045', 'course-math', 'Peluang Empiris', 'SMP • Statistika dan Peluang', 'text', '# Peluang Empiris

![Peluang Empiris](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b2_12_peluang_empiris.webp)

## Inti Materi
**Peluang empiris** (frekuensi relatif) diperoleh dari **hasil percobaan nyata** yang benar-benar dilakukan.

Rumus:
**`P_empiris = Frekuensi Kejadian ÷ Total Percobaan`**

## Contoh Soal
Sebuah koin dilempar sebanyak **20 kali**. Muncul **Angka (A) 12 kali** dan **Gambar (G) 8 kali**.
- Peluang empiris Angka: `12 ÷ 20 = 0,60` (60%).
- Peluang empiris Gambar: `8 ÷ 20 = 0,40` (40%).

> **Tips Dazi:** Semakin **sering** percobaan diulang (misalnya 1.000 kali), nilai peluang empiris akan makin mendekati **peluang teoretis**!', '', '**Peluang empiris** (frekuensi relatif) diperoleh dari **hasil percobaan nyata** yang benar-benar dilakukan.', '**Peluang empiris** (frekuensi relatif) diperoleh dari **hasil percobaan nyata** yang benar-benar dilakukan.', '**Tips Dazi:** Semakin **sering** percobaan diulang (misalnya 1.000 kali), nilai peluang empiris akan makin mendekati **peluang teoretis**!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b2_12_peluang_empiris.webp', 'SMP', 'Statistika dan Peluang', 55, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-046', 'course-math', 'Percobaan Acak', 'SMP • Statistika dan Peluang', 'text', '# Percobaan Acak

![Percobaan Acak](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b2_13_percobaan_acak.webp)

## Inti Materi
**Percobaan acak** adalah kegiatan yang **semua kemungkinan hasilnya sudah kita ketahui**, tetapi **hasil pasti di tiap percobaan tidak bisa ditebak sebelumnya**.

## Contoh Sehari-hari
1. **Melempar koin:** kemungkinannya `{Angka, Gambar}`.
2. **Melempar dadu:** kemungkinannya `{1, 2, 3, 4, 5, 6}`.
3. **Memutar spinner 4 warna:** kemungkinannya `{Merah, Kuning, Hijau, Biru}`.

> **Tips Dazi:** Kalau hasilnya sudah pasti sebelum dilakukan (misalnya menjatuhkan bola ke lantai lalu menebak arah jatuh ke bawah), itu **bukan** percobaan acak!', '', '**Percobaan acak** adalah kegiatan yang **semua kemungkinan hasilnya sudah kita ketahui**, tetapi **hasil pasti di tiap percobaan tidak bisa ditebak sebelumnya**.', '**Percobaan acak** adalah kegiatan yang **semua kemungkinan hasilnya sudah kita ketahui**, tetapi **hasil pasti di tiap percobaan tidak bisa ditebak sebelumnya**.', '**Tips Dazi:** Kalau hasilnya sudah pasti sebelum dilakukan (misalnya menjatuhkan bola ke lantai lalu menebak arah jatuh ke bawah), itu **bukan** percobaan acak!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b2_13_percobaan_acak.webp', 'SMP', 'Statistika dan Peluang', 56, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-047', 'course-math', 'Prinsip Pencacahan Dasar (Aturan Perkalian)', 'SMP • Statistika dan Peluang', 'text', '# Prinsip Pencacahan Dasar (Aturan Perkalian)

![Prinsip Pencacahan Dasar](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b2_14_prinsip_pencacahan_dasar.webp)

## Inti Materi
Jika suatu kegiatan pertama dapat dilakukan dengan **`m` cara** dan kegiatan kedua dengan **`n` cara**, maka keduanya dilakukan **bersama-sama** dalam:

**`Total Cara = m × n`**

## Contoh Soal
Raka punya **3 baju** (Biru, Teal, Indigo) dan **2 celana** (Abu-abu, Navy). Berapa banyak pasangan pakaian berbeda yang bisa dipakai?
- Total kombinasi = **`3 × 2 = 6 kombinasi`**.

> **Tips Dazi:** Kata kuncinya **"dan"** (baju **dan** celana sekaligus) → **kalikan (`×`)**!', '', 'Jika suatu kegiatan pertama dapat dilakukan dengan **`m` cara** dan kegiatan kedua dengan **`n` cara**, maka keduanya dilakukan **bersama-sama** dalam:', 'Jika suatu kegiatan pertama dapat dilakukan dengan **`m` cara** dan kegiatan kedua dengan **`n` cara**, maka keduanya dilakukan **bersama-sama** dalam:', '**Tips Dazi:** Kata kuncinya **"dan"** (baju **dan** celana sekaligus) → **kalikan (`×`)**!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b2_14_prinsip_pencacahan_dasar.webp', 'SMP', 'Statistika dan Peluang', 57, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-048', 'course-math', 'Populasi dan Sampel', 'SMP • Statistika dan Peluang', 'text', '# Populasi dan Sampel

![Populasi dan Sampel](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b3_01_populasi_dan_sampel.webp)

## Inti Materi
- **Populasi:** seluruh objek atau orang yang menjadi sasaran penelitian.
- **Sampel:** sebagian kecil dari populasi yang benar-benar diteliti dan diharapkan mewakili keseluruhan.

## Contoh
Seorang peneliti ingin mengetahui rata-rata tinggi badan siswa di sebuah SMP berjumlah 600 siswa.
- **Populasi:** seluruh 600 siswa SMP tersebut.
- **Sampel:** 50 siswa yang dipilih mewakili setiap kelas.

> **Tips Dazi:** Sampel harus **mewakili** populasi (tidak boleh hanya memilih siswa tim basket kalau tujuannya mengukur rata-rata tinggi seluruh sekolah!).', '', '- **Populasi:** seluruh objek atau orang yang menjadi sasaran penelitian.', '- **Populasi:** seluruh objek atau orang yang menjadi sasaran penelitian.', '**Tips Dazi:** Sampel harus **mewakili** populasi (tidak boleh hanya memilih siswa tim basket kalau tujuannya mengukur rata-rata tinggi seluruh sekolah!).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b3_01_populasi_dan_sampel.webp', 'SMP', 'Statistika dan Peluang', 58, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-049', 'course-math', 'Teknik Pengambilan Sampel', 'SMP • Statistika dan Peluang', 'text', '# Teknik Pengambilan Sampel

![Teknik Pengambilan Sampel](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b3_02_teknik_pengambilan_sampel.webp)

## 3 Metode Acak (Probability Sampling)
1. **Acak Sederhana (Random):** setiap anggota punya peluang sama untuk terpilih (seperti undian).
2. **Sistematis:** dipilih berdasarkan pola urutan/interval tetap (contoh: setiap siswa urutan kelipatan 3).
3. **Berstrata (Stratified):** populasi dibagi dulu ke dalam kelompok/tingkatan (Kelas 7, Kelas 8, Kelas 9), lalu diambil perwakilan dari masing-masing kelompok.

> **Tips Dazi:** Kalau populasi punya tingkatan berbeda (misalnya jenjang kelas), pakai **sampling berstrata** supaya adil!', '', '', '', '**Tips Dazi:** Kalau populasi punya tingkatan berbeda (misalnya jenjang kelas), pakai **sampling berstrata** supaya adil!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b3_02_teknik_pengambilan_sampel.webp', 'SMP', 'Statistika dan Peluang', 59, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-050', 'course-math', 'Statistik Deskriptif', 'SMP • Statistika dan Peluang', 'text', '# Statistik Deskriptif

![Statistik Deskriptif](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b3_03_statistik_deskriptif.webp)

## Dua Kelompok Utama
1. **Ukuran Pemusatan** (menggambarkan pusat data):
   - **Mean:** rata-rata semua data.
   - **Median:** nilai tengah data terurut.
   - **Modus:** data paling sering muncul.
2. **Ukuran Penyebaran** (menggambarkan seberapa jauh data menyebar):
   - **Jangkauan (Range):** `Maks − Min`.
   - **Kuartil:** `Q1, Q2, Q3`.
   - **IQR:** `Q3 − Q1`.

> **Tips Dazi:** Jangan hanya lihat rata-rata — selalu cek **penyebarannya** agar gambaran datamu akurat!', '', '', '', '**Tips Dazi:** Jangan hanya lihat rata-rata — selalu cek **penyebarannya** agar gambaran datamu akurat!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b3_03_statistik_deskriptif.webp', 'SMP', 'Statistika dan Peluang', 60, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-051', 'course-math', 'Interpretasi Data', 'SMP • Statistika dan Peluang', 'text', '# Interpretasi Data

![Interpretasi Data](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b3_04_interpretasi_data.webp)

## 3 Langkah Membaca & Memahami Data
1. **Baca Grafik / Tabel:** perhatikan judul, satuan sumbu, dan legenda.
2. **Analisis Pola:** cari nilai tertinggi, terendah, selisih, dan tren naik/turun.
3. **Tarik Kesimpulan Tepat:** ambil keputusan yang didukung oleh angka nyata.

> **Tips Dazi:** Hindari membuat kesimpulan di luar data yang tersedia — selalu rujuk angkanya!', '', '', '', '**Tips Dazi:** Hindari membuat kesimpulan di luar data yang tersedia — selalu rujuk angkanya!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b3_04_interpretasi_data.webp', 'SMP', 'Statistika dan Peluang', 61, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-052', 'course-math', 'Peluang Kejadian Majemuk', 'SMP • Statistika dan Peluang', 'text', '# Peluang Kejadian Majemuk

![Peluang Kejadian Majemuk](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b3_05_peluang_kejadian_majemuk.webp)

## Inti Materi
**Kejadian majemuk** menggabungkan dua atau lebih kejadian sederhana:
- **Kata kunci "ATAU" (`∪`):** untuk kejadian saling lepas → **dijumlahkan**:
  `P(A ∪ B) = P(A) + P(B)`
- **Kata kunci "DAN" (`∩`):** untuk kejadian saling bebas → **dikalikan**:
  `P(A ∩ B) = P(A) × P(B)`

> **Tips Dazi:** Ingat singkat: **"ATAU" → Tambah (`+`)**, **"DAN" → Kali (`×`)**!', '', '**Kejadian majemuk** menggabungkan dua atau lebih kejadian sederhana:', '**Kejadian majemuk** menggabungkan dua atau lebih kejadian sederhana:', '**Tips Dazi:** Ingat singkat: **"ATAU" → Tambah (`+`)**, **"DAN" → Kali (`×`)**!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b3_05_peluang_kejadian_majemuk.webp', 'SMP', 'Statistika dan Peluang', 62, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-053', 'course-math', 'Peluang Kejadian Saling Lepas', 'SMP • Statistika dan Peluang', 'text', '# Peluang Kejadian Saling Lepas

![Peluang Kejadian Saling Lepas](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b3_06_peluang_saling_lepas.webp)

## Inti Materi
Dua kejadian disebut **saling lepas** jika **tidak mungkin terjadi bersamaan** (tidak ada irisan: `A ∩ B = ∅`).

Rumus:
**`P(A ∪ B) = P(A) + P(B)`**

## Contoh Soal
Satu dadu dilempar. Berapa peluang muncul **`1 atau 2`** (A) **atau** **`5 atau 6`** (B)?
- `P(A) = 2/6`, `P(B) = 2/6`
- Karena tidak ada angka yang sama di antara keduanya:
  **`P(A ∪ B) = 2/6 + 2/6 = 4/6 = 2/3`**.

> **Tips Dazi:** Lingkaran diagram Venn saling lepas selalu **terpisah** (tidak saling menumpuk)!', '', 'Dua kejadian disebut **saling lepas** jika **tidak mungkin terjadi bersamaan** (tidak ada irisan: `A ∩ B = ∅`).', 'Dua kejadian disebut **saling lepas** jika **tidak mungkin terjadi bersamaan** (tidak ada irisan: `A ∩ B = ∅`).', '**Tips Dazi:** Lingkaran diagram Venn saling lepas selalu **terpisah** (tidak saling menumpuk)!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b3_06_peluang_saling_lepas.webp', 'SMP', 'Statistika dan Peluang', 63, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-054', 'course-math', 'Peluang Kejadian Saling Bebas', 'SMP • Statistika dan Peluang', 'text', '# Peluang Kejadian Saling Bebas

![Peluang Kejadian Saling Bebas](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b3_07_peluang_saling_bebas.webp)

## Inti Materi
Dua kejadian disebut **saling bebas** jika hasil kejadian pertama **tidak memengaruhi** hasil kejadian kedua.

Rumus:
**`P(A ∩ B) = P(A) × P(B)`**

## Contoh Soal
Satu koin dan satu dadu dilempar bersamaan. Berapa peluang muncul **Angka (A)** pada koin **dan** mata dadu **6**?
- `P(A) = 1/2`
- `P(6) = 1/6`
- **`P(A ∩ B) = 1/2 × 1/6 = 1/12`**.

> **Tips Dazi:** Hasil lemparan koin sama sekali tidak memengaruhi dadu — karena itu peluangnya cukup **dikalikan**!', '', 'Dua kejadian disebut **saling bebas** jika hasil kejadian pertama **tidak memengaruhi** hasil kejadian kedua.', 'Dua kejadian disebut **saling bebas** jika hasil kejadian pertama **tidak memengaruhi** hasil kejadian kedua.', '**Tips Dazi:** Hasil lemparan koin sama sekali tidak memengaruhi dadu — karena itu peluangnya cukup **dikalikan**!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/04_Statistika_dan_Peluang/b3_07_peluang_saling_bebas.webp', 'SMP', 'Statistika dan Peluang', 64, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-055', 'course-math', 'Konsep dan Jenis Sudut', 'SMP • Trigonometri Dasar', 'text', '# Konsep dan Jenis Sudut

![Konsep dan Jenis Sudut](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/05_Trigonometri_Dasar/01_konsep_sudut.webp)

## Inti Materi
Sudut adalah daerah yang dibentuk oleh dua sinar garis yang bertemu di satu titik pangkal (titik sudut).

## 4 Jenis Sudut Dasar
1. **Sudut Lancip:** `0° < α < 90°` (contoh: `30°`, `45°`, `60°`).
2. **Sudut Siku-siku:** tepat **`90°`** (tegak lurus).
3. **Sudut Tumpul:** `90° < α < 180°` (contoh: `120°`, `150°`).
4. **Sudut Lurus:** tepat **`180°`** (membentuk garis lurus).

> **Tips Dazi:** Satu putaran penuh lingkaran sama dengan **`360°`**!', '', 'Sudut adalah daerah yang dibentuk oleh dua sinar garis yang bertemu di satu titik pangkal (titik sudut).', 'Sudut adalah daerah yang dibentuk oleh dua sinar garis yang bertemu di satu titik pangkal (titik sudut).', '**Tips Dazi:** Satu putaran penuh lingkaran sama dengan **`360°`**!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/05_Trigonometri_Dasar/01_konsep_sudut.webp', 'SMP', 'Trigonometri Dasar', 65, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-056', 'course-math', 'Derajat dan Radian', 'SMP • Trigonometri Dasar', 'text', '# Derajat dan Radian

![Derajat dan Radian](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/05_Trigonometri_Dasar/02_derajat_dan_radian.webp)

## Inti Materi
Selain derajat (`°`), sudut juga dapat dinyatakan dalam satuan **radian (rad)**.

Patokan utamanya:
**`180° = π rad`**

## Cara Konversi Cepat
- **Derajat → Radian:** kalikan dengan **`π / 180°`**
  Contoh: `90° = 90° × (π / 180°) = π/2 rad`.
- **Radian → Derajat:** ganti **`π`** dengan **`180°`**.
  Contoh: `π/3 rad = 180° ÷ 3 = 60°`.

> **Tips Dazi:** Cukup hafal **`π = 180°`**, sisanya tinggal dibagi atau dikali!', '', 'Selain derajat (`°`), sudut juga dapat dinyatakan dalam satuan **radian (rad)**.', 'Selain derajat (`°`), sudut juga dapat dinyatakan dalam satuan **radian (rad)**.', '**Tips Dazi:** Cukup hafal **`π = 180°`**, sisanya tinggal dibagi atau dikali!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/05_Trigonometri_Dasar/02_derajat_dan_radian.webp', 'SMP', 'Trigonometri Dasar', 66, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-057', 'course-math', 'Sinus (sin α)', 'SMP • Trigonometri Dasar', 'text', '# Sinus (sin α)

![Sinus](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/05_Trigonometri_Dasar/03_sinus.webp)

## Inti Materi
Pada segitiga siku-siku dengan sudut acuan `α`, **sinus** membandingkan sisi di **depan** sudut `α` dengan sisi **miring** (terpanjang).

Rumus:
**`sin α = Sisi Depan ÷ Sisi Miring = De / Mi`**

> **Tips Dazi:** Hafalkan jembatan keledai: **SinDeMi** (*Sinus = Depan per Miring*)!', '', 'Pada segitiga siku-siku dengan sudut acuan `α`, **sinus** membandingkan sisi di **depan** sudut `α` dengan sisi **miring** (terpanjang).', 'Pada segitiga siku-siku dengan sudut acuan `α`, **sinus** membandingkan sisi di **depan** sudut `α` dengan sisi **miring** (terpanjang).', '**Tips Dazi:** Hafalkan jembatan keledai: **SinDeMi** (*Sinus = Depan per Miring*)!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/05_Trigonometri_Dasar/03_sinus.webp', 'SMP', 'Trigonometri Dasar', 67, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-058', 'course-math', 'Cosinus (cos α)', 'SMP • Trigonometri Dasar', 'text', '# Cosinus (cos α)

![Cosinus](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/05_Trigonometri_Dasar/04_cosinus.webp)

## Inti Materi
**Cosinus** membandingkan sisi di **samping** sudut `α` (yang menempel pada `α` dan siku-siku) dengan sisi **miring**.

Rumus:
**`cos α = Sisi Samping ÷ Sisi Miring = Sa / Mi`**

> **Tips Dazi:** Hafalkan jembatan keledai: **CosSaMi** (*Cosinus = Samping per Miring*)!', '', '**Cosinus** membandingkan sisi di **samping** sudut `α` (yang menempel pada `α` dan siku-siku) dengan sisi **miring**.', '**Cosinus** membandingkan sisi di **samping** sudut `α` (yang menempel pada `α` dan siku-siku) dengan sisi **miring**.', '**Tips Dazi:** Hafalkan jembatan keledai: **CosSaMi** (*Cosinus = Samping per Miring*)!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/05_Trigonometri_Dasar/04_cosinus.webp', 'SMP', 'Trigonometri Dasar', 68, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-059', 'course-math', 'Tangen (tan α)', 'SMP • Trigonometri Dasar', 'text', '# Tangen (tan α)

![Tangen](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/05_Trigonometri_Dasar/05_tangen.webp)

## Inti Materi
**Tangen** membandingkan sisi di **depan** sudut `α` dengan sisi di **samping** sudut `α` (tanpa memakai sisi miring).

Rumus:
**`tan α = Sisi Depan ÷ Sisi Samping = De / Sa`**

> **Tips Dazi:** Hafalkan jembatan keledai: **TanDeSa** (*Tangen = Depan per Samping*)!', '', '**Tangen** membandingkan sisi di **depan** sudut `α` dengan sisi di **samping** sudut `α` (tanpa memakai sisi miring).', '**Tangen** membandingkan sisi di **depan** sudut `α` dengan sisi di **samping** sudut `α` (tanpa memakai sisi miring).', '**Tips Dazi:** Hafalkan jembatan keledai: **TanDeSa** (*Tangen = Depan per Samping*)!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/05_Trigonometri_Dasar/05_tangen.webp', 'SMP', 'Trigonometri Dasar', 69, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-060', 'course-math', 'Perbandingan Trigonometri Segitiga Siku-siku', 'SMP • Trigonometri Dasar', 'text', '# Perbandingan Trigonometri Segitiga Siku-siku

![Trigonometri Segitiga Siku-siku](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/05_Trigonometri_Dasar/06_perbandingan_trigonometri_siku.webp)

## Ringkasan 3 Perbandingan
- **SinDeMi:** `sin α = De / Mi`
- **CosSaMi:** `cos α = Sa / Mi`
- **TanDeSa:** `tan α = De / Sa`

## Tabel Sudut Istimewa
| Rasio | `30°` | `45°` | `60°` |
| :--- | :---: | :---: | :---: |
| **`sin α`** | `½` | `½√2` | `½√3` |
| **`cos α`** | `½√3` | `½√2` | `½` |
| **`tan α`** | `⅓√3` | `1` | `√3` |

> **Tips Dazi:** Nilai `cos` hanyalah kebalikan urutan dari nilai `sin`!', '', '', '', '**Tips Dazi:** Nilai `cos` hanyalah kebalikan urutan dari nilai `sin`!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/05_Trigonometri_Dasar/06_perbandingan_trigonometri_siku.webp', 'SMP', 'Trigonometri Dasar', 70, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-smp-061', 'course-math', 'Penerapan Trigonometri: Tinggi & Jarak', 'SMP • Trigonometri Dasar', 'text', '# Penerapan Trigonometri: Tinggi & Jarak

![Penerapan Trigonometri](https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/05_Trigonometri_Dasar/07_penerapan_trigonometri.webp)

## Inti Materi
Trigonometri sangat berguna untuk mengukur tinggi pohon, tiang bendera, atau gedung tanpa harus memanjatnya — cukup ukur **jarak mendatar** dan **sudut elevasi** (sudut pandang ke atas).

## Contoh Soal
Seorang siswa berdiri **`10 m`** dari tiang bendera dan melihat puncak tiang dengan sudut elevasi **`45°`**. Berapa tinggi tiang (`h`)?
- Karena yang diketahui sisi samping (`10 m`) dan dicari sisi depan (`h`), gunakan **tangen (`tan`)**:
- `tan 45° = h ÷ 10`
- `1 = h ÷ 10` → **`h = 10 m`**.

> **Tips Dazi:** Jika soal melibatkan **tinggi (depan)** dan **jarak mendatar (samping)**, hampir pasti pakai **`tan`**!', '', 'Trigonometri sangat berguna untuk mengukur tinggi pohon, tiang bendera, atau gedung tanpa harus memanjatnya — cukup ukur **jarak mendatar** dan **sudut elevasi** (sudut pandang ke ', 'Trigonometri sangat berguna untuk mengukur tinggi pohon, tiang bendera, atau gedung tanpa harus memanjatnya — cukup ukur **jarak mendatar** dan **sudut elevasi** (sudut pandang ke atas).', '**Tips Dazi:** Jika soal melibatkan **tinggi (depan)** dan **jarak mendatar (samping)**, hampir pasti pakai **`tan`**!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMP_61_Topik/05_Trigonometri_Dasar/07_penerapan_trigonometri.webp', 'SMP', 'Trigonometri Dasar', 71, 25)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-001', 'course-math', 'Sistem Bilangan Real', 'SMA Kelas 10 • Aljabar Lanjutan', 'text', '# Sistem Bilangan Real

![Sistem Bilangan Real](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/01_sistem_bilangan_real.webp)

## Pengertian & Inti Materi
Bilangan real (R) mencakup semua bilangan rasional (bisa ditulis pecahan `a/b`) dan irasional (seperti `√2`, `π`).

## Rumus / Aturan Kunci
**`N ⊂ W ⊂ Z ⊂ Q ⊂ R`**

## Contoh Soal & Pembahasan
Apakah `√9` irasional? Tidak, karena `√9 = 3` (bilangan asli & rasional).

> **Tips Cepat:** Semua titik pada garis bilangan adalah bilangan real.', 'N ⊂ W ⊂ Z ⊂ Q ⊂ R', 'N ⊂ W ⊂ Z ⊂ Q ⊂ R', 'Bilangan real (R) mencakup semua bilangan rasional (bisa ditulis pecahan `a/b`) dan irasional (seperti `√2`, `π`).', 'Semua titik pada garis bilangan adalah bilangan real.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/01_sistem_bilangan_real.webp', 'SMA Kelas 10', 'Aljabar Lanjutan', 72, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-002', 'course-math', 'Persamaan dan Pertidaksamaan', 'SMA Kelas 10 • Aljabar Lanjutan', 'text', '# Persamaan dan Pertidaksamaan

![Persamaan dan Pertidaksamaan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/02_persamaan_dan_pertidaksamaan.webp)

## Pengertian & Inti Materi
Persamaan menghasilkan nilai pasti, sedangkan pertidaksamaan menghasilkan rentang (interval) nilai.

## Rumus / Aturan Kunci
**`Kali / bagi bilangan negatif → balik tanda!`**

## Contoh Soal & Pembahasan
Selesaikan `-3x ≤ 12`: bagi kedua ruas dengan `-3` dan balik tanda → **`x ≥ -4`**.

> **Tips Cepat:** Gambar solusi pertidaksamaan di garis bilangan.', 'Kali / bagi bilangan negatif → balik tanda!', 'Kali / bagi bilangan negatif → balik tanda!', 'Persamaan menghasilkan nilai pasti, sedangkan pertidaksamaan menghasilkan rentang (interval) nilai.', 'Gambar solusi pertidaksamaan di garis bilangan.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/02_persamaan_dan_pertidaksamaan.webp', 'SMA Kelas 10', 'Aljabar Lanjutan', 73, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-003', 'course-math', 'Persamaan Linear dan Kuadrat', 'SMA Kelas 10 • Aljabar Lanjutan', 'text', '# Persamaan Linear dan Kuadrat

![Persamaan Linear dan Kuadrat](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/03_persamaan_linear_dan_kuadrat.webp)

## Pengertian & Inti Materi
Persamaan kuadrat `ax² + bx + c = 0` diselesaikan lewat pemfaktoran, melengkapkan kuadrat, atau rumus ABC.

## Rumus / Aturan Kunci
**`x = (-b ± √(b² - 4ac)) / 2a`**

## Contoh Soal & Pembahasan
Untuk `x² - 2x - 3 = 0`: faktorkan `(x - 3)(x + 1) = 0` → **`x = 3`** atau **`x = -1`**.

> **Tips Cepat:** Cek diskriminan D = b² - 4ac dulu!', 'x = (-b ± √(b² - 4ac)) / 2a', 'x = (-b ± √(b² - 4ac)) / 2a', 'Persamaan kuadrat `ax² + bx + c = 0` diselesaikan lewat pemfaktoran, melengkapkan kuadrat, atau rumus ABC.', 'Cek diskriminan D = b² - 4ac dulu!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/03_persamaan_linear_dan_kuadrat.webp', 'SMA Kelas 10', 'Aljabar Lanjutan', 74, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-004', 'course-math', 'Sistem Persamaan Linear Tiga Variabel', 'SMA Kelas 10 • Aljabar Lanjutan', 'text', '# Sistem Persamaan Linear Tiga Variabel

![Sistem Persamaan Linear Tiga Variabel](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/04_sistem_persamaan_linear_tiga_variabel.webp)

## Pengertian & Inti Materi
SPLTV terdiri dari 3 persamaan linear dengan 3 variabel (`x, y, z`). Eliminasi satu variabel dua kali untuk memperoleh SPLDV.

## Rumus / Aturan Kunci
**`Eliminasi 1 variabel → SPLDV → Substitusi balik`**

## Contoh Soal & Pembahasan
Tulis langkah bernomor `(1), (2), (3)` agar tidak salah tanda saat eliminasi.

> **Tips Cepat:** Beri nomor (1), (2), (3) agar rapi.', 'Eliminasi 1 variabel → SPLDV → Substitusi balik', 'Eliminasi 1 variabel → SPLDV → Substitusi balik', 'SPLTV terdiri dari 3 persamaan linear dengan 3 variabel (`x, y, z`). Eliminasi satu variabel dua kali untuk memperoleh SPLDV.', 'Beri nomor (1), (2), (3) agar rapi.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/04_sistem_persamaan_linear_tiga_variabel.webp', 'SMA Kelas 10', 'Aljabar Lanjutan', 75, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-005', 'course-math', 'Sistem Pertidaksamaan Linear', 'SMA Kelas 10 • Aljabar Lanjutan', 'text', '# Sistem Pertidaksamaan Linear

![Sistem Pertidaksamaan Linear](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/05_sistem_pertidaksamaan_linear.webp)

## Pengertian & Inti Materi
Setiap pertidaksamaan membagi bidang menjadi dua wilayah; DHP adalah **irisan** dari semua wilayah yang memenuhi.

## Rumus / Aturan Kunci
**`Uji titik (0, 0) untuk menentukan sisi arsiran`**

## Contoh Soal & Pembahasan
Untuk `x + y ≤ 4`, uji `(0,0)`: `0 ≤ 4` benar → arsir sisi yang memuat `(0,0)`.

> **Tips Cepat:** Garis putus-putus untuk < atau >, penuh untuk ≤ atau ≥.', 'Uji titik (0, 0) untuk menentukan sisi arsiran', 'Uji titik (0, 0) untuk menentukan sisi arsiran', 'Setiap pertidaksamaan membagi bidang menjadi dua wilayah; DHP adalah **irisan** dari semua wilayah yang memenuhi.', 'Garis putus-putus untuk < atau >, penuh untuk ≤ atau ≥.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/05_sistem_pertidaksamaan_linear.webp', 'SMA Kelas 10', 'Aljabar Lanjutan', 76, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-006', 'course-math', 'Fungsi Polinomial', 'SMA Kelas 10 • Aljabar Lanjutan', 'text', '# Fungsi Polinomial

![Fungsi Polinomial](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/06_fungsi_polinomial.webp)

## Pengertian & Inti Materi
Polinomial adalah penjumlahan suku-suku berpangkat bilangan cacah. Derajat ditentukan oleh pangkat tertinggi.

## Rumus / Aturan Kunci
**`P(x) = aₙxⁿ + aₙ₋₁xⁿ⁻¹ + ... + a₀`**

## Contoh Soal & Pembahasan
`P(x) = 3x⁴ - 2x + 7` adalah polinomial **derajat 4** dengan konstanta `7`.

> **Tips Cepat:** Derajat = pangkat tertinggi dengan koefisien ≠ 0.', 'P(x) = aₙxⁿ + aₙ₋₁xⁿ⁻¹ + ... + a₀', 'P(x) = aₙxⁿ + aₙ₋₁xⁿ⁻¹ + ... + a₀', 'Polinomial adalah penjumlahan suku-suku berpangkat bilangan cacah. Derajat ditentukan oleh pangkat tertinggi.', 'Derajat = pangkat tertinggi dengan koefisien ≠ 0.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/06_fungsi_polinomial.webp', 'SMA Kelas 10', 'Aljabar Lanjutan', 77, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-007', 'course-math', 'Operasi Polinomial', 'SMA Kelas 10 • Aljabar Lanjutan', 'text', '# Operasi Polinomial

![Operasi Polinomial](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/07_operasi_polinomial.webp)

## Pengertian & Inti Materi
Penjumlahan/pengurangan hanya menggabungkan suku sejenis. Pembagian menghasilkan **hasil bagi `H(x)`** dan **sisa `S(x)`**.

## Rumus / Aturan Kunci
**`Hanya jumlahkan suku yang berpangkat sama!`**

## Contoh Soal & Pembahasan
`(x² + 2x) + (3x² - x) = 4x² + x`.

> **Tips Cepat:** Gunakan skema Horner agar pembagian cepat.', 'Hanya jumlahkan suku yang berpangkat sama!', 'Hanya jumlahkan suku yang berpangkat sama!', 'Penjumlahan/pengurangan hanya menggabungkan suku sejenis. Pembagian menghasilkan **hasil bagi `H(x)`** dan **sisa `S(x)`**.', 'Gunakan skema Horner agar pembagian cepat.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/07_operasi_polinomial.webp', 'SMA Kelas 10', 'Aljabar Lanjutan', 78, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-008', 'course-math', 'Teorema Sisa', 'SMA Kelas 10 • Aljabar Lanjutan', 'text', '# Teorema Sisa

![Teorema Sisa](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/08_teorema_sisa.webp)

## Pengertian & Inti Materi
Untuk mencari sisa `P(x)` saat dibagi `(x - c)`, cukup hitung **`P(c)`**.

## Rumus / Aturan Kunci
**`Sisa P(x) ÷ (x - c) adalah P(c)`**

## Contoh Soal & Pembahasan
Sisa `x² + 3x + 1` dibagi `(x - 1)` adalah `1 + 3 + 1 =` **`5`**.

> **Tips Cepat:** Cukup substitusi akar pembagi x = c!', 'Sisa P(x) ÷ (x - c) adalah P(c)', 'Sisa P(x) ÷ (x - c) adalah P(c)', 'Untuk mencari sisa `P(x)` saat dibagi `(x - c)`, cukup hitung **`P(c)`**.', 'Cukup substitusi akar pembagi x = c!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/08_teorema_sisa.webp', 'SMA Kelas 10', 'Aljabar Lanjutan', 79, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-009', 'course-math', 'Teorema Faktor', 'SMA Kelas 10 • Aljabar Lanjutan', 'text', '# Teorema Faktor

![Teorema Faktor](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/09_teorema_faktor.webp)

## Pengertian & Inti Materi
Jika `P(c) = 0`, maka `(x - c)` membagi habis `P(x)` tanpa sisa — artinya `(x - c)` adalah **faktor**.

## Rumus / Aturan Kunci
**`(x - c) faktor P(x)  ⇔  P(c) = 0`**

## Contoh Soal & Pembahasan
`P(x) = x³ - 1`: karena `P(1) = 0`, maka `(x - 1)` pasti faktor dari `P(x)`.

> **Tips Cepat:** Faktor berarti sisa pembagian nol.', '(x - c) faktor P(x)  ⇔  P(c) = 0', '(x - c) faktor P(x)  ⇔  P(c) = 0', 'Jika `P(c) = 0`, maka `(x - c)` membagi habis `P(x)` tanpa sisa — artinya `(x - c)` adalah **faktor**.', 'Faktor berarti sisa pembagian nol.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/09_teorema_faktor.webp', 'SMA Kelas 10', 'Aljabar Lanjutan', 80, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-010', 'course-math', 'Pemfaktoran Polinomial', 'SMA Kelas 10 • Aljabar Lanjutan', 'text', '# Pemfaktoran Polinomial

![Pemfaktoran Polinomial](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/10_pemfaktoran_polinomial.webp)

## Pengertian & Inti Materi
Kuasai identitas aljabar (`a² - b²`, kuadrat sempurna) dan metode Horner untuk polinomial derajat 3 ke atas.

## Rumus / Aturan Kunci
**`a² - b² = (a - b)(a + b)`**

## Contoh Soal & Pembahasan
`x³ - 8 = (x - 2)(x² + 2x + 4)`.

> **Tips Cepat:** Cari satu akar dulu, lalu turunkan derajatnya.', 'a² - b² = (a - b)(a + b)', 'a² - b² = (a - b)(a + b)', 'Kuasai identitas aljabar (`a² - b²`, kuadrat sempurna) dan metode Horner untuk polinomial derajat 3 ke atas.', 'Cari satu akar dulu, lalu turunkan derajatnya.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/10_pemfaktoran_polinomial.webp', 'SMA Kelas 10', 'Aljabar Lanjutan', 81, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-011', 'course-math', 'Persamaan Rasional', 'SMA Kelas 10 • Aljabar Lanjutan', 'text', '# Persamaan Rasional

![Persamaan Rasional](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/11_persamaan_rasional.webp)

## Pengertian & Inti Materi
Persamaan rasional memiliki variabel di penyebut. Wajib tulis syarat **penyebut ≠ 0** sebelum mengalikan silang.

## Rumus / Aturan Kunci
**`Syarat wajib: penyebut ≠ 0`**

## Contoh Soal & Pembahasan
Pada `1/(x - 1) = 2`, syarat `x ≠ 1` → `1 = 2x - 2` → **`x = 3/2`** (sah).

> **Tips Cepat:** Cek ulang solusi agar tidak melanggar syarat!', 'Syarat wajib: penyebut ≠ 0', 'Syarat wajib: penyebut ≠ 0', 'Persamaan rasional memiliki variabel di penyebut. Wajib tulis syarat **penyebut ≠ 0** sebelum mengalikan silang.', 'Cek ulang solusi agar tidak melanggar syarat!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/11_persamaan_rasional.webp', 'SMA Kelas 10', 'Aljabar Lanjutan', 82, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-012', 'course-math', 'Pertidaksamaan Rasional', 'SMA Kelas 10 • Aljabar Lanjutan', 'text', '# Pertidaksamaan Rasional

![Pertidaksamaan Rasional](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/12_pertidaksamaan_rasional.webp)

## Pengertian & Inti Materi
Pindahkan semua suku ke kiri sehingga ruas kanan nol, lalu uji tanda `(+)` / `(−)` di garis bilangan.

## Rumus / Aturan Kunci
**`Jangan kali silang penyebut yang memuat x!`**

## Contoh Soal & Pembahasan
Pembuat nol penyebut **tidak pernah** dimasukkan ke himpunan penyelesaian.

> **Tips Cepat:** Pindahkan semua ke satu ruas dulu agar nol.', 'Jangan kali silang penyebut yang memuat x!', 'Jangan kali silang penyebut yang memuat x!', 'Pindahkan semua suku ke kiri sehingga ruas kanan nol, lalu uji tanda `(+)` / `(−)` di garis bilangan.', 'Pindahkan semua ke satu ruas dulu agar nol.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/12_pertidaksamaan_rasional.webp', 'SMA Kelas 10', 'Aljabar Lanjutan', 83, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-013', 'course-math', 'Persamaan Nilai Mutlak', 'SMA Kelas 10 • Aljabar Lanjutan', 'text', '# Persamaan Nilai Mutlak

![Persamaan Nilai Mutlak](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/13_persamaan_nilai_mutlak.webp)

## Pengertian & Inti Materi
Nilai mutlak `|x|` berarti **jarak** titik `x` ke `0`, sehingga hasilnya tidak pernah negatif.

## Rumus / Aturan Kunci
**`|x| = a  ⇔  x = a  atau  x = -a  (a ≥ 0)`**

## Contoh Soal & Pembahasan
Selesaikan `|x - 1| = 3`: `x - 1 = 3` (`x = 4`) atau `x - 1 = -3` (`x = -2`).

> **Tips Cepat:** Jika ruas kanan negatif, tidak ada solusi!', '|x| = a  ⇔  x = a  atau  x = -a  (a ≥ 0)', '|x| = a  ⇔  x = a  atau  x = -a  (a ≥ 0)', 'Nilai mutlak `|x|` berarti **jarak** titik `x` ke `0`, sehingga hasilnya tidak pernah negatif.', 'Jika ruas kanan negatif, tidak ada solusi!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/13_persamaan_nilai_mutlak.webp', 'SMA Kelas 10', 'Aljabar Lanjutan', 84, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-014', 'course-math', 'Pertidaksamaan Nilai Mutlak', 'SMA Kelas 10 • Aljabar Lanjutan', 'text', '# Pertidaksamaan Nilai Mutlak

![Pertidaksamaan Nilai Mutlak](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/14_pertidaksamaan_nilai_mutlak.webp)

## Pengertian & Inti Materi
Tanda **`<`** menghasilkan satu rentang **di antara** `-a` dan `a`; tanda **`>`** menghasilkan dua rentang **terpisah**.

## Rumus / Aturan Kunci
**`|x| < a ⇔ -a < x < a   |   |x| > a ⇔ x < -a atau x > a`**

## Contoh Soal & Pembahasan
`|x - 2| ≤ 5` → `-5 ≤ x - 2 ≤ 5` → **`-3 ≤ x ≤ 7`**.

> **Tips Cepat:** Ingat: Kurang = Di antara, Lebih = Terpisah.', '|x| < a ⇔ -a < x < a   |   |x| > a ⇔ x < -a atau x > a', '|x| < a ⇔ -a < x < a   |   |x| > a ⇔ x < -a atau x > a', 'Tanda **`<`** menghasilkan satu rentang **di antara** `-a` dan `a`; tanda **`>`** menghasilkan dua rentang **terpisah**.', 'Ingat: Kurang = Di antara, Lebih = Terpisah.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/A_Aljabar_Lanjutan/14_pertidaksamaan_nilai_mutlak.webp', 'SMA Kelas 10', 'Aljabar Lanjutan', 85, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-015', 'course-math', 'Konsep Fungsi secara Formal', 'SMA Kelas 10 • Fungsi', 'text', '# Konsep Fungsi secara Formal

![Konsep Fungsi secara Formal](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/01_konsep_fungsi_formal.webp)

## Pengertian & Inti Materi
Fungsi `f: A → B` memasangkan **setiap** anggota domain `A` dengan **tepat satu** anggota kodomain `B`.

## Rumus / Aturan Kunci
**`∀x ∈ A, ∃! y ∈ B sehingga y = f(x)`**

## Contoh Soal & Pembahasan
Bila garis tegak memotong kurva di 2 titik (seperti lingkaran penuh), maka kurva itu bukan fungsi.

> **Tips Cepat:** Gunakan Vertical Line Test untuk cek grafik fungsi.', '∀x ∈ A, ∃! y ∈ B sehingga y = f(x)', '∀x ∈ A, ∃! y ∈ B sehingga y = f(x)', 'Fungsi `f: A → B` memasangkan **setiap** anggota domain `A` dengan **tepat satu** anggota kodomain `B`.', 'Gunakan Vertical Line Test untuk cek grafik fungsi.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/01_konsep_fungsi_formal.webp', 'SMA Kelas 10', 'Fungsi', 86, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-016', 'course-math', 'Domain, Kodomain, dan Range', 'SMA Kelas 10 • Fungsi', 'text', '# Domain, Kodomain, dan Range

![Domain, Kodomain, dan Range](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/02_domain_kodomain_range.webp)

## Pengertian & Inti Materi
**Domain** = input yang diperbolehkan, **Kodomain** = himpunan tujuan, **Range** = output yang benar-benar dihasilkan.

## Rumus / Aturan Kunci
**`Range ⊆ Kodomain`**

## Contoh Soal & Pembahasan
Domain `f(x) = √(x - 3)` adalah **`x ≥ 3`**.

> **Tips Cepat:** Cek penyebut ≠ 0 dan isi akar ≥ 0.', 'Range ⊆ Kodomain', 'Range ⊆ Kodomain', '**Domain** = input yang diperbolehkan, **Kodomain** = himpunan tujuan, **Range** = output yang benar-benar dihasilkan.', 'Cek penyebut ≠ 0 dan isi akar ≥ 0.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/02_domain_kodomain_range.webp', 'SMA Kelas 10', 'Fungsi', 87, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-017', 'course-math', 'Fungsi Linear', 'SMA Kelas 10 • Fungsi', 'text', '# Fungsi Linear

![Fungsi Linear](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/03_fungsi_linear.webp)

## Pengertian & Inti Materi
Fungsi linear `f(x) = mx + c` selalu berupa **garis lurus**. `m` mengatur kemiringan dan `c` adalah titik potong sumbu Y.

## Rumus / Aturan Kunci
**`m = gradien (kemiringan), c = potong sumbu Y`**

## Contoh Soal & Pembahasan
Untuk `f(x) = 2x + 1`: gradien `2`, memotong sumbu Y di **`(0, 1)`**.

> **Tips Cepat:** m > 0 miring naik, m < 0 miring turun.', 'm = gradien (kemiringan), c = potong sumbu Y', 'm = gradien (kemiringan), c = potong sumbu Y', 'Fungsi linear `f(x) = mx + c` selalu berupa **garis lurus**. `m` mengatur kemiringan dan `c` adalah titik potong sumbu Y.', 'm > 0 miring naik, m < 0 miring turun.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/03_fungsi_linear.webp', 'SMA Kelas 10', 'Fungsi', 88, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-018', 'course-math', 'Fungsi Kuadrat', 'SMA Kelas 10 • Fungsi', 'text', '# Fungsi Kuadrat

![Fungsi Kuadrat](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/04_fungsi_kuadrat.webp)

## Pengertian & Inti Materi
Fungsi kuadrat membentuk **parabola**. Nilai `a` menentukan arah bukaan (tersenyum jika `a > 0`, cemberut jika `a < 0`).

## Rumus / Aturan Kunci
**`Titik puncak: x = -b/2a,  y = -D/4a`**

## Contoh Soal & Pembahasan
Puncak `f(x) = x² - 2x - 3` ada di `x = 1`, `y = -4` → **`(1, -4)`**.

> **Tips Cepat:** a > 0 terbuka ke atas, a < 0 ke bawah.', 'Titik puncak: x = -b/2a,  y = -D/4a', 'Titik puncak: x = -b/2a,  y = -D/4a', 'Fungsi kuadrat membentuk **parabola**. Nilai `a` menentukan arah bukaan (tersenyum jika `a > 0`, cemberut jika `a < 0`).', 'a > 0 terbuka ke atas, a < 0 ke bawah.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/04_fungsi_kuadrat.webp', 'SMA Kelas 10', 'Fungsi', 89, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-019', 'course-math', 'Fungsi Polinomial', 'SMA Kelas 10 • Fungsi', 'text', '# Fungsi Polinomial

![Fungsi Polinomial](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/05_fungsi_polinomial.webp)

## Pengertian & Inti Materi
Grafik fungsi polinomial selalu **mulus dan tidak terputus**. Perilaku di ujung kiri/kanan ditentukan oleh suku pangkat tertinggi.

## Rumus / Aturan Kunci
**`Ujung grafik ditentukan oleh suku berderajat tertinggi`**

## Contoh Soal & Pembahasan
Untuk `f(x) = x³ - 3x`, saat `x → +∞` maka `f(x) → +∞`.

> **Tips Cepat:** Derajat ganjil: ujung berlawanan arah.', 'Ujung grafik ditentukan oleh suku berderajat tertinggi', 'Ujung grafik ditentukan oleh suku berderajat tertinggi', 'Grafik fungsi polinomial selalu **mulus dan tidak terputus**. Perilaku di ujung kiri/kanan ditentukan oleh suku pangkat tertinggi.', 'Derajat ganjil: ujung berlawanan arah.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/05_fungsi_polinomial.webp', 'SMA Kelas 10', 'Fungsi', 90, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-020', 'course-math', 'Fungsi Rasional', 'SMA Kelas 10 • Fungsi', 'text', '# Fungsi Rasional

![Fungsi Rasional](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/06_fungsi_rasional.webp)

## Pengertian & Inti Materi
Fungsi rasional memiliki garis batas (**asimtot**) yang terus didekati kurva tanpa pernah disentuh.

## Rumus / Aturan Kunci
**`Asimtot tegak: penyebut = 0`**

## Contoh Soal & Pembahasan
Pada `f(x) = 1/(x - 1) + 1`, asimtot tegaknya **`x = 1`**, asimtot datarnya **`y = 1`**.

> **Tips Cepat:** Kurva mendekati asimtot tapi tak pernah memotong tegaknya.', 'Asimtot tegak: penyebut = 0', 'Asimtot tegak: penyebut = 0', 'Fungsi rasional memiliki garis batas (**asimtot**) yang terus didekati kurva tanpa pernah disentuh.', 'Kurva mendekati asimtot tapi tak pernah memotong tegaknya.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/06_fungsi_rasional.webp', 'SMA Kelas 10', 'Fungsi', 91, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-021', 'course-math', 'Fungsi Akar', 'SMA Kelas 10 • Fungsi', 'text', '# Fungsi Akar

![Fungsi Akar](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/07_fungsi_akar.webp)

## Pengertian & Inti Materi
Fungsi akar `f(x) = √x` hanya terdefinisi untuk **`x ≥ 0`** dan naik perlahan ke kanan.

## Rumus / Aturan Kunci
**`Domain: isi dalam akar ≥ 0`**

## Contoh Soal & Pembahasan
`g(x) = √(x - 2)` mulai dari `(2, 0)` dengan domain **`x ≥ 2`**.

> **Tips Cepat:** Cek titik awal kurva terlebih dahulu.', 'Domain: isi dalam akar ≥ 0', 'Domain: isi dalam akar ≥ 0', 'Fungsi akar `f(x) = √x` hanya terdefinisi untuk **`x ≥ 0`** dan naik perlahan ke kanan.', 'Cek titik awal kurva terlebih dahulu.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/07_fungsi_akar.webp', 'SMA Kelas 10', 'Fungsi', 92, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-022', 'course-math', 'Fungsi Nilai Mutlak', 'SMA Kelas 10 • Fungsi', 'text', '# Fungsi Nilai Mutlak

![Fungsi Nilai Mutlak](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/08_fungsi_nilai_mutlak.webp)

## Pengertian & Inti Materi
Grafik `f(x) = |x - h| + k` selalu berbentuk **huruf V** dengan titik sudut di `(h, k)`.

## Rumus / Aturan Kunci
**`Titik puncak/sudut tajam di (h, k)`**

## Contoh Soal & Pembahasan
Untuk `f(x) = |x - 1|`, titik sudutnya berada di **`(1, 0)`**.

> **Tips Cepat:** Simetris terhadap garis vertikal x = h.', 'Titik puncak/sudut tajam di (h, k)', 'Titik puncak/sudut tajam di (h, k)', 'Grafik `f(x) = |x - h| + k` selalu berbentuk **huruf V** dengan titik sudut di `(h, k)`.', 'Simetris terhadap garis vertikal x = h.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/08_fungsi_nilai_mutlak.webp', 'SMA Kelas 10', 'Fungsi', 93, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-023', 'course-math', 'Komposisi Fungsi', 'SMA Kelas 10 • Fungsi', 'text', '# Komposisi Fungsi

![Komposisi Fungsi](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/09_komposisi_fungsi.webp)

## Pengertian & Inti Materi
Komposisi fungsi `(f ∘ g)(x)` berarti hasil dari `g(x)` langsung dijadikan input untuk fungsi `f`.

## Rumus / Aturan Kunci
**`Kerjakan dari DALAM ke LUAR (g dulu, baru f)`**

## Contoh Soal & Pembahasan
Jika `f(x)=x+3` dan `g(x)=2x`, maka `(f∘g)(4) = f(8) =` **`11`**.

> **Tips Cepat:** Umumnya f(g(x)) ≠ g(f(x))!', 'Kerjakan dari DALAM ke LUAR (g dulu, baru f)', 'Kerjakan dari DALAM ke LUAR (g dulu, baru f)', 'Komposisi fungsi `(f ∘ g)(x)` berarti hasil dari `g(x)` langsung dijadikan input untuk fungsi `f`.', 'Umumnya f(g(x)) ≠ g(f(x))!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/09_komposisi_fungsi.webp', 'SMA Kelas 10', 'Fungsi', 94, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-024', 'course-math', 'Fungsi Invers', 'SMA Kelas 10 • Fungsi', 'text', '# Fungsi Invers

![Fungsi Invers](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/10_fungsi_invers.webp)

## Pengertian & Inti Materi
Fungsi invers membalikkan proses `f`. Jika `f(2) = 7`, maka `f⁻¹(7) = 2`.

## Rumus / Aturan Kunci
**`y = f(x)  ⇔  x = f⁻¹(y)`**

## Contoh Soal & Pembahasan
Invers dari `f(x) = 2x + 4` adalah **`f⁻¹(x) = (x - 4) / 2`**.

> **Tips Cepat:** Grafik f dan f⁻¹ simetris terhadap garis y = x.', 'y = f(x)  ⇔  x = f⁻¹(y)', 'y = f(x)  ⇔  x = f⁻¹(y)', 'Fungsi invers membalikkan proses `f`. Jika `f(2) = 7`, maka `f⁻¹(7) = 2`.', 'Grafik f dan f⁻¹ simetris terhadap garis y = x.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/10_fungsi_invers.webp', 'SMA Kelas 10', 'Fungsi', 95, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-025', 'course-math', 'Transformasi Grafik Fungsi', 'SMA Kelas 10 • Fungsi', 'text', '# Transformasi Grafik Fungsi

![Transformasi Grafik Fungsi](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/11_transformasi_grafik.webp)

## Pengertian & Inti Materi
Tambahan di luar kurung (`+k`) menggeser naik/turun. Perubahan di dalam kurung (`x - h`) menggeser kanan/kiri.

## Rumus / Aturan Kunci
**`f(x - h) + k → geser h kanan, k atas`**

## Contoh Soal & Pembahasan
Grafik `y = (x - 3)² + 2` adalah parabola `y = x²` digeser **3 kanan, 2 atas**.

> **Tips Cepat:** Perubahan di dalam kurung memengaruhi sumbu X (kebalikan tanda!).', 'f(x - h) + k → geser h kanan, k atas', 'f(x - h) + k → geser h kanan, k atas', 'Tambahan di luar kurung (`+k`) menggeser naik/turun. Perubahan di dalam kurung (`x - h`) menggeser kanan/kiri.', 'Perubahan di dalam kurung memengaruhi sumbu X (kebalikan tanda!).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/11_transformasi_grafik.webp', 'SMA Kelas 10', 'Fungsi', 96, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-026', 'course-math', 'Fungsi Potongan (Piecewise)', 'SMA Kelas 10 • Fungsi', 'text', '# Fungsi Potongan (Piecewise)

![Fungsi Potongan (Piecewise)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/12_fungsi_potongan.webp)

## Pengertian & Inti Materi
Fungsi potongan memakai beberapa rumus berbeda tergantung nilai `x` berada di interval mana.

## Rumus / Aturan Kunci
**`Cek dulu interval mana yang memuat x!`**

## Contoh Soal & Pembahasan
Di batas `x = 0`, titik **kosong** artinya tidak termasuk, titik **penuh** artinya termasuk.

> **Tips Cepat:** Perhatikan titik penuh (≤/≥) vs titik kosong (</>).', 'Cek dulu interval mana yang memuat x!', 'Cek dulu interval mana yang memuat x!', 'Fungsi potongan memakai beberapa rumus berbeda tergantung nilai `x` berada di interval mana.', 'Perhatikan titik penuh (≤/≥) vs titik kosong (</>).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/12_fungsi_potongan.webp', 'SMA Kelas 10', 'Fungsi', 97, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-027', 'course-math', 'Pemodelan Menggunakan Fungsi', 'SMA Kelas 10 • Fungsi', 'text', '# Pemodelan Menggunakan Fungsi

![Pemodelan Menggunakan Fungsi](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/13_pemodelan_fungsi.webp)

## Pengertian & Inti Materi
Pemodelan menerjemahkan cerita nyata menjadi rumus fungsi agar kita dapat memprediksi hasil dan mencari nilai optimal.

## Rumus / Aturan Kunci
**`Identifikasi variabel bebas (x) & terikat (y)`**

## Contoh Soal & Pembahasan
Tarif taksi: buka pintu Rp10.000 + Rp5.000/km → **`C(x) = 10.000 + 5.000x`**.

> **Tips Cepat:** Cocokkan pola data: tetap → linear, berlipat → eksponen.', 'Identifikasi variabel bebas (x) & terikat (y)', 'Identifikasi variabel bebas (x) & terikat (y)', 'Pemodelan menerjemahkan cerita nyata menjadi rumus fungsi agar kita dapat memprediksi hasil dan mencari nilai optimal.', 'Cocokkan pola data: tetap → linear, berlipat → eksponen.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/B_Fungsi/13_pemodelan_fungsi.webp', 'SMA Kelas 10', 'Fungsi', 98, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-028', 'course-math', 'Fungsi Eksponen', 'SMA Kelas 10 • Eksponen dan Logaritma', 'text', '# Fungsi Eksponen

![Fungsi Eksponen](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/C_Eksponen_dan_Logaritma/01_fungsi_eksponen.webp)

## Pengertian & Inti Materi
Fungsi eksponen meletakkan variabel `x` pada **pangkat**. Grafiknya memotong sumbu Y di `(0, 1)`.

## Rumus / Aturan Kunci
**`Selalu melalui titik (0, 1) dan sumbu X asimtot datar`**

## Contoh Soal & Pembahasan
Karena `2⁰ = 1`, `2¹ = 2`, `2² = 4`, nilai output berlipat dua setiap `x` naik 1.

> **Tips Cepat:** a > 1 kurva naik, 0 < a < 1 kurva turun.', 'Selalu melalui titik (0, 1) dan sumbu X asimtot datar', 'Selalu melalui titik (0, 1) dan sumbu X asimtot datar', 'Fungsi eksponen meletakkan variabel `x` pada **pangkat**. Grafiknya memotong sumbu Y di `(0, 1)`.', 'a > 1 kurva naik, 0 < a < 1 kurva turun.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/C_Eksponen_dan_Logaritma/01_fungsi_eksponen.webp', 'SMA Kelas 10', 'Eksponen dan Logaritma', 99, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-029', 'course-math', 'Persamaan Eksponen', 'SMA Kelas 10 • Eksponen dan Logaritma', 'text', '# Persamaan Eksponen

![Persamaan Eksponen](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/C_Eksponen_dan_Logaritma/02_persamaan_eksponen.webp)

## Pengertian & Inti Materi
Kunci utama persamaan eksponen adalah menyamakan **basis (bilangan pokok)** di kedua ruas agar pangkatnya bisa disamakan.

## Rumus / Aturan Kunci
**`aᶠ⁽ˣ⁾ = aᵍ⁽ˣ⁾  ⇒  f(x) = g(x)   (a > 0, a ≠ 1)`**

## Contoh Soal & Pembahasan
`4ˣ = 16` → `2²ˣ = 2⁴` → `2x = 4` → **`x = 2`**.

> **Tips Cepat:** Ubah basis ke bilangan prima sama (2, 3, 5).', 'aᶠ⁽ˣ⁾ = aᵍ⁽ˣ⁾  ⇒  f(x) = g(x)   (a > 0, a ≠ 1)', 'aᶠ⁽ˣ⁾ = aᵍ⁽ˣ⁾  ⇒  f(x) = g(x)   (a > 0, a ≠ 1)', 'Kunci utama persamaan eksponen adalah menyamakan **basis (bilangan pokok)** di kedua ruas agar pangkatnya bisa disamakan.', 'Ubah basis ke bilangan prima sama (2, 3, 5).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/C_Eksponen_dan_Logaritma/02_persamaan_eksponen.webp', 'SMA Kelas 10', 'Eksponen dan Logaritma', 100, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-030', 'course-math', 'Sifat-sifat Eksponen', 'SMA Kelas 10 • Eksponen dan Logaritma', 'text', '# Sifat-sifat Eksponen

![Sifat-sifat Eksponen](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/C_Eksponen_dan_Logaritma/03_sifat_sifat_eksponen.webp)

## Pengertian & Inti Materi
Enam sifat eksponen ini memungkinkan kamu menyederhanakan pangkat besar, negatif, dan pecahan (akar) dengan cepat.

## Rumus / Aturan Kunci
**`aᵐ · aⁿ = aᵐ⁺ⁿ   |   aᵐ / aⁿ = aᵐ⁻ⁿ   |   (aᵐ)ⁿ = aᵐⁿ`**

## Contoh Soal & Pembahasan
`2⁻³ = 1 / 2³ = 1/8`.

> **Tips Cepat:** Pangkat negatif artinya pindah ke penyebut!', 'aᵐ · aⁿ = aᵐ⁺ⁿ   |   aᵐ / aⁿ = aᵐ⁻ⁿ   |   (aᵐ)ⁿ = aᵐⁿ', 'aᵐ · aⁿ = aᵐ⁺ⁿ   |   aᵐ / aⁿ = aᵐ⁻ⁿ   |   (aᵐ)ⁿ = aᵐⁿ', 'Enam sifat eksponen ini memungkinkan kamu menyederhanakan pangkat besar, negatif, dan pecahan (akar) dengan cepat.', 'Pangkat negatif artinya pindah ke penyebut!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/C_Eksponen_dan_Logaritma/03_sifat_sifat_eksponen.webp', 'SMA Kelas 10', 'Eksponen dan Logaritma', 101, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-031', 'course-math', 'Fungsi Logaritma', 'SMA Kelas 10 • Eksponen dan Logaritma', 'text', '# Fungsi Logaritma

![Fungsi Logaritma](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/C_Eksponen_dan_Logaritma/04_fungsi_logaritma.webp)

## Pengertian & Inti Materi
Logaritma menanyakan: *"basis `a` dipangkatkan berapa agar hasilnya `x`?"*. Kurvanya melalui **`(1, 0)`**.

## Rumus / Aturan Kunci
**`Domain wajib x > 0, selalu melalui titik (1, 0)`**

## Contoh Soal & Pembahasan
`²log(8) = 3` karena `2³ = 8`.

> **Tips Cepat:** Sumbu Y (x = 0) adalah asimtot tegak.', 'Domain wajib x > 0, selalu melalui titik (1, 0)', 'Domain wajib x > 0, selalu melalui titik (1, 0)', 'Logaritma menanyakan: *"basis `a` dipangkatkan berapa agar hasilnya `x`?"*. Kurvanya melalui **`(1, 0)`**.', 'Sumbu Y (x = 0) adalah asimtot tegak.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/C_Eksponen_dan_Logaritma/04_fungsi_logaritma.webp', 'SMA Kelas 10', 'Eksponen dan Logaritma', 102, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-032', 'course-math', 'Sifat-sifat Logaritma', 'SMA Kelas 10 • Eksponen dan Logaritma', 'text', '# Sifat-sifat Logaritma

![Sifat-sifat Logaritma](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/C_Eksponen_dan_Logaritma/05_sifat_sifat_logaritma.webp)

## Pengertian & Inti Materi
Sifat logaritma adalah kebalikan dari sifat eksponen: perkalian jadi **tambah**, pembagian jadi **kurang**.

## Rumus / Aturan Kunci
**`ᵃlog(bc) = ᵃlog b + ᵃlog c  |  ᵃlog(b/c) = ᵃlog b - ᵃlog c`**

## Contoh Soal & Pembahasan
`²log 4 + ²log 2 = ²log(4×2) = ²log 8 =` **`3`**.

> **Tips Cepat:** Pangkat di numerus bisa melompat ke depan!', 'ᵃlog(bc) = ᵃlog b + ᵃlog c  |  ᵃlog(b/c) = ᵃlog b - ᵃlog c', 'ᵃlog(bc) = ᵃlog b + ᵃlog c  |  ᵃlog(b/c) = ᵃlog b - ᵃlog c', 'Sifat logaritma adalah kebalikan dari sifat eksponen: perkalian jadi **tambah**, pembagian jadi **kurang**.', 'Pangkat di numerus bisa melompat ke depan!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/C_Eksponen_dan_Logaritma/05_sifat_sifat_logaritma.webp', 'SMA Kelas 10', 'Eksponen dan Logaritma', 103, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-033', 'course-math', 'Persamaan Logaritma', 'SMA Kelas 10 • Eksponen dan Logaritma', 'text', '# Persamaan Logaritma

![Persamaan Logaritma](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/C_Eksponen_dan_Logaritma/06_persamaan_logaritma.webp)

## Pengertian & Inti Materi
Setelah menyamakan basis dan numerus, selalu cek apakah nilai `x` membuat isi logaritma **positif (`> 0`)**.

## Rumus / Aturan Kunci
**`ᵃlog f(x) = ᵃlog g(x)  ⇒  f(x) = g(x)  (f, g > 0)`**

## Contoh Soal & Pembahasan
`²log(x - 1) = 3` → `x - 1 = 2³ = 8` → **`x = 9`**.

> **Tips Cepat:** Wajib uji balik akar agar numerus tetap positif!', 'ᵃlog f(x) = ᵃlog g(x)  ⇒  f(x) = g(x)  (f, g > 0)', 'ᵃlog f(x) = ᵃlog g(x)  ⇒  f(x) = g(x)  (f, g > 0)', 'Setelah menyamakan basis dan numerus, selalu cek apakah nilai `x` membuat isi logaritma **positif (`> 0`)**.', 'Wajib uji balik akar agar numerus tetap positif!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/C_Eksponen_dan_Logaritma/06_persamaan_logaritma.webp', 'SMA Kelas 10', 'Eksponen dan Logaritma', 104, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-034', 'course-math', 'Hubungan Eksponen dan Logaritma', 'SMA Kelas 10 • Eksponen dan Logaritma', 'text', '# Hubungan Eksponen dan Logaritma

![Hubungan Eksponen dan Logaritma](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/C_Eksponen_dan_Logaritma/07_hubungan_eksponen_logaritma.webp)

## Pengertian & Inti Materi
Eksponen dan logaritma adalah **dua sisi mata uang yang sama** — saling invers dan dicerminkan oleh garis `y = x`.

## Rumus / Aturan Kunci
**`aᶜ = b   ⇔   ᵃlog b = c`**

## Contoh Soal & Pembahasan
`10² = 100` ⇔ **`log 100 = 2`**.

> **Tips Cepat:** Ubah bentuk pangkat ke log untuk mencari eksponen.', 'aᶜ = b   ⇔   ᵃlog b = c', 'aᶜ = b   ⇔   ᵃlog b = c', 'Eksponen dan logaritma adalah **dua sisi mata uang yang sama** — saling invers dan dicerminkan oleh garis `y = x`.', 'Ubah bentuk pangkat ke log untuk mencari eksponen.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/C_Eksponen_dan_Logaritma/07_hubungan_eksponen_logaritma.webp', 'SMA Kelas 10', 'Eksponen dan Logaritma', 105, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-035', 'course-math', 'Pertumbuhan Eksponensial', 'SMA Kelas 10 • Eksponen dan Logaritma', 'text', '# Pertumbuhan Eksponensial

![Pertumbuhan Eksponensial](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/C_Eksponen_dan_Logaritma/08_pertumbuhan_eksponensial.webp)

## Pengertian & Inti Materi
Pertumbuhan eksponensial terjadi saat jumlah bertambah dengan **persentase tetap** setiap periode (seperti bunga majemuk).

## Rumus / Aturan Kunci
**`P(t) = P₀ · (1 + r)ᵗ`**

## Contoh Soal & Pembahasan
Tabungan `1.000.000` dengan bunga `10%/tahun` setelah 2 tahun: `1.000.000 × (1,1)² =` **`1.210.000`**.

> **Tips Cepat:** r ditulis desimal: 5% = 0,05.', 'P(t) = P₀ · (1 + r)ᵗ', 'P(t) = P₀ · (1 + r)ᵗ', 'Pertumbuhan eksponensial terjadi saat jumlah bertambah dengan **persentase tetap** setiap periode (seperti bunga majemuk).', 'r ditulis desimal: 5% = 0,05.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/C_Eksponen_dan_Logaritma/08_pertumbuhan_eksponensial.webp', 'SMA Kelas 10', 'Eksponen dan Logaritma', 106, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-036', 'course-math', 'Peluruhan Eksponensial', 'SMA Kelas 10 • Eksponen dan Logaritma', 'text', '# Peluruhan Eksponensial

![Peluruhan Eksponensial](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/C_Eksponen_dan_Logaritma/09_peluruhan_eksponensial.webp)

## Pengertian & Inti Materi
Peluruhan eksponensial menurunkan nilai secara **proporsional** tiap periode (misalnya penyusutan harga kendaraan).

## Rumus / Aturan Kunci
**`N(t) = N₀ · (1 - r)ᵗ   atau   N₀ · (½)^(t / T)`**

## Contoh Soal & Pembahasan
Zat `40 g` berparuh tiap 2 jam → setelah 6 jam (3 kali paruh): `40 × (½)³ =` **`5 g`**.

> **Tips Cepat:** Kurva melandai mendekati nol tapi tak negatif.', 'N(t) = N₀ · (1 - r)ᵗ   atau   N₀ · (½)^(t / T)', 'N(t) = N₀ · (1 - r)ᵗ   atau   N₀ · (½)^(t / T)', 'Peluruhan eksponensial menurunkan nilai secara **proporsional** tiap periode (misalnya penyusutan harga kendaraan).', 'Kurva melandai mendekati nol tapi tak negatif.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/C_Eksponen_dan_Logaritma/09_peluruhan_eksponensial.webp', 'SMA Kelas 10', 'Eksponen dan Logaritma', 107, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-037', 'course-math', 'Penerapan Logaritma dalam Sains', 'SMA Kelas 10 • Eksponen dan Logaritma', 'text', '# Penerapan Logaritma dalam Sains

![Penerapan Logaritma dalam Sains](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/C_Eksponen_dan_Logaritma/10_penerapan_logaritma_sains.webp)

## Pengertian & Inti Materi
Logaritma dipakai di sains untuk merangkum angka yang sangat besar atau sangat kecil menjadi skala sederhana seperti **pH, desibel, dan magnitudo gempa**.

## Rumus / Aturan Kunci
**`pH = -log[H⁺]   |   dB = 10·log(I/I₀)   |   Skala Richter`**

## Contoh Soal & Pembahasan
Larutan dengan `[H⁺] = 10⁻⁴` memiliki **`pH = -log(10⁻⁴) = 4`**.

> **Tips Cepat:** Kenaikan 1 skala = kekuatan 10× lipat!', 'pH = -log[H⁺]   |   dB = 10·log(I/I₀)   |   Skala Richter', 'pH = -log[H⁺]   |   dB = 10·log(I/I₀)   |   Skala Richter', 'Logaritma dipakai di sains untuk merangkum angka yang sangat besar atau sangat kecil menjadi skala sederhana seperti **pH, desibel, dan magnitudo gempa**.', 'Kenaikan 1 skala = kekuatan 10× lipat!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/C_Eksponen_dan_Logaritma/10_penerapan_logaritma_sains.webp', 'SMA Kelas 10', 'Eksponen dan Logaritma', 108, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-038', 'course-math', 'Geometri Euclidean', 'SMA Kelas 10 • Geometri dan Koordinat', 'text', '# Geometri Euclidean

![Geometri Euclidean](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/01_geometri_euclidean.webp)

## Pengertian & Inti Materi
Geometri Euclidean adalah sistem geometri bidang datar yang bertumpu pada definisi titik, garis, bidang, dan 5 postulat dasar.

## Rumus / Aturan Kunci
**`Melalui 2 titik berbeda hanya ada 1 garis lurus`**

## Contoh Soal & Pembahasan
Dua garis sejajar dipotong garis transversal menghasilkan sudut sehadap yang **sama besar**.

> **Tips Cepat:** Jumlah sudut segitiga selalu 180°.', 'Melalui 2 titik berbeda hanya ada 1 garis lurus', 'Melalui 2 titik berbeda hanya ada 1 garis lurus', 'Geometri Euclidean adalah sistem geometri bidang datar yang bertumpu pada definisi titik, garis, bidang, dan 5 postulat dasar.', 'Jumlah sudut segitiga selalu 180°.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/01_geometri_euclidean.webp', 'SMA Kelas 10', 'Geometri dan Koordinat', 109, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-039', 'course-math', 'Persamaan Garis Lurus', 'SMA Kelas 10 • Geometri dan Koordinat', 'text', '# Persamaan Garis Lurus

![Persamaan Garis Lurus](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/02_persamaan_garis.webp)

## Pengertian & Inti Materi
Gunakan **`y - y₁ = m(x - x₁)`** bila diketahui satu titik dan gradien `m`.

## Rumus / Aturan Kunci
**`y - y₁ = m(x - x₁)`**

## Contoh Soal & Pembahasan
Garis melalui `(1, 2)` dengan `m = 3`: `y - 2 = 3(x - 1)` → **`y = 3x - 1`**.

> **Tips Cepat:** Dua garis tegak lurus bila m₁ · m₂ = -1.', 'y - y₁ = m(x - x₁)', 'y - y₁ = m(x - x₁)', 'Gunakan **`y - y₁ = m(x - x₁)`** bila diketahui satu titik dan gradien `m`.', 'Dua garis tegak lurus bila m₁ · m₂ = -1.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/02_persamaan_garis.webp', 'SMA Kelas 10', 'Geometri dan Koordinat', 110, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-040', 'course-math', 'Jarak Dua Titik', 'SMA Kelas 10 • Geometri dan Koordinat', 'text', '# Jarak Dua Titik

![Jarak Dua Titik](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/03_jarak_dua_titik.webp)

## Pengertian & Inti Materi
Rumus jarak dua titik adalah **Pythagoras** dari selisih koordinat `x` dan `y`.

## Rumus / Aturan Kunci
**`d = √((x₂ - x₁)² + (y₂ - y₁)²)`**

## Contoh Soal & Pembahasan
Jarak `(0, 0)` ke `(6, 8)` adalah `√(36 + 64) =` **`10`**.

> **Tips Cepat:** Selisih boleh dibalik karena dikuadratkan.', 'd = √((x₂ - x₁)² + (y₂ - y₁)²)', 'd = √((x₂ - x₁)² + (y₂ - y₁)²)', 'Rumus jarak dua titik adalah **Pythagoras** dari selisih koordinat `x` dan `y`.', 'Selisih boleh dibalik karena dikuadratkan.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/03_jarak_dua_titik.webp', 'SMA Kelas 10', 'Geometri dan Koordinat', 111, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-041', 'course-math', 'Titik Tengah Ruas Garis', 'SMA Kelas 10 • Geometri dan Koordinat', 'text', '# Titik Tengah Ruas Garis

![Titik Tengah Ruas Garis](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/04_titik_tengah.webp)

## Pengertian & Inti Materi
Titik tengah dihitung dengan mengambil **rata-rata** masing-masing koordinat `x` dan `y`.

## Rumus / Aturan Kunci
**`M = ( (x₁ + x₂)/2 ,  (y₁ + y₂)/2 )`**

## Contoh Soal & Pembahasan
Tengah antara `(-2, 5)` dan `(4, 1)` adalah **`(1, 3)`**.

> **Tips Cepat:** Bayangkan mencari rata-rata ujung kiri & kanan.', 'M = ( (x₁ + x₂)/2 ,  (y₁ + y₂)/2 )', 'M = ( (x₁ + x₂)/2 ,  (y₁ + y₂)/2 )', 'Titik tengah dihitung dengan mengambil **rata-rata** masing-masing koordinat `x` dan `y`.', 'Bayangkan mencari rata-rata ujung kiri & kanan.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/04_titik_tengah.webp', 'SMA Kelas 10', 'Geometri dan Koordinat', 112, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-042', 'course-math', 'Gradien (Kemiringan) Garis', 'SMA Kelas 10 • Geometri dan Koordinat', 'text', '# Gradien (Kemiringan) Garis

![Gradien (Kemiringan) Garis](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/05_gradien_garis.webp)

## Pengertian & Inti Materi
Gradien mengukur seberapa curam garis. Rumusnya: **perubahan vertikal (`Δy`) dibagi perubahan horizontal (`Δx`)**.

## Rumus / Aturan Kunci
**`m = (y₂ - y₁) ÷ (x₂ - x₁)`**

## Contoh Soal & Pembahasan
Melalui `(1, 3)` dan `(3, 7)`: `m = (7 - 3) / (3 - 1) =` **`2`**.

> **Tips Cepat:** Garis datar m = 0; garis tegak tak terdefinisi.', 'm = (y₂ - y₁) ÷ (x₂ - x₁)', 'm = (y₂ - y₁) ÷ (x₂ - x₁)', 'Gradien mengukur seberapa curam garis. Rumusnya: **perubahan vertikal (`Δy`) dibagi perubahan horizontal (`Δx`)**.', 'Garis datar m = 0; garis tegak tak terdefinisi.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/05_gradien_garis.webp', 'SMA Kelas 10', 'Geometri dan Koordinat', 113, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-043', 'course-math', 'Persamaan Lingkaran', 'SMA Kelas 10 • Geometri dan Koordinat', 'text', '# Persamaan Lingkaran

![Persamaan Lingkaran](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/06_persamaan_lingkaran.webp)

## Pengertian & Inti Materi
Setiap titik `(x, y)` pada lingkaran memiliki jarak tetap **`r`** ke pusat **`(a, b)`**.

## Rumus / Aturan Kunci
**`(x - a)² + (y - b)² = r²`**

## Contoh Soal & Pembahasan
`(x - 1)² + (y - 1)² = 9` berpusat di **`(1, 1)`** dengan jari-jari **`r = √9 = 3`**.

> **Tips Cepat:** Jangan lupa mengakarkan ruas kanan saat mencari r!', '(x - a)² + (y - b)² = r²', '(x - a)² + (y - b)² = r²', 'Setiap titik `(x, y)` pada lingkaran memiliki jarak tetap **`r`** ke pusat **`(a, b)`**.', 'Jangan lupa mengakarkan ruas kanan saat mencari r!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/06_persamaan_lingkaran.webp', 'SMA Kelas 10', 'Geometri dan Koordinat', 114, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-044', 'course-math', 'Translasi Koordinat', 'SMA Kelas 10 • Geometri dan Koordinat', 'text', '# Translasi Koordinat

![Translasi Koordinat](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/07_translasi_koordinat.webp)

## Pengertian & Inti Materi
Translasi memindahkan setiap titik sejauh `(a, b)` tanpa memutar atau mengubah ukuran bangun.

## Rumus / Aturan Kunci
**`(x, y)  →  (x + a,  y + b)`**

## Contoh Soal & Pembahasan
`A(2, 3)` ditranslasi `T(4, -1)` → **`A''(6, 2)`**.

> **Tips Cepat:** Cukup tambahkan komponen pergeserannya!', '(x, y)  →  (x + a,  y + b)', '(x, y)  →  (x + a,  y + b)', 'Translasi memindahkan setiap titik sejauh `(a, b)` tanpa memutar atau mengubah ukuran bangun.', 'Cukup tambahkan komponen pergeserannya!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/07_translasi_koordinat.webp', 'SMA Kelas 10', 'Geometri dan Koordinat', 115, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-045', 'course-math', 'Rotasi Koordinat', 'SMA Kelas 10 • Geometri dan Koordinat', 'text', '# Rotasi Koordinat

![Rotasi Koordinat](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/08_rotasi_koordinat.webp)

## Pengertian & Inti Materi
Rotasi memutar bangun terhadap titik pusat dengan sudut tertentu. Arah positif selalu **berlawanan jarum jam**.

## Rumus / Aturan Kunci
**`90° CCW: (-y, x)  |  180°: (-x, -y)  |  -90°: (y, -x)`**

## Contoh Soal & Pembahasan
`(3, 1)` dirotasi `+90°` pusat O → **`(-1, 3)`**.

> **Tips Cepat:** Arah positif = berlawanan jarum jam (CCW).', '90° CCW: (-y, x)  |  180°: (-x, -y)  |  -90°: (y, -x)', '90° CCW: (-y, x)  |  180°: (-x, -y)  |  -90°: (y, -x)', 'Rotasi memutar bangun terhadap titik pusat dengan sudut tertentu. Arah positif selalu **berlawanan jarum jam**.', 'Arah positif = berlawanan jarum jam (CCW).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/08_rotasi_koordinat.webp', 'SMA Kelas 10', 'Geometri dan Koordinat', 116, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-046', 'course-math', 'Refleksi Koordinat', 'SMA Kelas 10 • Geometri dan Koordinat', 'text', '# Refleksi Koordinat

![Refleksi Koordinat](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/09_refleksi_koordinat.webp)

## Pengertian & Inti Materi
Refleksi memantulkan bangun terhadap garis cermin sehingga orientasinya terbalik seperti bayangan di kaca.

## Rumus / Aturan Kunci
**`Sumbu X: (x, -y)  |  Sumbu Y: (-x, y)  |  y = x: (y, x)`**

## Contoh Soal & Pembahasan
`(4, -2)` dicerminkan terhadap sumbu Y → **`(-4, -2)`**.

> **Tips Cepat:** Jarak titik asal ke cermin = jarak bayangan ke cermin.', 'Sumbu X: (x, -y)  |  Sumbu Y: (-x, y)  |  y = x: (y, x)', 'Sumbu X: (x, -y)  |  Sumbu Y: (-x, y)  |  y = x: (y, x)', 'Refleksi memantulkan bangun terhadap garis cermin sehingga orientasinya terbalik seperti bayangan di kaca.', 'Jarak titik asal ke cermin = jarak bayangan ke cermin.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/09_refleksi_koordinat.webp', 'SMA Kelas 10', 'Geometri dan Koordinat', 117, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-047', 'course-math', 'Dilatasi (Skala)', 'SMA Kelas 10 • Geometri dan Koordinat', 'text', '# Dilatasi (Skala)

![Dilatasi (Skala)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/10_dilatasi.webp)

## Pengertian & Inti Materi
Dilatasi mengubah **ukuran** bangun berdasarkan faktor skala `k` sambil mempertahankan bentuknya (sebangun).

## Rumus / Aturan Kunci
**`(x, y)  →  (k·x,  k·y)`**

## Contoh Soal & Pembahasan
`(2, 3)` didilatasi `[O, 4]` → **`(8, 12)`**.

> **Tips Cepat:** |k| > 1 diperbesar, 0 < |k| < 1 diperkecil.', '(x, y)  →  (k·x,  k·y)', '(x, y)  →  (k·x,  k·y)', 'Dilatasi mengubah **ukuran** bangun berdasarkan faktor skala `k` sambil mempertahankan bentuknya (sebangun).', '|k| > 1 diperbesar, 0 < |k| < 1 diperkecil.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/10_dilatasi.webp', 'SMA Kelas 10', 'Geometri dan Koordinat', 118, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-048', 'course-math', 'Vektor Dasar', 'SMA Kelas 10 • Geometri dan Koordinat', 'text', '# Vektor Dasar

![Vektor Dasar](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/11_vektor_dasar.webp)

## Pengertian & Inti Materi
Berbeda dari skalar (hanya nilai), **vektor** punya **panjang dan arah**. Penjumlahan komponennya dilakukan terpisah.

## Rumus / Aturan Kunci
**`|v| = √(x² + y²)   |   u + v = (x₁+x₂, y₁+y₂)`**

## Contoh Soal & Pembahasan
Panjang vektor `v = (3, 4)` adalah `√(9 + 16) =` **`5`**.

> **Tips Cepat:** Jumlahkan komponen x dengan x, y dengan y.', '|v| = √(x² + y²)   |   u + v = (x₁+x₂, y₁+y₂)', '|v| = √(x² + y²)   |   u + v = (x₁+x₂, y₁+y₂)', 'Berbeda dari skalar (hanya nilai), **vektor** punya **panjang dan arah**. Penjumlahan komponennya dilakukan terpisah.', 'Jumlahkan komponen x dengan x, y dengan y.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/11_vektor_dasar.webp', 'SMA Kelas 10', 'Geometri dan Koordinat', 119, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-049', 'course-math', 'Persamaan Garis dalam Bidang Koordinat', 'SMA Kelas 10 • Geometri dan Koordinat', 'text', '# Persamaan Garis dalam Bidang Koordinat

![Persamaan Garis dalam Bidang Koordinat](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/12_persamaan_garis_bidang_koordinat.webp)

## Pengertian & Inti Materi
Posisi relatif dua garis pada bidang Kartesius langsung terbaca dari perbandingan gradien (`m₁` dan `m₂`).

## Rumus / Aturan Kunci
**`Titik potong dua garis = solusi SPLDV`**

## Contoh Soal & Pembahasan
Garis `y = 2x + 1` dan `y = -½x + 4` saling **tegak lurus** karena `2 × (-½) = -1`.

> **Tips Cepat:** Samakan y₁ = y₂ untuk mencari titik potong!', 'Titik potong dua garis = solusi SPLDV', 'Titik potong dua garis = solusi SPLDV', 'Posisi relatif dua garis pada bidang Kartesius langsung terbaca dari perbandingan gradien (`m₁` dan `m₂`).', 'Samakan y₁ = y₂ untuk mencari titik potong!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/D_Geometri_dan_Koordinat/12_persamaan_garis_bidang_koordinat.webp', 'SMA Kelas 10', 'Geometri dan Koordinat', 120, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-050', 'course-math', 'Pengukuran Sudut', 'SMA Kelas 10 • Trigonometri', 'text', '# Pengukuran Sudut

![Pengukuran Sudut](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/01_pengukuran_sudut.webp)

## Pengertian & Inti Materi
Dalam trigonometri SMA, sudut diukur dari sumbu X positif: **berlawanan jarum jam bernilai positif**.

## Rumus / Aturan Kunci
**`1 putaran = 360° = 2π rad`**

## Contoh Soal & Pembahasan
Sudut `400°` koterminal dengan `400° - 360° =` **`40°`**.

> **Tips Cepat:** Sudut koterminal berselisih kelipatan 360°.', '1 putaran = 360° = 2π rad', '1 putaran = 360° = 2π rad', 'Dalam trigonometri SMA, sudut diukur dari sumbu X positif: **berlawanan jarum jam bernilai positif**.', 'Sudut koterminal berselisih kelipatan 360°.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/01_pengukuran_sudut.webp', 'SMA Kelas 10', 'Trigonometri', 121, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-051', 'course-math', 'Derajat dan Radian', 'SMA Kelas 10 • Trigonometri', 'text', '# Derajat dan Radian

![Derajat dan Radian](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/02_derajat_dan_radian.webp)

## Pengertian & Inti Materi
Satu radian adalah sudut pusat dengan panjang busur sama dengan jari-jari lingkaran. Patokannya: **`π rad = 180°`**.

## Rumus / Aturan Kunci
**`180° = π rad  ⇒  1 rad ≈ 57,3°`**

## Contoh Soal & Pembahasan
`2π/3 rad = (2 × 180°) ÷ 3 =` **`120°`**.

> **Tips Cepat:** Derajat→Rad kali π/180; Rad→Derajat ganti π = 180°.', '180° = π rad  ⇒  1 rad ≈ 57,3°', '180° = π rad  ⇒  1 rad ≈ 57,3°', 'Satu radian adalah sudut pusat dengan panjang busur sama dengan jari-jari lingkaran. Patokannya: **`π rad = 180°`**.', 'Derajat→Rad kali π/180; Rad→Derajat ganti π = 180°.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/02_derajat_dan_radian.webp', 'SMA Kelas 10', 'Trigonometri', 122, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-052', 'course-math', 'Lingkaran Satuan (Unit Circle)', 'SMA Kelas 10 • Trigonometri', 'text', '# Lingkaran Satuan (Unit Circle)

![Lingkaran Satuan (Unit Circle)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/03_lingkaran_satuan.webp)

## Pengertian & Inti Materi
Pada lingkaran satuan (`r = 1`), **`cos θ` = koordinat X** dan **`sin θ` = koordinat Y**.

## Rumus / Aturan Kunci
**`Setiap titik P(x, y) = (cos θ, sin θ)`**

## Contoh Soal & Pembahasan
Di Kuadran II (`90°–180°`), hanya **`sin`** (dan `csc`) yang positif.

> **Tips Cepat:** Hafalkan tanda kuadran: ''All-Sin-Tan-Cos''!', 'Setiap titik P(x, y) = (cos θ, sin θ)', 'Setiap titik P(x, y) = (cos θ, sin θ)', 'Pada lingkaran satuan (`r = 1`), **`cos θ` = koordinat X** dan **`sin θ` = koordinat Y**.', 'Hafalkan tanda kuadran: ''All-Sin-Tan-Cos''!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/03_lingkaran_satuan.webp', 'SMA Kelas 10', 'Trigonometri', 123, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-053', 'course-math', 'Nilai Sinus, Cosinus, dan Tangen', 'SMA Kelas 10 • Trigonometri', 'text', '# Nilai Sinus, Cosinus, dan Tangen

![Nilai Sinus, Cosinus, dan Tangen](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/04_nilai_sin_cos_tan.webp)

## Pengertian & Inti Materi
Tentukan dulu **kuadrannya** untuk tanda `(+)/(−)`, lalu gunakan sudut lancip padanannya.

## Rumus / Aturan Kunci
**`tan θ = sin θ / cos θ  |  csc=1/sin, sec=1/cos, cot=1/tan`**

## Contoh Soal & Pembahasan
`sin 150° = sin(180° - 30°) = +sin 30° =` **`½`**.

> **Tips Cepat:** Gunakan sudut relasi terhadap 180° atau 360°.', 'tan θ = sin θ / cos θ  |  csc=1/sin, sec=1/cos, cot=1/tan', 'tan θ = sin θ / cos θ  |  csc=1/sin, sec=1/cos, cot=1/tan', 'Tentukan dulu **kuadrannya** untuk tanda `(+)/(−)`, lalu gunakan sudut lancip padanannya.', 'Gunakan sudut relasi terhadap 180° atau 360°.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/04_nilai_sin_cos_tan.webp', 'SMA Kelas 10', 'Trigonometri', 124, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-054', 'course-math', 'Grafik Fungsi Trigonometri', 'SMA Kelas 10 • Trigonometri', 'text', '# Grafik Fungsi Trigonometri

![Grafik Fungsi Trigonometri](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/05_grafik_fungsi_trigonometri.webp)

## Pengertian & Inti Materi
Grafik `sin` dan `cos` adalah gelombang periodik yang berulang setiap **`2π` (360°)** dengan tinggi maksimum `1` dan minimum `-1`.

## Rumus / Aturan Kunci
**`y = A sin(kx)  →  Amplitudo = |A|,  Periode = 360°/k`**

## Contoh Soal & Pembahasan
Untuk `y = 3 sin(2x)`: amplitudonya **`3`**, periodenya `360° / 2 =` **`180°`**.

> **Tips Cepat:** sin dimulai di (0, 0), cos dimulai di (0, 1).', 'y = A sin(kx)  →  Amplitudo = |A|,  Periode = 360°/k', 'y = A sin(kx)  →  Amplitudo = |A|,  Periode = 360°/k', 'Grafik `sin` dan `cos` adalah gelombang periodik yang berulang setiap **`2π` (360°)** dengan tinggi maksimum `1` dan minimum `-1`.', 'sin dimulai di (0, 0), cos dimulai di (0, 1).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/05_grafik_fungsi_trigonometri.webp', 'SMA Kelas 10', 'Trigonometri', 125, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-055', 'course-math', 'Identitas Trigonometri Dasar', 'SMA Kelas 10 • Trigonometri', 'text', '# Identitas Trigonometri Dasar

![Identitas Trigonometri Dasar](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/06_identitas_trigonometri_dasar.webp)

## Pengertian & Inti Materi
Identitas Pythagoras **`sin²θ + cos²θ = 1`** menjadi jembatan untuk menghubungkan seluruh fungsi trigonometri.

## Rumus / Aturan Kunci
**`sin²θ + cos²θ = 1`**

## Contoh Soal & Pembahasan
Jika `sin θ = 3/5` (Kuadran I), maka `cos θ = √(1 - 9/25) =` **`4/5`**.

> **Tips Cepat:** Turunan langsung dari Pythagoras pada lingkaran satuan!', 'sin²θ + cos²θ = 1', 'sin²θ + cos²θ = 1', 'Identitas Pythagoras **`sin²θ + cos²θ = 1`** menjadi jembatan untuk menghubungkan seluruh fungsi trigonometri.', 'Turunan langsung dari Pythagoras pada lingkaran satuan!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/06_identitas_trigonometri_dasar.webp', 'SMA Kelas 10', 'Trigonometri', 126, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-056', 'course-math', 'Sudut Istimewa Trigonometri', 'SMA Kelas 10 • Trigonometri', 'text', '# Sudut Istimewa Trigonometri

![Sudut Istimewa Trigonometri](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/07_sudut_istimewa.webp)

## Pengertian & Inti Materi
Gunakan pola **`½√n`** (`n = 0, 1, 2, 3, 4`) untuk mengingat nilai eksak sudut istimewa tanpa kalkulator.

## Rumus / Aturan Kunci
**`sin: ½√0, ½√1, ½√2, ½√3, ½√4`**

## Contoh Soal & Pembahasan
`sin 45° + cos 45° = ½√2 + ½√2 =` **`√2`**.

> **Tips Cepat:** Pola akar 0–1–2–3–4 super gampang dihafal!', 'sin: ½√0, ½√1, ½√2, ½√3, ½√4', 'sin: ½√0, ½√1, ½√2, ½√3, ½√4', 'Gunakan pola **`½√n`** (`n = 0, 1, 2, 3, 4`) untuk mengingat nilai eksak sudut istimewa tanpa kalkulator.', 'Pola akar 0–1–2–3–4 super gampang dihafal!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/07_sudut_istimewa.webp', 'SMA Kelas 10', 'Trigonometri', 127, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-057', 'course-math', 'Aturan Sinus', 'SMA Kelas 10 • Trigonometri', 'text', '# Aturan Sinus

![Aturan Sinus](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/08_aturan_sinus.webp)

## Pengertian & Inti Materi
Aturan sinus menghubungkan setiap sisi dengan **`sin`** sudut yang berada tepat di depannya.

## Rumus / Aturan Kunci
**`a / sin A = b / sin B = c / sin C`**

## Contoh Soal & Pembahasan
Cek dulu apakah soal memberi **pasangan sisi dan sudut yang berhadapan**.

> **Tips Cepat:** Pakai bila ada sepasang sisi & sudut berhadapan!', 'a / sin A = b / sin B = c / sin C', 'a / sin A = b / sin B = c / sin C', 'Aturan sinus menghubungkan setiap sisi dengan **`sin`** sudut yang berada tepat di depannya.', 'Pakai bila ada sepasang sisi & sudut berhadapan!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/08_aturan_sinus.webp', 'SMA Kelas 10', 'Trigonometri', 128, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-058', 'course-math', 'Aturan Cosinus', 'SMA Kelas 10 • Trigonometri', 'text', '# Aturan Cosinus

![Aturan Cosinus](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/09_aturan_cosinus.webp)

## Pengertian & Inti Materi
Aturan cosinus digunakan saat diketahui **2 sisi dan sudut apitnya** atau **ketiga sisi segitiga**.

## Rumus / Aturan Kunci
**`c² = a² + b² - 2ab · cos C`**

## Contoh Soal & Pembahasan
Bila `∠C = 90°`, rumus otomatis menyederhana menjadi Pythagoras biasa.

> **Tips Cepat:** Pakai untuk pola Sisi-Sudut-Sisi (S-Sd-S) atau 3 sisi.', 'c² = a² + b² - 2ab · cos C', 'c² = a² + b² - 2ab · cos C', 'Aturan cosinus digunakan saat diketahui **2 sisi dan sudut apitnya** atau **ketiga sisi segitiga**.', 'Pakai untuk pola Sisi-Sudut-Sisi (S-Sd-S) atau 3 sisi.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/09_aturan_cosinus.webp', 'SMA Kelas 10', 'Trigonometri', 129, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-059', 'course-math', 'Luas Segitiga dengan Trigonometri', 'SMA Kelas 10 • Trigonometri', 'text', '# Luas Segitiga dengan Trigonometri

![Luas Segitiga dengan Trigonometri](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/10_luas_segitiga_trigonometri.webp)

## Pengertian & Inti Materi
Cukup kalikan setengah dari dua sisi yang berdekatan dengan **`sin` sudut di antara keduanya**.

## Rumus / Aturan Kunci
**`L = ½ · a · b · sin C`**

## Contoh Soal & Pembahasan
Sisi `6 cm` dan `8 cm` mengapit sudut `30°`: `L = ½·6·8·½ =` **`12 cm²`**.

> **Tips Cepat:** Tidak perlu mencari tinggi tegak lurus!', 'L = ½ · a · b · sin C', 'L = ½ · a · b · sin C', 'Cukup kalikan setengah dari dua sisi yang berdekatan dengan **`sin` sudut di antara keduanya**.', 'Tidak perlu mencari tinggi tegak lurus!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/10_luas_segitiga_trigonometri.webp', 'SMA Kelas 10', 'Trigonometri', 130, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-060', 'course-math', 'Persamaan Trigonometri Sederhana', 'SMA Kelas 10 • Trigonometri', 'text', '# Persamaan Trigonometri Sederhana

![Persamaan Trigonometri Sederhana](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/11_persamaan_trigonometri_sederhana.webp)

## Pengertian & Inti Materi
Karena sifatnya periodik, persamaan trigonometri sering memiliki **lebih dari satu solusi** dalam rentang `0°–360°`.

## Rumus / Aturan Kunci
**`sin x = sin α → x = α + k·360° atau (180°-α) + k·360°`**

## Contoh Soal & Pembahasan
`sin x = ½` pada `[0°, 360°]` → **`x = 30°`** atau **`x = 150°`**.

> **Tips Cepat:** Cek kuadran mana saja yang bernilai positif/negatif!', 'sin x = sin α → x = α + k·360° atau (180°-α) + k·360°', 'sin x = sin α → x = α + k·360° atau (180°-α) + k·360°', 'Karena sifatnya periodik, persamaan trigonometri sering memiliki **lebih dari satu solusi** dalam rentang `0°–360°`.', 'Cek kuadran mana saja yang bernilai positif/negatif!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/E_Trigonometri/11_persamaan_trigonometri_sederhana.webp', 'SMA Kelas 10', 'Trigonometri', 131, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-061', 'course-math', 'Ukuran Pemusatan Data', 'SMA Kelas 10 • Statistika dan Peluang', 'text', '# Ukuran Pemusatan Data

![Ukuran Pemusatan Data](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/01_ukuran_pemusatan_data.webp)

## Pengertian & Inti Materi
Mean = rata-rata hitung, Median = posisi tengah, Modus = paling sering muncul. Pilih sesuai jenis dan bentuk data.

## Rumus / Aturan Kunci
**`Mean = Σ(fᵢ·xᵢ) / Σfᵢ`**

## Contoh Soal & Pembahasan
Bila ada data ekstrem yang sangat besar/kecil, **Median** lebih representatif.

> **Tips Cepat:** Gunakan Median jika ada nilai ekstrem (outlier)!', 'Mean = Σ(fᵢ·xᵢ) / Σfᵢ', 'Mean = Σ(fᵢ·xᵢ) / Σfᵢ', 'Mean = rata-rata hitung, Median = posisi tengah, Modus = paling sering muncul. Pilih sesuai jenis dan bentuk data.', 'Gunakan Median jika ada nilai ekstrem (outlier)!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/01_ukuran_pemusatan_data.webp', 'SMA Kelas 10', 'Statistika dan Peluang', 132, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-062', 'course-math', 'Ukuran Penyebaran Data', 'SMA Kelas 10 • Statistika dan Peluang', 'text', '# Ukuran Penyebaran Data

![Ukuran Penyebaran Data](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/02_ukuran_penyebaran_data.webp)

## Pengertian & Inti Materi
Ukuran penyebaran menunjukkan apakah data berkumpul rapat dekat rata-rata atau tersebar lebar.

## Rumus / Aturan Kunci
**`Range = Maks - Min  |  IQR = Q3 - Q1  |  s = √varians`**

## Contoh Soal & Pembahasan
Tim dengan simpangan baku lebih kecil berarti performanya **lebih stabil**.

> **Tips Cepat:** Penyebaran kecil = data seragam/konsisten.', 'Range = Maks - Min  |  IQR = Q3 - Q1  |  s = √varians', 'Range = Maks - Min  |  IQR = Q3 - Q1  |  s = √varians', 'Ukuran penyebaran menunjukkan apakah data berkumpul rapat dekat rata-rata atau tersebar lebar.', 'Penyebaran kecil = data seragam/konsisten.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/02_ukuran_penyebaran_data.webp', 'SMA Kelas 10', 'Statistika dan Peluang', 133, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-063', 'course-math', 'Varians (Ragam)', 'SMA Kelas 10 • Statistika dan Peluang', 'text', '# Varians (Ragam)

![Varians (Ragam)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/03_varians.webp)

## Pengertian & Inti Materi
Varians mengukur seberapa jauh data menyimpang dari rata-rata dalam satuan **kuadrat**.

## Rumus / Aturan Kunci
**`s² = Σ(xᵢ - x̄)² ÷ n  (populasi: σ², sampel: n-1)`**

## Contoh Soal & Pembahasan
Data `2, 4, 6`: `x̄ = 4`, `s² = ((2-4)² + 0 + (6-4)²) / 3 =` **`8/3 ≈ 2,67`**.

> **Tips Cepat:** Kuadrat memastikan selisih negatif tak saling menghilangkan.', 's² = Σ(xᵢ - x̄)² ÷ n  (populasi: σ², sampel: n-1)', 's² = Σ(xᵢ - x̄)² ÷ n  (populasi: σ², sampel: n-1)', 'Varians mengukur seberapa jauh data menyimpang dari rata-rata dalam satuan **kuadrat**.', 'Kuadrat memastikan selisih negatif tak saling menghilangkan.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/03_varians.webp', 'SMA Kelas 10', 'Statistika dan Peluang', 134, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-064', 'course-math', 'Simpangan Baku (Standar Deviasi)', 'SMA Kelas 10 • Statistika dan Peluang', 'text', '# Simpangan Baku (Standar Deviasi)

![Simpangan Baku (Standar Deviasi)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/04_simpangan_baku.webp)

## Pengertian & Inti Materi
Simpangan baku adalah **akar kuadrat varians** sehingga satuannya kembali sama dengan data awal.

## Rumus / Aturan Kunci
**`s = √(Varians) = √s²`**

## Contoh Soal & Pembahasan
Jika varians nilai ulangan adalah `16`, maka simpangan bakunya **`s = 4`** poin.

> **Tips Cepat:** Semakin kecil s, semakin dekat data ke mean!', 's = √(Varians) = √s²', 's = √(Varians) = √s²', 'Simpangan baku adalah **akar kuadrat varians** sehingga satuannya kembali sama dengan data awal.', 'Semakin kecil s, semakin dekat data ke mean!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/04_simpangan_baku.webp', 'SMA Kelas 10', 'Statistika dan Peluang', 135, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-065', 'course-math', 'Distribusi Data', 'SMA Kelas 10 • Statistika dan Peluang', 'text', '# Distribusi Data

![Distribusi Data](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/05_distribusi_data.webp)

## Pengertian & Inti Materi
Distribusi data menunjukkan bagaimana nilai tersebar — bentuk paling terkenal adalah **distribusi normal (kurva lonceng)**.

## Rumus / Aturan Kunci
**`Aturan 68–95–99,7 pada distribusi simetris`**

## Contoh Soal & Pembahasan
Pada kurva normal, sekitar **68%** data berada dalam rentang `1` simpangan baku dari rata-rata.

> **Tips Cepat:** Kenali distribusi simetris, miring kiri, dan miring kanan.', 'Aturan 68–95–99,7 pada distribusi simetris', 'Aturan 68–95–99,7 pada distribusi simetris', 'Distribusi data menunjukkan bagaimana nilai tersebar — bentuk paling terkenal adalah **distribusi normal (kurva lonceng)**.', 'Kenali distribusi simetris, miring kiri, dan miring kanan.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/05_distribusi_data.webp', 'SMA Kelas 10', 'Statistika dan Peluang', 136, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-066', 'course-math', 'Korelasi', 'SMA Kelas 10 • Statistika dan Peluang', 'text', '# Korelasi

![Korelasi](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/06_korelasi.webp)

## Pengertian & Inti Materi
Korelasi menunjukkan seberapa erat dua variabel bergerak bersama. Nilai **`r`** selalu di antara **`-1` sampai `+1`**.

## Rumus / Aturan Kunci
**`-1 ≤ r ≤ 1  |  r ≈ +1 positif kuat, r ≈ -1 negatif kuat`**

## Contoh Soal & Pembahasan
Nilai `r = 0,88` menunjukkan hubungan **positif kuat**.

> **Tips Cepat:** Korelasi tidak selalu berarti sebab-akibat!', '-1 ≤ r ≤ 1  |  r ≈ +1 positif kuat, r ≈ -1 negatif kuat', '-1 ≤ r ≤ 1  |  r ≈ +1 positif kuat, r ≈ -1 negatif kuat', 'Korelasi menunjukkan seberapa erat dua variabel bergerak bersama. Nilai **`r`** selalu di antara **`-1` sampai `+1`**.', 'Korelasi tidak selalu berarti sebab-akibat!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/06_korelasi.webp', 'SMA Kelas 10', 'Statistika dan Peluang', 137, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-067', 'course-math', 'Diagram Pencar (Scatter Plot)', 'SMA Kelas 10 • Statistika dan Peluang', 'text', '# Diagram Pencar (Scatter Plot)

![Diagram Pencar (Scatter Plot)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/07_diagram_pencar.webp)

## Pengertian & Inti Materi
Diagram pencar memetakan pasangan data `(x, y)` sebagai titik-titik untuk melihat pola hubungan atau tren.

## Rumus / Aturan Kunci
**`Tiap titik mewakili 1 pasangan data (x, y)`**

## Contoh Soal & Pembahasan
Jika titik membentuk pola menanjak dari kiri bawah ke kanan atas → korelasi **positif**.

> **Tips Cepat:** Lihat arah tren titik dari kiri ke kanan.', 'Tiap titik mewakili 1 pasangan data (x, y)', 'Tiap titik mewakili 1 pasangan data (x, y)', 'Diagram pencar memetakan pasangan data `(x, y)` sebagai titik-titik untuk melihat pola hubungan atau tren.', 'Lihat arah tren titik dari kiri ke kanan.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/07_diagram_pencar.webp', 'SMA Kelas 10', 'Statistika dan Peluang', 138, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-068', 'course-math', 'Regresi Linear Sederhana', 'SMA Kelas 10 • Statistika dan Peluang', 'text', '# Regresi Linear Sederhana

![Regresi Linear Sederhana](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/08_regresi_linear_sederhana.webp)

## Pengertian & Inti Materi
Regresi linear mencari **persamaan garis lurus terbaik** agar kita dapat memprediksi nilai `y` berdasarkan `x`.

## Rumus / Aturan Kunci
**`ŷ = a + bx`**

## Contoh Soal & Pembahasan
Kemiringan `b = 1,4` artinya setiap `+1` jam belajar menaikkan prediksi nilai sekitar **`+1,4`** poin.

> **Tips Cepat:** Garis meminimalkan total kuadrat jarak vertikal ke titik.', 'ŷ = a + bx', 'ŷ = a + bx', 'Regresi linear mencari **persamaan garis lurus terbaik** agar kita dapat memprediksi nilai `y` berdasarkan `x`.', 'Garis meminimalkan total kuadrat jarak vertikal ke titik.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/08_regresi_linear_sederhana.webp', 'SMA Kelas 10', 'Statistika dan Peluang', 139, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-069', 'course-math', 'Prinsip Pencacahan', 'SMA Kelas 10 • Statistika dan Peluang', 'text', '# Prinsip Pencacahan

![Prinsip Pencacahan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/09_prinsip_pencacahan.webp)

## Pengertian & Inti Materi
Gunakan **tambah** untuk pilihan alternatif (`ATAU`), dan **kali** untuk pilihan berurutan (`DAN`).

## Rumus / Aturan Kunci
**`ATAU → m + n   |   DAN → m × n`**

## Contoh Soal & Pembahasan
3 pilihan minum dan 4 pilihan makan = `3 × 4 =` **`12`** paket.

> **Tips Cepat:** Cek apakah pilihan saling lepas atau berurutan!', 'ATAU → m + n   |   DAN → m × n', 'ATAU → m + n   |   DAN → m × n', 'Gunakan **tambah** untuk pilihan alternatif (`ATAU`), dan **kali** untuk pilihan berurutan (`DAN`).', 'Cek apakah pilihan saling lepas atau berurutan!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/09_prinsip_pencacahan.webp', 'SMA Kelas 10', 'Statistika dan Peluang', 140, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-070', 'course-math', 'Permutasi', 'SMA Kelas 10 • Statistika dan Peluang', 'text', '# Permutasi

![Permutasi](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/10_permutasi.webp)

## Pengertian & Inti Materi
Permutasi dipakai ketika **urutan berpengaruh** (juara 1-2-3, PIN, jabatan berbeda).

## Rumus / Aturan Kunci
**`P(n, r) = n! ÷ (n - r)!`**

## Contoh Soal & Pembahasan
`P(5, 2) = 5 × 4 =` **`20`** susunan.

> **Tips Cepat:** Contoh: juara 1-2-3, jabatan ketua-sekretaris, PIN.', 'P(n, r) = n! ÷ (n - r)!', 'P(n, r) = n! ÷ (n - r)!', 'Permutasi dipakai ketika **urutan berpengaruh** (juara 1-2-3, PIN, jabatan berbeda).', 'Contoh: juara 1-2-3, jabatan ketua-sekretaris, PIN.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/10_permutasi.webp', 'SMA Kelas 10', 'Statistika dan Peluang', 141, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-071', 'course-math', 'Kombinasi', 'SMA Kelas 10 • Statistika dan Peluang', 'text', '# Kombinasi

![Kombinasi](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/11_kombinasi.webp)

## Pengertian & Inti Materi
Kombinasi dipakai saat **urutan tidak penting** (memilih anggota tim atau jabat tangan).

## Rumus / Aturan Kunci
**`C(n, r) = n! ÷ (r! · (n - r)!)`**

## Contoh Soal & Pembahasan
`C(5, 2) = (5 × 4) ÷ 2 =` **`10`** cara.

> **Tips Cepat:** Contoh: memilih tim, jabat tangan, ambil bola acak.', 'C(n, r) = n! ÷ (r! · (n - r)!)', 'C(n, r) = n! ÷ (r! · (n - r)!)', 'Kombinasi dipakai saat **urutan tidak penting** (memilih anggota tim atau jabat tangan).', 'Contoh: memilih tim, jabat tangan, ambil bola acak.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/11_kombinasi.webp', 'SMA Kelas 10', 'Statistika dan Peluang', 142, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-072', 'course-math', 'Peluang Bersyarat (Pengayaan)', 'SMA Kelas 10 • Statistika dan Peluang', 'text', '# Peluang Bersyarat (Pengayaan)

![Peluang Bersyarat (Pengayaan)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/12_peluang_bersyarat.webp)

## Pengertian & Inti Materi
Peluang bersyarat menghitung kemungkinan `A` terjadi ketika kita sudah tahu `B` pasti terjadi — sehingga pembaginya menjadi **`P(B)`**.

## Rumus / Aturan Kunci
**`P(A | B) = P(A ∩ B) ÷ P(B)   (P(B) > 0)`**

## Contoh Soal & Pembahasan
Penyebut rumus selalu kejadian yang **sudah diketahui** (setelah garis tegak `|`).

> **Tips Cepat:** Ruang sampel menyempit hanya ke kejadian B!', 'P(A | B) = P(A ∩ B) ÷ P(B)   (P(B) > 0)', 'P(A | B) = P(A ∩ B) ÷ P(B)   (P(B) > 0)', 'Peluang bersyarat menghitung kemungkinan `A` terjadi ketika kita sudah tahu `B` pasti terjadi — sehingga pembaginya menjadi **`P(B)`**.', 'Ruang sampel menyempit hanya ke kejadian B!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/F_Statistika_dan_Peluang/12_peluang_bersyarat.webp', 'SMA Kelas 10', 'Statistika dan Peluang', 143, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-073', 'course-math', 'Pola Bilangan', 'SMA Kelas 10 • Barisan dan Deret', 'text', '# Pola Bilangan

![Pola Bilangan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/G_Barisan_dan_Deret/01_pola_bilangan.webp)

## Pengertian & Inti Materi
Pola bilangan adalah susunan angka yang mengikuti aturan tetap. Cek selisih atau rasio antar suku berurutan.

## Rumus / Aturan Kunci
**`Cek selisih (+ / −) dulu, lalu rasio (× / ÷)`**

## Contoh Soal & Pembahasan
Fibonacci: `1, 1, 2, 3, 5, 8` → suku berikutnya `5 + 8 =` **`13`**.

> **Tips Cepat:** Uji polamu minimal pada 3 suku berturut-turut!', 'Cek selisih (+ / −) dulu, lalu rasio (× / ÷)', 'Cek selisih (+ / −) dulu, lalu rasio (× / ÷)', 'Pola bilangan adalah susunan angka yang mengikuti aturan tetap. Cek selisih atau rasio antar suku berurutan.', 'Uji polamu minimal pada 3 suku berturut-turut!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/G_Barisan_dan_Deret/01_pola_bilangan.webp', 'SMA Kelas 10', 'Barisan dan Deret', 144, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-074', 'course-math', 'Barisan Aritmetika', 'SMA Kelas 10 • Barisan dan Deret', 'text', '# Barisan Aritmetika

![Barisan Aritmetika](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/G_Barisan_dan_Deret/02_barisan_aritmetika.webp)

## Pengertian & Inti Materi
Barisan aritmetika selalu bertambah atau berkurang dengan angka tetap (**beda `b`**).

## Rumus / Aturan Kunci
**`Uₙ = a + (n - 1)b`**

## Contoh Soal & Pembahasan
Barisan `2, 5, 8, 11, ...`: `a = 2`, `b = 3` → `U₁₀ = 2 + 9×3 =` **`29`**.

> **Tips Cepat:** b = U₂ - U₁ (bisa positif maupun negatif).', 'Uₙ = a + (n - 1)b', 'Uₙ = a + (n - 1)b', 'Barisan aritmetika selalu bertambah atau berkurang dengan angka tetap (**beda `b`**).', 'b = U₂ - U₁ (bisa positif maupun negatif).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/G_Barisan_dan_Deret/02_barisan_aritmetika.webp', 'SMA Kelas 10', 'Barisan dan Deret', 145, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-075', 'course-math', 'Deret Aritmetika', 'SMA Kelas 10 • Barisan dan Deret', 'text', '# Deret Aritmetika

![Deret Aritmetika](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/G_Barisan_dan_Deret/03_deret_aritmetika.webp)

## Pengertian & Inti Materi
Deret aritmetika menjumlahkan suku-suku aritmetika menggunakan rumus pasangan Gauss **`(n/2)(a + Uₙ)`**.

## Rumus / Aturan Kunci
**`Sₙ = (n/2)(a + Uₙ)  =  (n/2)(2a + (n-1)b)`**

## Contoh Soal & Pembahasan
Jumlah `1 + 2 + 3 + ... + 10` = `(10/2)(1 + 10) =` **`55`**.

> **Tips Cepat:** Pakai (n/2)(a + Uₙ) bila suku terakhir diketahui!', 'Sₙ = (n/2)(a + Uₙ)  =  (n/2)(2a + (n-1)b)', 'Sₙ = (n/2)(a + Uₙ)  =  (n/2)(2a + (n-1)b)', 'Deret aritmetika menjumlahkan suku-suku aritmetika menggunakan rumus pasangan Gauss **`(n/2)(a + Uₙ)`**.', 'Pakai (n/2)(a + Uₙ) bila suku terakhir diketahui!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/G_Barisan_dan_Deret/03_deret_aritmetika.webp', 'SMA Kelas 10', 'Barisan dan Deret', 146, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-076', 'course-math', 'Barisan Geometri', 'SMA Kelas 10 • Barisan dan Deret', 'text', '# Barisan Geometri

![Barisan Geometri](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/G_Barisan_dan_Deret/04_barisan_geometri.webp)

## Pengertian & Inti Materi
Barisan geometri dikalikan dengan bilangan tetap (**rasio `r`**) pada setiap langkah.

## Rumus / Aturan Kunci
**`Uₙ = a · rⁿ⁻¹`**

## Contoh Soal & Pembahasan
Barisan `3, 6, 12, ...`: `a = 3`, `r = 2` → `U₅ = 3 × 2⁴ =` **`48`**.

> **Tips Cepat:** r = U₂ ÷ U₁ (selalu suku kanan bagi kiri!).', 'Uₙ = a · rⁿ⁻¹', 'Uₙ = a · rⁿ⁻¹', 'Barisan geometri dikalikan dengan bilangan tetap (**rasio `r`**) pada setiap langkah.', 'r = U₂ ÷ U₁ (selalu suku kanan bagi kiri!).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/G_Barisan_dan_Deret/04_barisan_geometri.webp', 'SMA Kelas 10', 'Barisan dan Deret', 147, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-077', 'course-math', 'Deret Geometri', 'SMA Kelas 10 • Barisan dan Deret', 'text', '# Deret Geometri

![Deret Geometri](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/G_Barisan_dan_Deret/05_deret_geometri.webp)

## Pengertian & Inti Materi
Untuk menjumlahkan barisan geometri sampai tak hingga dengan rasio `-1 < r < 1`, pakai **`S∞ = a / (1 - r)`**.

## Rumus / Aturan Kunci
**`Sₙ = a(rⁿ - 1)/(r - 1)   |   S∞ = a / (1 - r)  (|r| < 1)`**

## Contoh Soal & Pembahasan
`8 + 4 + 2 + 1 + ...` (`r = ½`): `S∞ = 8 / (1 - ½) =` **`16`**.

> **Tips Cepat:** Deret tak hingga hanya konvergen jika -1 < r < 1!', 'Sₙ = a(rⁿ - 1)/(r - 1)   |   S∞ = a / (1 - r)  (|r| < 1)', 'Sₙ = a(rⁿ - 1)/(r - 1)   |   S∞ = a / (1 - r)  (|r| < 1)', 'Untuk menjumlahkan barisan geometri sampai tak hingga dengan rasio `-1 < r < 1`, pakai **`S∞ = a / (1 - r)`**.', 'Deret tak hingga hanya konvergen jika -1 < r < 1!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/G_Barisan_dan_Deret/05_deret_geometri.webp', 'SMA Kelas 10', 'Barisan dan Deret', 148, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-078', 'course-math', 'Notasi Sigma (Σ)', 'SMA Kelas 10 • Barisan dan Deret', 'text', '# Notasi Sigma (Σ)

![Notasi Sigma (Σ)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/G_Barisan_dan_Deret/06_notasi_sigma.webp)

## Pengertian & Inti Materi
Notasi sigma (`Σ`) adalah cara singkat menulis penjumlahan berurutan dengan satu baris rumus.

## Rumus / Aturan Kunci
**`∑ᵢ₌₁ⁿ Uᵢ = U₁ + U₂ + ... + Uₙ`**

## Contoh Soal & Pembahasan
`∑ᵢ₌₁³ i² = 1² + 2² + 3² = 1 + 4 + 9 =` **`14`**.

> **Tips Cepat:** Huruf Σ adalah simbol ''Sigma'' (artinya jumlahkan!).', '∑ᵢ₌₁ⁿ Uᵢ = U₁ + U₂ + ... + Uₙ', '∑ᵢ₌₁ⁿ Uᵢ = U₁ + U₂ + ... + Uₙ', 'Notasi sigma (`Σ`) adalah cara singkat menulis penjumlahan berurutan dengan satu baris rumus.', 'Huruf Σ adalah simbol ''Sigma'' (artinya jumlahkan!).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/G_Barisan_dan_Deret/06_notasi_sigma.webp', 'SMA Kelas 10', 'Barisan dan Deret', 149, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma10-079', 'course-math', 'Penerapan Barisan dan Deret', 'SMA Kelas 10 • Barisan dan Deret', 'text', '# Penerapan Barisan dan Deret

![Penerapan Barisan dan Deret](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/G_Barisan_dan_Deret/07_penerapan_barisan_dan_deret.webp)

## Pengertian & Inti Materi
Tentukan dulu jenis polanya (**tambah tetap** = aritmetika, **persen/lipat** = geometri) dan apakah yang dicari **`Uₙ`** atau total **`Sₙ`**.

## Rumus / Aturan Kunci
**`Tambah tetap → Aritmetika | Lipat (%) → Geometri`**

## Contoh Soal & Pembahasan
Bola jatuh dari `10 m`, memantul `½` tinggi tiap kali → total lintasan pakai deret geometri tak hingga.

> **Tips Cepat:** Identifikasi dulu apakah selisih atau rasionya yang tetap!', 'Tambah tetap → Aritmetika | Lipat (%) → Geometri', 'Tambah tetap → Aritmetika | Lipat (%) → Geometri', 'Tentukan dulu jenis polanya (**tambah tetap** = aritmetika, **persen/lipat** = geometri) dan apakah yang dicari **`Uₙ`** atau total **`Sₙ`**.', 'Identifikasi dulu apakah selisih atau rasionya yang tetap!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_10_79_Topik/G_Barisan_dan_Deret/07_penerapan_barisan_dan_deret.webp', 'SMA Kelas 10', 'Barisan dan Deret', 150, 30)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-001', 'course-math', 'Polinomial Tingkat Lanjut', 'SMA Kelas 11 • Aljabar dan Fungsi Lanjutan', 'text', '# Polinomial Tingkat Lanjut
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan*

![Ilustrasi Polinomial Tingkat Lanjut](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/01_polinomial_tingkat_lanjut.webp)

## Pengertian & Inti Materi
Polinomial derajat tinggi memiliki paling banyak n akar real dan n−1 titik belok/ekstrem lokal.

## Rumus / Aturan Kunci
**`P(x) = aₙxⁿ + aₙ₋₁xⁿ⁻¹ + ... + a₁x + a₀`**

## Contoh Soal & Pembahasan
Untuk P(x) = x³ − 2x² − x + 2, faktornya (x−2)(x−1)(x+1) sehingga akarnya x = −1, 1, 2.

> **Tips Cepat:** Perhatikan pangkat tertinggi dan tanda koefisien utama untuk menebak ujung grafik.', 'P(x) = aₙxⁿ + aₙ₋₁xⁿ⁻¹ + ... + a₁x + a₀', 'P(x) = aₙxⁿ + aₙ₋₁xⁿ⁻¹ + ... + a₁x + a₀', 'Polinomial derajat tinggi memiliki paling banyak n akar real dan n−1 titik belok/ekstrem lokal.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan* Perhatikan pangkat tertinggi dan tanda koefisien utama untuk menebak ujung grafik.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/01_polinomial_tingkat_lanjut.webp', 'SMA Kelas 11', 'Aljabar dan Fungsi Lanjutan', 151, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-002', 'course-math', 'Pembagian Polinomial', 'SMA Kelas 11 • Aljabar dan Fungsi Lanjutan', 'text', '# Pembagian Polinomial
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan*

![Ilustrasi Pembagian Polinomial](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/02_pembagian_polinomial.webp)

## Pengertian & Inti Materi
Pembagian polinomial memecah P(x) oleh Q(x) menjadi hasil bagi H(x) dan sisa S(x).

## Rumus / Aturan Kunci
**`P(x) = Pembagi(x) · Hasil(x) + Sisa(x)`**

## Contoh Soal & Pembahasan
Dibagi (x − 2), koefisien hasil bagi langsung muncul di baris bawah tabel Horner.

> **Tips Cepat:** Pada Horner, jangan lupa tulis koefisien 0 untuk suku pangkat yang hilang.', 'P(x) = Pembagi(x) · Hasil(x) + Sisa(x)', 'P(x) = Pembagi(x) · Hasil(x) + Sisa(x)', 'Pembagian polinomial memecah P(x) oleh Q(x) menjadi hasil bagi H(x) dan sisa S(x).', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan* Pada Horner, jangan lupa tulis koefisien 0 untuk suku pangkat yang hilang.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/02_pembagian_polinomial.webp', 'SMA Kelas 11', 'Aljabar dan Fungsi Lanjutan', 152, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-003', 'course-math', 'Teorema Sisa dan Faktor', 'SMA Kelas 11 • Aljabar dan Fungsi Lanjutan', 'text', '# Teorema Sisa dan Faktor
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan*

![Ilustrasi Teorema Sisa dan Faktor](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/03_teorema_sisa_dan_faktor.webp)

## Pengertian & Inti Materi
Teorema sisa menghemat waktu saat hanya sisa pembagian yang ditanyakan; jika sisa = 0 maka itu faktor.

## Rumus / Aturan Kunci
**`Sisa = P(k)   |   Faktor ⇔ P(k) = 0`**

## Contoh Soal & Pembahasan
P(x) = x³ − 6x² + 11x − 6 → P(1) = 0, jadi (x − 1) adalah faktor.

> **Tips Cepat:** Substitusikan pembuat nol pembagi langsung ke P(x)!', 'Sisa = P(k)   |   Faktor ⇔ P(k) = 0', 'Sisa = P(k)   |   Faktor ⇔ P(k) = 0', 'Teorema sisa menghemat waktu saat hanya sisa pembagian yang ditanyakan; jika sisa = 0 maka itu faktor.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan* Substitusikan pembuat nol pembagi langsung ke P(x)!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/03_teorema_sisa_dan_faktor.webp', 'SMA Kelas 11', 'Aljabar dan Fungsi Lanjutan', 153, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-004', 'course-math', 'Persamaan Polinomial', 'SMA Kelas 11 • Aljabar dan Fungsi Lanjutan', 'text', '# Persamaan Polinomial
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan*

![Ilustrasi Persamaan Polinomial](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/04_persamaan_polinomial.webp)

## Pengertian & Inti Materi
Persamaan polinomial P(x) = 0 diselesaikan lewat pemfaktoran, akar rasional, dan hubungan akar Vieta.

## Rumus / Aturan Kunci
**`ax³ + bx² + cx + d = 0  →  Jumlah akar = −b/a`**

## Contoh Soal & Pembahasan
Untuk x³ − 6x² + 11x − 6 = 0, jumlah ketiga akarnya langsung −(−6)/1 = 6.

> **Tips Cepat:** Gunakan tanda selang-seling (−, +, −) saat mengingat rumus Vieta.', 'ax³ + bx² + cx + d = 0  →  Jumlah akar = −b/a', 'ax³ + bx² + cx + d = 0  →  Jumlah akar = −b/a', 'Persamaan polinomial P(x) = 0 diselesaikan lewat pemfaktoran, akar rasional, dan hubungan akar Vieta.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan* Gunakan tanda selang-seling (−, +, −) saat mengingat rumus Vieta.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/04_persamaan_polinomial.webp', 'SMA Kelas 11', 'Aljabar dan Fungsi Lanjutan', 154, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-005', 'course-math', 'Persamaan Rasional', 'SMA Kelas 11 • Aljabar dan Fungsi Lanjutan', 'text', '# Persamaan Rasional
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan*

![Ilustrasi Persamaan Rasional](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/05_persamaan_rasional.webp)

## Pengertian & Inti Materi
Persamaan rasional memuat variabel di penyebut sehingga domain harus diperiksa di awal dan akhir.

## Rumus / Aturan Kunci
**`f(x)/g(x) = h(x)   dengan syarat g(x) ≠ 0`**

## Contoh Soal & Pembahasan
1/(x−2) = 3 → x − 2 = 1/3 → x = 7/3 (valid karena ≠ 2).

> **Tips Cepat:** Akar yang membuat penyebut = 0 adalah akar asing (harus dibuang!).', 'f(x)/g(x) = h(x)   dengan syarat g(x) ≠ 0', 'f(x)/g(x) = h(x)   dengan syarat g(x) ≠ 0', 'Persamaan rasional memuat variabel di penyebut sehingga domain harus diperiksa di awal dan akhir.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan* Akar yang membuat penyebut = 0 adalah akar asing (harus dibuang!).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/05_persamaan_rasional.webp', 'SMA Kelas 11', 'Aljabar dan Fungsi Lanjutan', 155, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-006', 'course-math', 'Pertidaksamaan Polinomial', 'SMA Kelas 11 • Aljabar dan Fungsi Lanjutan', 'text', '# Pertidaksamaan Polinomial
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan*

![Ilustrasi Pertidaksamaan Polinomial](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/06_pertidaksamaan_polinomial.webp)

## Pengertian & Inti Materi
Pertidaksamaan polinomial diselesaikan dengan memfaktorkan dan membaca daerah positif/negatif.

## Rumus / Aturan Kunci
**`P(x) ≥ 0  →  Gunakan garis bilangan & uji tanda`**

## Contoh Soal & Pembahasan
(x − 1)(x − 3)² > 0 → HP: x > 1 dan x ≠ 3.

> **Tips Cepat:** Pangkat ganjil menembus sumbu x; pangkat genap memantul.', 'P(x) ≥ 0  →  Gunakan garis bilangan & uji tanda', 'P(x) ≥ 0  →  Gunakan garis bilangan & uji tanda', 'Pertidaksamaan polinomial diselesaikan dengan memfaktorkan dan membaca daerah positif/negatif.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan* Pangkat ganjil menembus sumbu x; pangkat genap memantul.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/06_pertidaksamaan_polinomial.webp', 'SMA Kelas 11', 'Aljabar dan Fungsi Lanjutan', 156, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-007', 'course-math', 'Fungsi Komposisi Tingkat Lanjut', 'SMA Kelas 11 • Aljabar dan Fungsi Lanjutan', 'text', '# Fungsi Komposisi Tingkat Lanjut
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan*

![Ilustrasi Fungsi Komposisi Tingkat Lanjut](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/07_fungsi_komposisi_tingkat_lanjut.webp)

## Pengertian & Inti Materi
Komposisi fungsi menggabungkan dua atau lebih fungsi secara berurutan dengan tetap menjaga syarat domain.

## Rumus / Aturan Kunci
**`(f ∘ g)(x) = f(g(x))   |   (f ∘ (g ∘ h)) = ((f ∘ g) ∘ h)`**

## Contoh Soal & Pembahasan
Jika f(x) = x² dan g(x) = 2x + 1, maka (f ∘ g)(x) = (2x + 1)².

> **Tips Cepat:** Bayangkan mesin pabrik bertingkat: input masuk g dulu, baru f.', '(f ∘ g)(x) = f(g(x))   |   (f ∘ (g ∘ h)) = ((f ∘ g) ∘ h)', '(f ∘ g)(x) = f(g(x))   |   (f ∘ (g ∘ h)) = ((f ∘ g) ∘ h)', 'Komposisi fungsi menggabungkan dua atau lebih fungsi secara berurutan dengan tetap menjaga syarat domain.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan* Bayangkan mesin pabrik bertingkat: input masuk g dulu, baru f.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/07_fungsi_komposisi_tingkat_lanjut.webp', 'SMA Kelas 11', 'Aljabar dan Fungsi Lanjutan', 157, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-008', 'course-math', 'Fungsi Invers Tingkat Lanjut', 'SMA Kelas 11 • Aljabar dan Fungsi Lanjutan', 'text', '# Fungsi Invers Tingkat Lanjut
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan*

![Ilustrasi Fungsi Invers Tingkat Lanjut](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/08_fungsi_invers_tingkat_lanjut.webp)

## Pengertian & Inti Materi
Hanya fungsi bijektif (satu-satu dan pada) yang memiliki fungsi invers pada seluruh domainnya.

## Rumus / Aturan Kunci
**`f(x) = y  ⇔  f⁻¹(y) = x   |   (f ∘ g)⁻¹ = g⁻¹ ∘ f⁻¹`**

## Contoh Soal & Pembahasan
f(x) = (2x + 1)/(x − 3) → f⁻¹(x) = (3x + 1)/(x − 2).

> **Tips Cepat:** Ingat! Urutan invers komposisi dibalik seperti membuka kaus kaki lalu sepatu.', 'f(x) = y  ⇔  f⁻¹(y) = x   |   (f ∘ g)⁻¹ = g⁻¹ ∘ f⁻¹', 'f(x) = y  ⇔  f⁻¹(y) = x   |   (f ∘ g)⁻¹ = g⁻¹ ∘ f⁻¹', 'Hanya fungsi bijektif (satu-satu dan pada) yang memiliki fungsi invers pada seluruh domainnya.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan* Ingat! Urutan invers komposisi dibalik seperti membuka kaus kaki lalu sepatu.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/08_fungsi_invers_tingkat_lanjut.webp', 'SMA Kelas 11', 'Aljabar dan Fungsi Lanjutan', 158, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-009', 'course-math', 'Fungsi Eksponensial', 'SMA Kelas 11 • Aljabar dan Fungsi Lanjutan', 'text', '# Fungsi Eksponensial
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan*

![Ilustrasi Fungsi Eksponensial](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/09_fungsi_eksponensial.webp)

## Pengertian & Inti Materi
Fungsi eksponensial memodelkan perubahan cepat berlipat ganda seperti bunga majemuk atau peluruhan zat.

## Rumus / Aturan Kunci
**`f(x) = aˣ   (a > 0, a ≠ 1, asimtot y = 0)`**

## Contoh Soal & Pembahasan
y = 2ˣ naik cepat ke kanan, sedangkan y = (1/2)ˣ meluruh mendekati nol.

> **Tips Cepat:** Semua kurva dasar y = aˣ selalu melewati titik (0, 1).', 'f(x) = aˣ   (a > 0, a ≠ 1, asimtot y = 0)', 'f(x) = aˣ   (a > 0, a ≠ 1, asimtot y = 0)', 'Fungsi eksponensial memodelkan perubahan cepat berlipat ganda seperti bunga majemuk atau peluruhan zat.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan* Semua kurva dasar y = aˣ selalu melewati titik (0, 1).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/09_fungsi_eksponensial.webp', 'SMA Kelas 11', 'Aljabar dan Fungsi Lanjutan', 159, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-010', 'course-math', 'Fungsi Logaritma', 'SMA Kelas 11 • Aljabar dan Fungsi Lanjutan', 'text', '# Fungsi Logaritma
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan*

![Ilustrasi Fungsi Logaritma](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/10_fungsi_logaritma.webp)

## Pengertian & Inti Materi
Logaritma adalah kebalikan eksponen: pangkat berapa yang membuat basis menghasilkan x?

## Rumus / Aturan Kunci
**`f(x) = ᵃlog x   (a > 0, a ≠ 1, x > 0)`**

## Contoh Soal & Pembahasan
²log 8 = 3 karena 2³ = 8.

> **Tips Cepat:** Semua kurva dasar y = ᵃlog x melewati (1, 0) dengan asimtot x = 0.', 'f(x) = ᵃlog x   (a > 0, a ≠ 1, x > 0)', 'f(x) = ᵃlog x   (a > 0, a ≠ 1, x > 0)', 'Logaritma adalah kebalikan eksponen: pangkat berapa yang membuat basis menghasilkan x?', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan* Semua kurva dasar y = ᵃlog x melewati (1, 0) dengan asimtot x = 0.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/10_fungsi_logaritma.webp', 'SMA Kelas 11', 'Aljabar dan Fungsi Lanjutan', 160, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-011', 'course-math', 'Fungsi Rasional', 'SMA Kelas 11 • Aljabar dan Fungsi Lanjutan', 'text', '# Fungsi Rasional
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan*

![Ilustrasi Fungsi Rasional](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/11_fungsi_rasional.webp)

## Pengertian & Inti Materi
Fungsi rasional memiliki garis batas (asimtot) yang didekati kurva tanpa pernah dipotong pada ujung tak hingga.

## Rumus / Aturan Kunci
**`f(x) = P(x)/Q(x)   |   Asimtot tegak: Q(x) = 0`**

## Contoh Soal & Pembahasan
f(x) = (x+1)/(x−2) punya asimtot tegak x = 2 dan datar y = 1.

> **Tips Cepat:** Bandingkan derajat pembilang & penyebut untuk cari asimtot datar.', 'f(x) = P(x)/Q(x)   |   Asimtot tegak: Q(x) = 0', 'f(x) = P(x)/Q(x)   |   Asimtot tegak: Q(x) = 0', 'Fungsi rasional memiliki garis batas (asimtot) yang didekati kurva tanpa pernah dipotong pada ujung tak hingga.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan* Bandingkan derajat pembilang & penyebut untuk cari asimtot datar.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/11_fungsi_rasional.webp', 'SMA Kelas 11', 'Aljabar dan Fungsi Lanjutan', 161, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-012', 'course-math', 'Fungsi Akar', 'SMA Kelas 11 • Aljabar dan Fungsi Lanjutan', 'text', '# Fungsi Akar
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan*

![Ilustrasi Fungsi Akar](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/12_fungsi_akar.webp)

## Pengertian & Inti Materi
Fungsi akar hanya terdefinisi pada bilangan real saat isi di bawah tanda akar bernilai ≥ 0.

## Rumus / Aturan Kunci
**`f(x) = √(g(x))   ⇒   Syarat domain: g(x) ≥ 0`**

## Contoh Soal & Pembahasan
g(x) = √(x − 2) + 1 memiliki domain x ≥ 2 dan range y ≥ 1.

> **Tips Cepat:** Bentuk dasarnya seperti parabola tidur setengah bagian atas.', 'f(x) = √(g(x))   ⇒   Syarat domain: g(x) ≥ 0', 'f(x) = √(g(x))   ⇒   Syarat domain: g(x) ≥ 0', 'Fungsi akar hanya terdefinisi pada bilangan real saat isi di bawah tanda akar bernilai ≥ 0.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan* Bentuk dasarnya seperti parabola tidur setengah bagian atas.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/12_fungsi_akar.webp', 'SMA Kelas 11', 'Aljabar dan Fungsi Lanjutan', 162, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-013', 'course-math', 'Transformasi Fungsi', 'SMA Kelas 11 • Aljabar dan Fungsi Lanjutan', 'text', '# Transformasi Fungsi
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan*

![Ilustrasi Transformasi Fungsi](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/13_transformasi_fungsi.webp)

## Pengertian & Inti Materi
Menggeser, membalik, atau merenggangkan kurva mengubah posisi titik puncak tanpa mengubah bentuk dasar.

## Rumus / Aturan Kunci
**`y = a · f(b(x − h)) + k`**

## Contoh Soal & Pembahasan
g(x) = ½(x − 2)² + 1 menggeser y = x² ke kanan 2, naik 1, dan melebarkan bukaan.

> **Tips Cepat:** Perubahan di dalam kurung (h, b) bekerja terbalik dari intuisi!', 'y = a · f(b(x − h)) + k', 'y = a · f(b(x − h)) + k', 'Menggeser, membalik, atau merenggangkan kurva mengubah posisi titik puncak tanpa mengubah bentuk dasar.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan* Perubahan di dalam kurung (h, b) bekerja terbalik dari intuisi!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/13_transformasi_fungsi.webp', 'SMA Kelas 11', 'Aljabar dan Fungsi Lanjutan', 163, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-014', 'course-math', 'Pemodelan Fungsi Nonlinear', 'SMA Kelas 11 • Aljabar dan Fungsi Lanjutan', 'text', '# Pemodelan Fungsi Nonlinear
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan*

![Ilustrasi Pemodelan Fungsi Nonlinear](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/14_pemodelan_fungsi_nonlinear.webp)

## Pengertian & Inti Materi
Tidak semua masalah dunia nyata linear; fungsi nonlinear memotret percepatan, kelengkungan, dan pertumbuhan majemuk.

## Rumus / Aturan Kunci
**`Pilih model sesuai pola laju perubahan data nyata`**

## Contoh Soal & Pembahasan
Populasi P(t) = 500 · 2ᵗ berlipat dua setiap satuan waktu t.

> **Tips Cepat:** Jika rasio antar nilai konstan → eksponen; jika beda kedua konstan → kuadrat.', 'Pilih model sesuai pola laju perubahan data nyata', 'Pilih model sesuai pola laju perubahan data nyata', 'Tidak semua masalah dunia nyata linear; fungsi nonlinear memotret percepatan, kelengkungan, dan pertumbuhan majemuk.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • A Aljabar dan Fungsi Lanjutan* Jika rasio antar nilai konstan → eksponen; jika beda kedua konstan → kuadrat.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/A_Aljabar_dan_Fungsi_Lanjutan/14_pemodelan_fungsi_nonlinear.webp', 'SMA Kelas 11', 'Aljabar dan Fungsi Lanjutan', 164, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-015', 'course-math', 'Identitas Trigonometri', 'SMA Kelas 11 • Trigonometri Lanjutan', 'text', '# Identitas Trigonometri
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan*

![Ilustrasi Identitas Trigonometri](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/01_identitas_trigonometri.webp)

## Pengertian & Inti Materi
Identitas trigonometri menyederhanakan ekspresi kompleks dengan mengubah fungsi ke bentuk dasar sinus dan cosinus.

## Rumus / Aturan Kunci
**`Ubah ruas yang lebih rumit ke sin dan cos!`**

## Contoh Soal & Pembahasan
tan x · cos x = (sin x / cos x) · cos x = sin x.

> **Tips Cepat:** Jangan memindahkan suku lintas tanda ''='' saat membuktikan identitas.', 'Ubah ruas yang lebih rumit ke sin dan cos!', 'Ubah ruas yang lebih rumit ke sin dan cos!', 'Identitas trigonometri menyederhanakan ekspresi kompleks dengan mengubah fungsi ke bentuk dasar sinus dan cosinus.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan* Jangan memindahkan suku lintas tanda ''='' saat membuktikan identitas.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/01_identitas_trigonometri.webp', 'SMA Kelas 11', 'Trigonometri Lanjutan', 165, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-016', 'course-math', 'Identitas Pythagoras', 'SMA Kelas 11 • Trigonometri Lanjutan', 'text', '# Identitas Pythagoras
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan*

![Ilustrasi Identitas Pythagoras](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/02_identitas_pythagoras.webp)

## Pengertian & Inti Materi
Karena titik (cos x, sin x) berada di lingkaran x² + y² = 1, jumlah kuadratnya selalu sama dengan 1.

## Rumus / Aturan Kunci
**`sin²x + cos²x = 1   |   tan²x + 1 = sec²x`**

## Contoh Soal & Pembahasan
Jika sin x = 3/5 (kuadran I), maka cos x = √(1 − 9/25) = 4/5.

> **Tips Cepat:** Cukup hafal rumus utama, dua lainnya didapat dengan membagi cos²x atau sin²x.', 'sin²x + cos²x = 1   |   tan²x + 1 = sec²x', 'sin²x + cos²x = 1   |   tan²x + 1 = sec²x', 'Karena titik (cos x, sin x) berada di lingkaran x² + y² = 1, jumlah kuadratnya selalu sama dengan 1.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan* Cukup hafal rumus utama, dua lainnya didapat dengan membagi cos²x atau sin²x.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/02_identitas_pythagoras.webp', 'SMA Kelas 11', 'Trigonometri Lanjutan', 166, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-017', 'course-math', 'Rumus Jumlah & Selisih Sudut', 'SMA Kelas 11 • Trigonometri Lanjutan', 'text', '# Rumus Jumlah & Selisih Sudut
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan*

![Ilustrasi Rumus Jumlah & Selisih Sudut](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/03_rumus_jumlah_dan_selisih_sudut.webp)

## Pengertian & Inti Materi
Rumus ini memecah sudut majemuk menjadi kombinasi sudut istimewa seperti 30°, 45°, dan 60°.

## Rumus / Aturan Kunci
**`Sin: S-C-C-S (tanda sama)  |  Cos: C-C-S-S (tanda balik)`**

## Contoh Soal & Pembahasan
cos 75° = cos(45°+30°) = (√6 − √2)/4.

> **Tips Cepat:** Hitung 75° sebagai 45° + 30°, atau 15° sebagai 45° − 30°.', 'Sin: S-C-C-S (tanda sama)  |  Cos: C-C-S-S (tanda balik)', 'Sin: S-C-C-S (tanda sama)  |  Cos: C-C-S-S (tanda balik)', 'Rumus ini memecah sudut majemuk menjadi kombinasi sudut istimewa seperti 30°, 45°, dan 60°.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan* Hitung 75° sebagai 45° + 30°, atau 15° sebagai 45° − 30°.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/03_rumus_jumlah_dan_selisih_sudut.webp', 'SMA Kelas 11', 'Trigonometri Lanjutan', 167, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-018', 'course-math', 'Rumus Sudut Ganda', 'SMA Kelas 11 • Trigonometri Lanjutan', 'text', '# Rumus Sudut Ganda
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan*

![Ilustrasi Rumus Sudut Ganda](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/04_rumus_sudut_ganda.webp)

## Pengertian & Inti Materi
Rumus sudut ganda sangat sering dipakai untuk menyederhanakan persamaan dan integral trigonometri.

## Rumus / Aturan Kunci
**`sin 2A = 2 sin A cos A   |   cos 2A = cos²A − sin²A`**

## Contoh Soal & Pembahasan
2 sin 15° cos 15° = sin 30° = 1/2.

> **Tips Cepat:** Pilih bentuk cos 2A sesuai variabel yang diketahui di soal.', 'sin 2A = 2 sin A cos A   |   cos 2A = cos²A − sin²A', 'sin 2A = 2 sin A cos A   |   cos 2A = cos²A − sin²A', 'Rumus sudut ganda sangat sering dipakai untuk menyederhanakan persamaan dan integral trigonometri.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan* Pilih bentuk cos 2A sesuai variabel yang diketahui di soal.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/04_rumus_sudut_ganda.webp', 'SMA Kelas 11', 'Trigonometri Lanjutan', 168, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-019', 'course-math', 'Rumus Sudut Setengah', 'SMA Kelas 11 • Trigonometri Lanjutan', 'text', '# Rumus Sudut Setengah
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan*

![Ilustrasi Rumus Sudut Setengah](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/05_rumus_sudut_setengah.webp)

## Pengertian & Inti Materi
Rumus sudut setengah diturunkan langsung dari identitas cos 2θ = 1 − 2sin²θ = 2cos²θ − 1.

## Rumus / Aturan Kunci
**`Tanda ± mengikuti kuadran letak sudut A/2`**

## Contoh Soal & Pembahasan
sin 22,5° = √((1 − cos 45°)/2) = √(2 − √2)/2.

> **Tips Cepat:** Ingat: sinus pakai tanda (−), cosinus pakai tanda (+).', 'Tanda ± mengikuti kuadran letak sudut A/2', 'Tanda ± mengikuti kuadran letak sudut A/2', 'Rumus sudut setengah diturunkan langsung dari identitas cos 2θ = 1 − 2sin²θ = 2cos²θ − 1.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan* Ingat: sinus pakai tanda (−), cosinus pakai tanda (+).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/05_rumus_sudut_setengah.webp', 'SMA Kelas 11', 'Trigonometri Lanjutan', 169, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-020', 'course-math', 'Persamaan Trigonometri', 'SMA Kelas 11 • Trigonometri Lanjutan', 'text', '# Persamaan Trigonometri
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan*

![Ilustrasi Persamaan Trigonometri](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/06_persamaan_trigonometri.webp)

## Pengertian & Inti Materi
Karena grafik trigonometri berulang, satu persamaan memiliki banyak solusi yang diringkas dengan parameter k.

## Rumus / Aturan Kunci
**`k ∈ Z (bilangan bulat): …, −1, 0, 1, 2, …`**

## Contoh Soal & Pembahasan
sin x = 1/2 → α = 30°, sehingga x = 30° + k·360° atau 150° + k·360°.

> **Tips Cepat:** Tangen punya periode setengahnya (180° atau π), sinus & cosinus 360° (2π).', 'k ∈ Z (bilangan bulat): …, −1, 0, 1, 2, …', 'k ∈ Z (bilangan bulat): …, −1, 0, 1, 2, …', 'Karena grafik trigonometri berulang, satu persamaan memiliki banyak solusi yang diringkas dengan parameter k.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan* Tangen punya periode setengahnya (180° atau π), sinus & cosinus 360° (2π).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/06_persamaan_trigonometri.webp', 'SMA Kelas 11', 'Trigonometri Lanjutan', 170, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-021', 'course-math', 'Grafik Sinus dan Cosinus', 'SMA Kelas 11 • Trigonometri Lanjutan', 'text', '# Grafik Sinus dan Cosinus
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan*

![Ilustrasi Grafik Sinus dan Cosinus](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/07_grafik_sinus_dan_cosinus.webp)

## Pengertian & Inti Materi
Gelombang sinus dan cosinus berbentuk identik namun cosinus mendahului sinus sebesar π/2 (90°).

## Rumus / Aturan Kunci
**`y = A sin(B(x − C)) + D   |   Periode T = 2π / |B|`**

## Contoh Soal & Pembahasan
Pada y = 2 cos x, amplitudonya 2 sehingga nilai berada di antara −2 dan 2.

> **Tips Cepat:** Amplitudo |A| = (Maks − Min)/2, selalu bernilai positif.', 'y = A sin(B(x − C)) + D   |   Periode T = 2π / |B|', 'y = A sin(B(x − C)) + D   |   Periode T = 2π / |B|', 'Gelombang sinus dan cosinus berbentuk identik namun cosinus mendahului sinus sebesar π/2 (90°).', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan* Amplitudo |A| = (Maks − Min)/2, selalu bernilai positif.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/07_grafik_sinus_dan_cosinus.webp', 'SMA Kelas 11', 'Trigonometri Lanjutan', 171, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-022', 'course-math', 'Grafik Tangen', 'SMA Kelas 11 • Trigonometri Lanjutan', 'text', '# Grafik Tangen
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan*

![Ilustrasi Grafik Tangen](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/08_grafik_tangen.webp)

## Pengertian & Inti Materi
Saat cos x = 0, nilai tan x = sin x / cos x tidak terdefinisi sehingga muncul garis asimtot tegak.

## Rumus / Aturan Kunci
**`y = tan x   |   Periode = π   |   Asimtot: x = π/2 + kπ`**

## Contoh Soal & Pembahasan
Di antara −π/2 dan π/2, y = tan x melesat dari −∞ melewati (0,0) ke +∞.

> **Tips Cepat:** Grafik tangen selalu naik dan tidak memiliki nilai maks/min (range ℝ).', 'y = tan x   |   Periode = π   |   Asimtot: x = π/2 + kπ', 'y = tan x   |   Periode = π   |   Asimtot: x = π/2 + kπ', 'Saat cos x = 0, nilai tan x = sin x / cos x tidak terdefinisi sehingga muncul garis asimtot tegak.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan* Grafik tangen selalu naik dan tidak memiliki nilai maks/min (range ℝ).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/08_grafik_tangen.webp', 'SMA Kelas 11', 'Trigonometri Lanjutan', 172, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-023', 'course-math', 'Hukum Sinus dan Cosinus', 'SMA Kelas 11 • Trigonometri Lanjutan', 'text', '# Hukum Sinus dan Cosinus
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan*

![Ilustrasi Hukum Sinus dan Cosinus](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/09_hukum_sinus_dan_cosinus.webp)

## Pengertian & Inti Materi
Hukum sinus dan cosinus memperluas trigonometri agar berlaku pada semua jenis segitiga.

## Rumus / Aturan Kunci
**`Gunakan Hukum Cosinus saat diketahui 3 sisi atau 2 sisi apit`**

## Contoh Soal & Pembahasan
Dua sisi 6 & 8 mengapit sudut 60° → c² = 36 + 64 − 96(0,5) = 52.

> **Tips Cepat:** Jika sudut C = 90°, Hukum Cosinus otomatis berubah jadi Pythagoras!', 'Gunakan Hukum Cosinus saat diketahui 3 sisi atau 2 sisi apit', 'Gunakan Hukum Cosinus saat diketahui 3 sisi atau 2 sisi apit', 'Hukum sinus dan cosinus memperluas trigonometri agar berlaku pada semua jenis segitiga.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan* Jika sudut C = 90°, Hukum Cosinus otomatis berubah jadi Pythagoras!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/09_hukum_sinus_dan_cosinus.webp', 'SMA Kelas 11', 'Trigonometri Lanjutan', 173, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-024', 'course-math', 'Persamaan pada Interval Tertentu', 'SMA Kelas 11 • Trigonometri Lanjutan', 'text', '# Persamaan pada Interval Tertentu
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan*

![Ilustrasi Persamaan pada Interval Tertentu](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/10_persamaan_trigonometri_interval.webp)

## Pengertian & Inti Materi
Pada interval tertutup, jumlah penyelesaian menjadi terhingga dan dapat didaftar seluruhnya.

## Rumus / Aturan Kunci
**`Cek koefisien x dulu sebelum membagi batas interval!`**

## Contoh Soal & Pembahasan
2 sin x − 1 = 0 pada [0°, 360°] → x ∈ {30°, 150°}.

> **Tips Cepat:** Untuk sin(2x) di [0°, 360°], ubah sudut menjadi 2x ∈ [0°, 720°].', 'Cek koefisien x dulu sebelum membagi batas interval!', 'Cek koefisien x dulu sebelum membagi batas interval!', 'Pada interval tertutup, jumlah penyelesaian menjadi terhingga dan dapat didaftar seluruhnya.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan* Untuk sin(2x) di [0°, 360°], ubah sudut menjadi 2x ∈ [0°, 720°].', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/10_persamaan_trigonometri_interval.webp', 'SMA Kelas 11', 'Trigonometri Lanjutan', 174, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-025', 'course-math', 'Fungsi Invers Trigonometri', 'SMA Kelas 11 • Trigonometri Lanjutan', 'text', '# Fungsi Invers Trigonometri
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan*

![Ilustrasi Fungsi Invers Trigonometri](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/11_fungsi_invers_trigonometri.webp)

## Pengertian & Inti Materi
Agar memiliki invers, domain fungsi trigonometri dibatasi supaya bersifat satu-satu.

## Rumus / Aturan Kunci
**`y = arcsin x ⇔ sin y = x, y ∈ [−π/2, π/2]`**

## Contoh Soal & Pembahasan
arcsin(1/2) = π/6 (30°) karena nilai utamanya di [−π/2, π/2].

> **Tips Cepat:** Hasil arcsin dan arctan di kuadran I/IV; arccos di kuadran I/II.', 'y = arcsin x ⇔ sin y = x, y ∈ [−π/2, π/2]', 'y = arcsin x ⇔ sin y = x, y ∈ [−π/2, π/2]', 'Agar memiliki invers, domain fungsi trigonometri dibatasi supaya bersifat satu-satu.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • B Trigonometri Lanjutan* Hasil arcsin dan arctan di kuadran I/IV; arccos di kuadran I/II.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/B_Trigonometri_Lanjutan/11_fungsi_invers_trigonometri.webp', 'SMA Kelas 11', 'Trigonometri Lanjutan', 175, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-026', 'course-math', 'Koordinat Kartesius', 'SMA Kelas 11 • Geometri Analitik', 'text', '# Koordinat Kartesius
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • C Geometri Analitik*

![Ilustrasi Koordinat Kartesius](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/C_Geometri_Analitik/01_koordinat_kartesius.webp)

## Pengertian & Inti Materi
Geometri analitik menyatukan aljabar dan geometri dengan merepresentasikan titik dan kurva sebagai persamaan.

## Rumus / Aturan Kunci
**`d = √(Δx² + Δy²)   |   M = rata-rata koordinat`**

## Contoh Soal & Pembahasan
Jarak A(1, 2) dan B(4, 6) adalah √(3² + 4²) = 5.

> **Tips Cepat:** Selalu beri tanda kurung saat mengkuadratkan koordinat negatif!', 'd = √(Δx² + Δy²)   |   M = rata-rata koordinat', 'd = √(Δx² + Δy²)   |   M = rata-rata koordinat', 'Geometri analitik menyatukan aljabar dan geometri dengan merepresentasikan titik dan kurva sebagai persamaan.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • C Geometri Analitik* Selalu beri tanda kurung saat mengkuadratkan koordinat negatif!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/C_Geometri_Analitik/01_koordinat_kartesius.webp', 'SMA Kelas 11', 'Geometri Analitik', 176, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-027', 'course-math', 'Persamaan Garis Lurus', 'SMA Kelas 11 • Geometri Analitik', 'text', '# Persamaan Garis Lurus
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • C Geometri Analitik*

![Ilustrasi Persamaan Garis Lurus](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/C_Geometri_Analitik/02_persamaan_garis.webp)

## Pengertian & Inti Materi
Persamaan garis menggambarkan himpunan titik dengan kemiringan (gradien) konstan.

## Rumus / Aturan Kunci
**`m = (y₂ − y₁)/(x₂ − x₁)   |   Tegak lurus: m₁·m₂ = −1`**

## Contoh Soal & Pembahasan
Garis tegak lurus y = 2x + 3 memiliki gradien m₂ = −1/2.

> **Tips Cepat:** Balik pecahan dan ubah tanda untuk mendapat gradien tegak lurus.', 'm = (y₂ − y₁)/(x₂ − x₁)   |   Tegak lurus: m₁·m₂ = −1', 'm = (y₂ − y₁)/(x₂ − x₁)   |   Tegak lurus: m₁·m₂ = −1', 'Persamaan garis menggambarkan himpunan titik dengan kemiringan (gradien) konstan.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • C Geometri Analitik* Balik pecahan dan ubah tanda untuk mendapat gradien tegak lurus.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/C_Geometri_Analitik/02_persamaan_garis.webp', 'SMA Kelas 11', 'Geometri Analitik', 177, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-028', 'course-math', 'Persamaan Lingkaran', 'SMA Kelas 11 • Geometri Analitik', 'text', '# Persamaan Lingkaran
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • C Geometri Analitik*

![Ilustrasi Persamaan Lingkaran](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/C_Geometri_Analitik/03_persamaan_lingkaran.webp)

## Pengertian & Inti Materi
Lingkaran adalah tempat kedudukan titik-titik yang berjarak sama (r) dari titik pusat.

## Rumus / Aturan Kunci
**`(x − a)² + (y − b)² = r²`**

## Contoh Soal & Pembahasan
x² + y² − 4x + 6y − 12 = 0 → pusat (2, −3), r = √(4+9+12) = 5.

> **Tips Cepat:** Koefisien x² dan y² harus 1 sebelum membaca nilai A, B, dan C!', '(x − a)² + (y − b)² = r²', '(x − a)² + (y − b)² = r²', 'Lingkaran adalah tempat kedudukan titik-titik yang berjarak sama (r) dari titik pusat.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • C Geometri Analitik* Koefisien x² dan y² harus 1 sebelum membaca nilai A, B, dan C!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/C_Geometri_Analitik/03_persamaan_lingkaran.webp', 'SMA Kelas 11', 'Geometri Analitik', 178, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-029', 'course-math', 'Persamaan Parabola', 'SMA Kelas 11 • Geometri Analitik', 'text', '# Persamaan Parabola
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • C Geometri Analitik*

![Ilustrasi Persamaan Parabola](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/C_Geometri_Analitik/04_persamaan_parabola.webp)

## Pengertian & Inti Materi
Parabola adalah lintasan peluru, cermin lampu sorot, hingga antena parabola karena sifat pemantulan fokusnya.

## Rumus / Aturan Kunci
**`y² = 4px  (buka kanan/kiri)   |   x² = 4py  (atas/bawah)`**

## Contoh Soal & Pembahasan
Pada y² = 4x (p = 1), fokus berada di (1, 0) dan direktriks x = −1.

> **Tips Cepat:** Jarak setiap titik pada parabola ke fokus sama dengan jaraknya ke direktriks.', 'y² = 4px  (buka kanan/kiri)   |   x² = 4py  (atas/bawah)', 'y² = 4px  (buka kanan/kiri)   |   x² = 4py  (atas/bawah)', 'Parabola adalah lintasan peluru, cermin lampu sorot, hingga antena parabola karena sifat pemantulan fokusnya.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • C Geometri Analitik* Jarak setiap titik pada parabola ke fokus sama dengan jaraknya ke direktriks.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/C_Geometri_Analitik/04_persamaan_parabola.webp', 'SMA Kelas 11', 'Geometri Analitik', 179, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-030', 'course-math', 'Elips', 'SMA Kelas 11 • Geometri Analitik', 'text', '# Elips
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • C Geometri Analitik*

![Ilustrasi Elips](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/C_Geometri_Analitik/05_elips.webp)

## Pengertian & Inti Materi
Elips menyerupai lingkaran pipih dan menjadi bentuk orbit planet-planet mengelilingi matahari.

## Rumus / Aturan Kunci
**`x²/a² + y²/b² = 1   |   c² = a² − b²  (a > b)`**

## Contoh Soal & Pembahasan
x²/25 + y²/9 = 1 punya a = 5, b = 3, dan fokus di (±4, 0).

> **Tips Cepat:** Ingat: pada elips tandanya (+), sedangkan c² = a² − b².', 'x²/a² + y²/b² = 1   |   c² = a² − b²  (a > b)', 'x²/a² + y²/b² = 1   |   c² = a² − b²  (a > b)', 'Elips menyerupai lingkaran pipih dan menjadi bentuk orbit planet-planet mengelilingi matahari.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • C Geometri Analitik* Ingat: pada elips tandanya (+), sedangkan c² = a² − b².', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/C_Geometri_Analitik/05_elips.webp', 'SMA Kelas 11', 'Geometri Analitik', 180, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-031', 'course-math', 'Hiperbola', 'SMA Kelas 11 • Geometri Analitik', 'text', '# Hiperbola
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • C Geometri Analitik*

![Ilustrasi Hiperbola](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/C_Geometri_Analitik/06_hiperbola.webp)

## Pengertian & Inti Materi
Hiperbola terdiri dari dua cabang terbuka simetris yang mendekati dua garis asimtot menyilang.

## Rumus / Aturan Kunci
**`x²/a² − y²/b² = 1   |   c² = a² + b²  |  Asimtot: y = ±(b/a)x`**

## Contoh Soal & Pembahasan
x²/9 − y²/4 = 1 memiliki asimtot y = ±(2/3)x.

> **Tips Cepat:** Pada hiperbola tandanya (−), tetapi fokusnya c² = a² + b²!', 'x²/a² − y²/b² = 1   |   c² = a² + b²  |  Asimtot: y = ±(b/a)x', 'x²/a² − y²/b² = 1   |   c² = a² + b²  |  Asimtot: y = ±(b/a)x', 'Hiperbola terdiri dari dua cabang terbuka simetris yang mendekati dua garis asimtot menyilang.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • C Geometri Analitik* Pada hiperbola tandanya (−), tetapi fokusnya c² = a² + b²!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/C_Geometri_Analitik/06_hiperbola.webp', 'SMA Kelas 11', 'Geometri Analitik', 181, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-032', 'course-math', 'Irisan Kerucut (Conic Sections)', 'SMA Kelas 11 • Geometri Analitik', 'text', '# Irisan Kerucut (Conic Sections)
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • C Geometri Analitik*

![Ilustrasi Irisan Kerucut (Conic Sections)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/C_Geometri_Analitik/07_irisan_kerucut.webp)

## Pengertian & Inti Materi
Mengiris kerucut ganda dengan bidang datar pada berbagai sudut menghasilkan lingkaran, elips, parabola, atau hiperbola.

## Rumus / Aturan Kunci
**`e = 0 (Lingkaran) | 0<e<1 (Elips) | e=1 (Parabola) | e>1 (Hiperbola)`**

## Contoh Soal & Pembahasan
Semakin besar eksentrisitas e, kurva semakin terbuka atau memanjang.

> **Tips Cepat:** Satu nilai eksentrisitas (e) merangkum semua irisan kerucut!', 'e = 0 (Lingkaran) | 0<e<1 (Elips) | e=1 (Parabola) | e>1 (Hiperbola)', 'e = 0 (Lingkaran) | 0<e<1 (Elips) | e=1 (Parabola) | e>1 (Hiperbola)', 'Mengiris kerucut ganda dengan bidang datar pada berbagai sudut menghasilkan lingkaran, elips, parabola, atau hiperbola.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • C Geometri Analitik* Satu nilai eksentrisitas (e) merangkum semua irisan kerucut!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/C_Geometri_Analitik/07_irisan_kerucut.webp', 'SMA Kelas 11', 'Geometri Analitik', 182, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-033', 'course-math', 'Jarak Titik ke Garis', 'SMA Kelas 11 • Geometri Analitik', 'text', '# Jarak Titik ke Garis
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • C Geometri Analitik*

![Ilustrasi Jarak Titik ke Garis](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/C_Geometri_Analitik/08_jarak_titik_ke_garis.webp)

## Pengertian & Inti Materi
Jarak titik ke garis dihitung sepanjang ruas yang tegak lurus terhadap garis tersebut.

## Rumus / Aturan Kunci
**`d = |Ax₁ + By₁ + C| / √(A² + B²)`**

## Contoh Soal & Pembahasan
Jarak P(4, 4) ke 3x + 4y − 12 = 0 adalah |12+16−12|/5 = 16/5 = 3,2.

> **Tips Cepat:** Jangan lupa nilai mutlak |…| karena jarak selalu positif.', 'd = |Ax₁ + By₁ + C| / √(A² + B²)', 'd = |Ax₁ + By₁ + C| / √(A² + B²)', 'Jarak titik ke garis dihitung sepanjang ruas yang tegak lurus terhadap garis tersebut.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • C Geometri Analitik* Jangan lupa nilai mutlak |…| karena jarak selalu positif.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/C_Geometri_Analitik/08_jarak_titik_ke_garis.webp', 'SMA Kelas 11', 'Geometri Analitik', 183, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-034', 'course-math', 'Persamaan Garis Singgung Lingkaran', 'SMA Kelas 11 • Geometri Analitik', 'text', '# Persamaan Garis Singgung Lingkaran
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • C Geometri Analitik*

![Ilustrasi Persamaan Garis Singgung Lingkaran](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/C_Geometri_Analitik/09_persamaan_garis_singgung.webp)

## Pengertian & Inti Materi
Untuk titik di lingkaran, cukup pecah kuadrat x² menjadi x₁·x dan y² menjadi y₁·y.

## Rumus / Aturan Kunci
**`x₁x + y₁y = r²   (pusat 0,0)  |  (x₁−a)(x−a)+(y₁−b)(y−b)=r²`**

## Contoh Soal & Pembahasan
Di T(1,8; 2,4) pada x² + y² = 9, garis singgungnya 1,8x + 2,4y = 9.

> **Tips Cepat:** Garis singgung selalu tegak lurus jari-jari di titik singgung.', 'x₁x + y₁y = r²   (pusat 0,0)  |  (x₁−a)(x−a)+(y₁−b)(y−b)=r²', 'x₁x + y₁y = r²   (pusat 0,0)  |  (x₁−a)(x−a)+(y₁−b)(y−b)=r²', 'Untuk titik di lingkaran, cukup pecah kuadrat x² menjadi x₁·x dan y² menjadi y₁·y.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • C Geometri Analitik* Garis singgung selalu tegak lurus jari-jari di titik singgung.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/C_Geometri_Analitik/09_persamaan_garis_singgung.webp', 'SMA Kelas 11', 'Geometri Analitik', 184, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-035', 'course-math', 'Geometri Koordinat Tiga Dimensi', 'SMA Kelas 11 • Geometri Analitik', 'text', '# Geometri Koordinat Tiga Dimensi
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • C Geometri Analitik*

![Ilustrasi Geometri Koordinat Tiga Dimensi](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/C_Geometri_Analitik/10_geometri_koordinat_3d.webp)

## Pengertian & Inti Materi
Sistem 3D menambah satu sumbu vertikal Z untuk memodelkan posisi benda nyata dalam ruang.

## Rumus / Aturan Kunci
**`d = √((x₂−x₁)² + (y₂−y₁)² + (z₂−z₁)²)`**

## Contoh Soal & Pembahasan
Jarak (0,0,0) ke (1,2,2) adalah √(1+4+4) = 3.

> **Tips Cepat:** Gunakan kaidah tangan kanan untuk membayangkan arah sumbu Z positif.', 'd = √((x₂−x₁)² + (y₂−y₁)² + (z₂−z₁)²)', 'd = √((x₂−x₁)² + (y₂−y₁)² + (z₂−z₁)²)', 'Sistem 3D menambah satu sumbu vertikal Z untuk memodelkan posisi benda nyata dalam ruang.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • C Geometri Analitik* Gunakan kaidah tangan kanan untuk membayangkan arah sumbu Z positif.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/C_Geometri_Analitik/10_geometri_koordinat_3d.webp', 'SMA Kelas 11', 'Geometri Analitik', 185, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-036', 'course-math', 'Konsep Vektor', 'SMA Kelas 11 • Vektor dan Matriks', 'text', '# Konsep Vektor
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks*

![Ilustrasi Konsep Vektor](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/01_konsep_vektor.webp)

## Pengertian & Inti Materi
Dua vektor disebut sama jika besar dan arahnya identik walaupun posisi pangkalnya berbeda.

## Rumus / Aturan Kunci
**`Vektor AB ditulis →AB = B − A`**

## Contoh Soal & Pembahasan
Vektor dari A(1,2) ke B(5,4) adalah (4, 2).

> **Tips Cepat:** Titik ujung dikurangi titik pangkal: Akhir − Awal.', 'Vektor AB ditulis →AB = B − A', 'Vektor AB ditulis →AB = B − A', 'Dua vektor disebut sama jika besar dan arahnya identik walaupun posisi pangkalnya berbeda.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks* Titik ujung dikurangi titik pangkal: Akhir − Awal.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/01_konsep_vektor.webp', 'SMA Kelas 11', 'Vektor dan Matriks', 186, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-037', 'course-math', 'Vektor Dua Dimensi (2D)', 'SMA Kelas 11 • Vektor dan Matriks', 'text', '# Vektor Dua Dimensi (2D)
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks*

![Ilustrasi Vektor Dua Dimensi (2D)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/02_vektor_dua_dimensi.webp)

## Pengertian & Inti Materi
Setiap vektor di bidang dapat dipecah menjadi komponen mendatar (x) dan vertikal (y).

## Rumus / Aturan Kunci
**`v = xi + yj   dengan i = (1, 0) dan j = (0, 1)`**

## Contoh Soal & Pembahasan
3i − 4j memiliki komponen x = 3 dan y = −4.

> **Tips Cepat:** i searah sumbu-x positif, j searah sumbu-y positif.', 'v = xi + yj   dengan i = (1, 0) dan j = (0, 1)', 'v = xi + yj   dengan i = (1, 0) dan j = (0, 1)', 'Setiap vektor di bidang dapat dipecah menjadi komponen mendatar (x) dan vertikal (y).', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks* i searah sumbu-x positif, j searah sumbu-y positif.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/02_vektor_dua_dimensi.webp', 'SMA Kelas 11', 'Vektor dan Matriks', 187, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-038', 'course-math', 'Vektor Tiga Dimensi (3D)', 'SMA Kelas 11 • Vektor dan Matriks', 'text', '# Vektor Tiga Dimensi (3D)
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks*

![Ilustrasi Vektor Tiga Dimensi (3D)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/03_vektor_tiga_dimensi.webp)

## Pengertian & Inti Materi
Vektor 3D dipakai luas dalam grafika komputer, fisika mekanika, dan navigasi penerbangan.

## Rumus / Aturan Kunci
**`v = xi + yj + zk   |   |v| = √(x² + y² + z²)`**

## Contoh Soal & Pembahasan
v = (3, 2, 4) → |v| = √(9+4+16) = √29.

> **Tips Cepat:** Operasinya persis sama dengan 2D, cukup tambah komponen ke-3 (z).', 'v = xi + yj + zk   |   |v| = √(x² + y² + z²)', 'v = xi + yj + zk   |   |v| = √(x² + y² + z²)', 'Vektor 3D dipakai luas dalam grafika komputer, fisika mekanika, dan navigasi penerbangan.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks* Operasinya persis sama dengan 2D, cukup tambah komponen ke-3 (z).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/03_vektor_tiga_dimensi.webp', 'SMA Kelas 11', 'Vektor dan Matriks', 188, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-039', 'course-math', 'Penjumlahan Vektor', 'SMA Kelas 11 • Vektor dan Matriks', 'text', '# Penjumlahan Vektor
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks*

![Ilustrasi Penjumlahan Vektor](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/04_penjumlahan_vektor.webp)

## Pengertian & Inti Materi
Resultan dua vektor adalah panah tunggal dari pangkal awal ke ujung terakhir.

## Rumus / Aturan Kunci
**`(x₁, y₁) + (x₂, y₂) = (x₁ + x₂, y₁ + y₂)`**

## Contoh Soal & Pembahasan
(4, 1) + (1, 3) = (5, 4).

> **Tips Cepat:** Sambung pangkal vektor kedua tepat di ujung vektor pertama!', '(x₁, y₁) + (x₂, y₂) = (x₁ + x₂, y₁ + y₂)', '(x₁, y₁) + (x₂, y₂) = (x₁ + x₂, y₁ + y₂)', 'Resultan dua vektor adalah panah tunggal dari pangkal awal ke ujung terakhir.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks* Sambung pangkal vektor kedua tepat di ujung vektor pertama!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/04_penjumlahan_vektor.webp', 'SMA Kelas 11', 'Vektor dan Matriks', 189, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-040', 'course-math', 'Pengurangan Vektor', 'SMA Kelas 11 • Vektor dan Matriks', 'text', '# Pengurangan Vektor
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks*

![Ilustrasi Pengurangan Vektor](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/05_pengurangan_vektor.webp)

## Pengertian & Inti Materi
Mengurangi vektor sama artinya membalik arah vektor pengurang lalu menjumlahkannya.

## Rumus / Aturan Kunci
**`u − v = u + (−v) = (x₁ − x₂, y₁ − y₂)`**

## Contoh Soal & Pembahasan
(4, 3) − (1, 2) = (3, 1).

> **Tips Cepat:** Vektor u − v menunjuk dari ujung v menuju ujung u.', 'u − v = u + (−v) = (x₁ − x₂, y₁ − y₂)', 'u − v = u + (−v) = (x₁ − x₂, y₁ − y₂)', 'Mengurangi vektor sama artinya membalik arah vektor pengurang lalu menjumlahkannya.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks* Vektor u − v menunjuk dari ujung v menuju ujung u.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/05_pengurangan_vektor.webp', 'SMA Kelas 11', 'Vektor dan Matriks', 190, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-041', 'course-math', 'Perkalian Skalar dengan Vektor', 'SMA Kelas 11 • Vektor dan Matriks', 'text', '# Perkalian Skalar dengan Vektor
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks*

![Ilustrasi Perkalian Skalar dengan Vektor](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/06_perkalian_skalar.webp)

## Pengertian & Inti Materi
Perkalian skalar menjaga garis kerja vektor tetap sejajar (kolinear).

## Rumus / Aturan Kunci
**`k · (x, y) = (kx, ky)`**

## Contoh Soal & Pembahasan
2(2, 1.5) = (4, 3) dan −1(2, 1.5) = (−2, −1.5).

> **Tips Cepat:** Jika k < 0 arah berbalik; jika 0 < k < 1 panjang mengecil.', 'k · (x, y) = (kx, ky)', 'k · (x, y) = (kx, ky)', 'Perkalian skalar menjaga garis kerja vektor tetap sejajar (kolinear).', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks* Jika k < 0 arah berbalik; jika 0 < k < 1 panjang mengecil.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/06_perkalian_skalar.webp', 'SMA Kelas 11', 'Vektor dan Matriks', 191, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-042', 'course-math', 'Panjang / Magnitudo Vektor', 'SMA Kelas 11 • Vektor dan Matriks', 'text', '# Panjang / Magnitudo Vektor
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks*

![Ilustrasi Panjang / Magnitudo Vektor](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/07_panjang_magnitudo_vektor.webp)

## Pengertian & Inti Materi
Magnitudo menyatakan jarak atau kekuatan vektor tanpa memedulikan arahnya.

## Rumus / Aturan Kunci
**`|u| = √(x² + y² + z²)`**

## Contoh Soal & Pembahasan
Panjang vektor (3, −4) adalah √(9 + 16) = 5.

> **Tips Cepat:** Triple Pythagoras (3,4,5) dan (5,12,13) mempercepat hitungan.', '|u| = √(x² + y² + z²)', '|u| = √(x² + y² + z²)', 'Magnitudo menyatakan jarak atau kekuatan vektor tanpa memedulikan arahnya.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks* Triple Pythagoras (3,4,5) dan (5,12,13) mempercepat hitungan.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/07_panjang_magnitudo_vektor.webp', 'SMA Kelas 11', 'Vektor dan Matriks', 192, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-043', 'course-math', 'Dot Product (Perkalian Titik)', 'SMA Kelas 11 • Vektor dan Matriks', 'text', '# Dot Product (Perkalian Titik)
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks*

![Ilustrasi Dot Product (Perkalian Titik)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/08_dot_product.webp)

## Pengertian & Inti Materi
Dot product mengukur seberapa searah dua vektor; nilainya nol saat ortogonal.

## Rumus / Aturan Kunci
**`u · v = x₁x₂ + y₁y₂ = |u||v| cos θ`**

## Contoh Soal & Pembahasan
(4, 1) · (2, 3.5) = 8 + 3.5 = 11.5.

> **Tips Cepat:** Jika u · v = 0, maka kedua vektor pasti tegak lurus (90°).', 'u · v = x₁x₂ + y₁y₂ = |u||v| cos θ', 'u · v = x₁x₂ + y₁y₂ = |u||v| cos θ', 'Dot product mengukur seberapa searah dua vektor; nilainya nol saat ortogonal.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks* Jika u · v = 0, maka kedua vektor pasti tegak lurus (90°).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/08_dot_product.webp', 'SMA Kelas 11', 'Vektor dan Matriks', 193, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-044', 'course-math', 'Matriks & Ordo', 'SMA Kelas 11 • Vektor dan Matriks', 'text', '# Matriks & Ordo
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks*

![Ilustrasi Matriks & Ordo](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/09_matriks.webp)

## Pengertian & Inti Materi
Matriks merapikan tabel angka, sistem persamaan, hingga piksel gambar digital.

## Rumus / Aturan Kunci
**`Ordo = Baris × Kolom   (Ingat: Ba-Ko!)`**

## Contoh Soal & Pembahasan
Matriks 2×3 memiliki 2 baris mendatar dan 3 kolom tegak.

> **Tips Cepat:** Diagonal utama bergerak dari kiri atas ke kanan bawah.', 'Ordo = Baris × Kolom   (Ingat: Ba-Ko!)', 'Ordo = Baris × Kolom   (Ingat: Ba-Ko!)', 'Matriks merapikan tabel angka, sistem persamaan, hingga piksel gambar digital.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks* Diagonal utama bergerak dari kiri atas ke kanan bawah.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/09_matriks.webp', 'SMA Kelas 11', 'Vektor dan Matriks', 194, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-045', 'course-math', 'Operasi Matriks', 'SMA Kelas 11 • Vektor dan Matriks', 'text', '# Operasi Matriks
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks*

![Ilustrasi Operasi Matriks](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/10_operasi_matriks.webp)

## Pengertian & Inti Materi
Perkalian matriks tidak bersifat komutatif, jadi urutan penulisan tidak boleh ditukar sembarangan.

## Rumus / Aturan Kunci
**`Perkalian: (Baris A) · (Kolom B)`**

## Contoh Soal & Pembahasan
Matriks 2×3 dikalikan 3×2 menghasilkan matriks 2×2.

> **Tips Cepat:** Selalu cek kecocokan angka dalam: (m×n)(n×p) → m×p.', 'Perkalian: (Baris A) · (Kolom B)', 'Perkalian: (Baris A) · (Kolom B)', 'Perkalian matriks tidak bersifat komutatif, jadi urutan penulisan tidak boleh ditukar sembarangan.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks* Selalu cek kecocokan angka dalam: (m×n)(n×p) → m×p.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/10_operasi_matriks.webp', 'SMA Kelas 11', 'Vektor dan Matriks', 195, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-046', 'course-math', 'Determinan Matriks', 'SMA Kelas 11 • Vektor dan Matriks', 'text', '# Determinan Matriks
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks*

![Ilustrasi Determinan Matriks](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/11_determinan.webp)

## Pengertian & Inti Materi
Secara geometri, determinan mengukur faktor pengali luas/volume setelah transformasi.

## Rumus / Aturan Kunci
**`det(A) = ad − bc   |   Singular jika det(A) = 0`**

## Contoh Soal & Pembahasan
det([[3, 2], [1, 4]]) = 3(4) − 2(1) = 10.

> **Tips Cepat:** Jika det(A) = 0, matriks tersebut TIDAK memiliki invers!', 'det(A) = ad − bc   |   Singular jika det(A) = 0', 'det(A) = ad − bc   |   Singular jika det(A) = 0', 'Secara geometri, determinan mengukur faktor pengali luas/volume setelah transformasi.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks* Jika det(A) = 0, matriks tersebut TIDAK memiliki invers!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/11_determinan.webp', 'SMA Kelas 11', 'Vektor dan Matriks', 196, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-047', 'course-math', 'Invers Matriks', 'SMA Kelas 11 • Vektor dan Matriks', 'text', '# Invers Matriks
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks*

![Ilustrasi Invers Matriks](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/12_invers_matriks.webp)

## Pengertian & Inti Materi
Invers matriks berperan seperti kebalikan perkalian angka untuk menyelesaikan persamaan matriks.

## Rumus / Aturan Kunci
**`A⁻¹ = (1 / det A) · adj(A)`**

## Contoh Soal & Pembahasan
Invers [[2, 1], [5, 3]] adalah [[3, −1], [−5, 2]].

> **Tips Cepat:** Hafalkan: diagonal utama tukar tempat, diagonal samping ganti tanda.', 'A⁻¹ = (1 / det A) · adj(A)', 'A⁻¹ = (1 / det A) · adj(A)', 'Invers matriks berperan seperti kebalikan perkalian angka untuk menyelesaikan persamaan matriks.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks* Hafalkan: diagonal utama tukar tempat, diagonal samping ganti tanda.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/12_invers_matriks.webp', 'SMA Kelas 11', 'Vektor dan Matriks', 197, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-048', 'course-math', 'SPL Menggunakan Matriks', 'SMA Kelas 11 • Vektor dan Matriks', 'text', '# SPL Menggunakan Matriks
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks*

![Ilustrasi SPL Menggunakan Matriks](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/13_spl_dengan_matriks.webp)

## Pengertian & Inti Materi
Matriks membuat penyelesaian sistem persamaan 2 atau 3 variabel jadi terstruktur dan mudah diprogram.

## Rumus / Aturan Kunci
**`X = A⁻¹ · B   |   x = Dₓ/D, y = Dᵧ/D`**

## Contoh Soal & Pembahasan
2x + y = 5, x − y = 1 → D = −3, Dₓ = −6 → x = 2, y = 1.

> **Tips Cepat:** Untuk Dₓ, ganti kolom koefisien x dengan kolom konstanta B.', 'X = A⁻¹ · B   |   x = Dₓ/D, y = Dᵧ/D', 'X = A⁻¹ · B   |   x = Dₓ/D, y = Dᵧ/D', 'Matriks membuat penyelesaian sistem persamaan 2 atau 3 variabel jadi terstruktur dan mudah diprogram.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks* Untuk Dₓ, ganti kolom koefisien x dengan kolom konstanta B.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/13_spl_dengan_matriks.webp', 'SMA Kelas 11', 'Vektor dan Matriks', 198, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-049', 'course-math', 'Transformasi dengan Matriks', 'SMA Kelas 11 • Vektor dan Matriks', 'text', '# Transformasi dengan Matriks
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks*

![Ilustrasi Transformasi dengan Matriks](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/14_transformasi_dengan_matriks.webp)

## Pengertian & Inti Materi
Setiap transformasi linear pada bidang Kartesius dapat diwakili satu matriks 2×2.

## Rumus / Aturan Kunci
**`[x'', y'']ᵀ = M · [x, y]ᵀ`**

## Contoh Soal & Pembahasan
Rotasi (2, 1) sebesar 90° berlawanan jarum jam menghasilkan (−1, 2).

> **Tips Cepat:** Untuk komposisi T₂ lalu T₁, matriksnya dikalikan sebagai M₁ · M₂.', '[x'', y'']ᵀ = M · [x, y]ᵀ', '[x'', y'']ᵀ = M · [x, y]ᵀ', 'Setiap transformasi linear pada bidang Kartesius dapat diwakili satu matriks 2×2.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • D Vektor dan Matriks* Untuk komposisi T₂ lalu T₁, matriksnya dikalikan sebagai M₁ · M₂.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/D_Vektor_dan_Matriks/14_transformasi_dengan_matriks.webp', 'SMA Kelas 11', 'Vektor dan Matriks', 199, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-050', 'course-math', 'Konsep Limit', 'SMA Kelas 11 • Kalkulus Dasar', 'text', '# Konsep Limit
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar*

![Ilustrasi Konsep Limit](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/01_konsep_limit.webp)

## Pengertian & Inti Materi
Walaupun fungsi berlubang di x = c, limitnya tetap ada selama arah kiri dan kanan bertemu di satu nilai.

## Rumus / Aturan Kunci
**`lim (x→c) f(x) = L   ⇔   Limit kiri = Limit kanan = L`**

## Contoh Soal & Pembahasan
Pada (x²−4)/(x−2), saat x→2 nilainya mendekati 4.

> **Tips Cepat:** Limit peduli ''mendekati apa'', bukan nilai persis di x = c!', 'lim (x→c) f(x) = L   ⇔   Limit kiri = Limit kanan = L', 'lim (x→c) f(x) = L   ⇔   Limit kiri = Limit kanan = L', 'Walaupun fungsi berlubang di x = c, limitnya tetap ada selama arah kiri dan kanan bertemu di satu nilai.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar* Limit peduli ''mendekati apa'', bukan nilai persis di x = c!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/01_konsep_limit.webp', 'SMA Kelas 11', 'Kalkulus Dasar', 200, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-051', 'course-math', 'Limit Fungsi Aljabar', 'SMA Kelas 11 • Kalkulus Dasar', 'text', '# Limit Fungsi Aljabar
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar*

![Ilustrasi Limit Fungsi Aljabar](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/02_limit_fungsi_aljabar.webp)

## Pengertian & Inti Materi
Aljabar menyederhanakan faktor yang menyebabkan pembagian nol sebelum nilai x disubstitusikan.

## Rumus / Aturan Kunci
**`Faktorkan / Kali Sekawan  →  Coret pembuat nol  →  Substitusi`**

## Contoh Soal & Pembahasan
lim (x→3) (x²−9)/(x−3) = lim (x+3) = 6.

> **Tips Cepat:** Jangan pernah langsung memfaktorkan sebelum mengecek apakah hasilnya 0/0.', 'Faktorkan / Kali Sekawan  →  Coret pembuat nol  →  Substitusi', 'Faktorkan / Kali Sekawan  →  Coret pembuat nol  →  Substitusi', 'Aljabar menyederhanakan faktor yang menyebabkan pembagian nol sebelum nilai x disubstitusikan.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar* Jangan pernah langsung memfaktorkan sebelum mengecek apakah hasilnya 0/0.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/02_limit_fungsi_aljabar.webp', 'SMA Kelas 11', 'Kalkulus Dasar', 201, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-052', 'course-math', 'Limit Menuju Tak Hingga', 'SMA Kelas 11 • Kalkulus Dasar', 'text', '# Limit Menuju Tak Hingga
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar*

![Ilustrasi Limit Menuju Tak Hingga](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/03_limit_tak_hingga.webp)

## Pengertian & Inti Materi
Saat x sangat besar, suku pangkat tertinggi mendominasi perilaku rasio polinomial.

## Rumus / Aturan Kunci
**`m < n → 0   |   m = n → a/p   |   m > n → ±∞`**

## Contoh Soal & Pembahasan
lim (x→∞) (2x+1)/(x+0,5) = 2/1 = 2.

> **Tips Cepat:** Cukup lihat pangkat tertinggi di atas (m) dan di bawah (n).', 'm < n → 0   |   m = n → a/p   |   m > n → ±∞', 'm < n → 0   |   m = n → a/p   |   m > n → ±∞', 'Saat x sangat besar, suku pangkat tertinggi mendominasi perilaku rasio polinomial.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar* Cukup lihat pangkat tertinggi di atas (m) dan di bawah (n).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/03_limit_tak_hingga.webp', 'SMA Kelas 11', 'Kalkulus Dasar', 202, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-053', 'course-math', 'Limit Trigonometri Dasar', 'SMA Kelas 11 • Kalkulus Dasar', 'text', '# Limit Trigonometri Dasar
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar*

![Ilustrasi Limit Trigonometri Dasar](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/04_limit_trigonometri_dasar.webp)

## Pengertian & Inti Materi
Untuk sudut sangat kecil, nilai sin x dan tan x hampir sama persis dengan besar sudut x dalam radian.

## Rumus / Aturan Kunci
**`lim (x→0) sin(ax)/(bx) = a/b`**

## Contoh Soal & Pembahasan
lim (x→0) sin(5x)/(2x) = 5/2.

> **Tips Cepat:** Hati-hati: rumus ini HANYA berlaku saat x → 0 dan dalam radian!', 'lim (x→0) sin(ax)/(bx) = a/b', 'lim (x→0) sin(ax)/(bx) = a/b', 'Untuk sudut sangat kecil, nilai sin x dan tan x hampir sama persis dengan besar sudut x dalam radian.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar* Hati-hati: rumus ini HANYA berlaku saat x → 0 dan dalam radian!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/04_limit_trigonometri_dasar.webp', 'SMA Kelas 11', 'Kalkulus Dasar', 203, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-054', 'course-math', 'Kekontinuan Fungsi', 'SMA Kelas 11 • Kalkulus Dasar', 'text', '# Kekontinuan Fungsi
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar*

![Ilustrasi Kekontinuan Fungsi](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/05_kekontinuan_fungsi.webp)

## Pengertian & Inti Materi
Fungsi kontinu tidak memiliki lubang, loncatan, atau asimtot tegak di titik yang diperiksa.

## Rumus / Aturan Kunci
**`Kontinu di c ⇔ f(c) ada, lim f(x) ada, dan lim f(x) = f(c)`**

## Contoh Soal & Pembahasan
Pada grafik di atas, limit kiri (1,5) ≠ limit kanan (3) sehingga diskontinu di x = 1.

> **Tips Cepat:** Secara visual: bisa digambar tanpa mengangkat pensil.', 'Kontinu di c ⇔ f(c) ada, lim f(x) ada, dan lim f(x) = f(c)', 'Kontinu di c ⇔ f(c) ada, lim f(x) ada, dan lim f(x) = f(c)', 'Fungsi kontinu tidak memiliki lubang, loncatan, atau asimtot tegak di titik yang diperiksa.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar* Secara visual: bisa digambar tanpa mengangkat pensil.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/05_kekontinuan_fungsi.webp', 'SMA Kelas 11', 'Kalkulus Dasar', 204, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-055', 'course-math', 'Konsep Turunan (Derivative)', 'SMA Kelas 11 • Kalkulus Dasar', 'text', '# Konsep Turunan (Derivative)
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar*

![Ilustrasi Konsep Turunan (Derivative)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/06_konsep_turunan.webp)

## Pengertian & Inti Materi
Turunan mengukur seberapa cepat output berubah ketika input bergeser sangat kecil.

## Rumus / Aturan Kunci
**`f''(x) = lim (h→0) (f(x+h) − f(x)) / h`**

## Contoh Soal & Pembahasan
Jika posisi s(t) diturunkan terhadap waktu, hasilnya kecepatan sesaat v(t).

> **Tips Cepat:** Bayangkan dua titik kurva semakin rapat hingga jadi 1 titik singgung.', 'f''(x) = lim (h→0) (f(x+h) − f(x)) / h', 'f''(x) = lim (h→0) (f(x+h) − f(x)) / h', 'Turunan mengukur seberapa cepat output berubah ketika input bergeser sangat kecil.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar* Bayangkan dua titik kurva semakin rapat hingga jadi 1 titik singgung.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/06_konsep_turunan.webp', 'SMA Kelas 11', 'Kalkulus Dasar', 205, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-056', 'course-math', 'Aturan Turunan', 'SMA Kelas 11 • Kalkulus Dasar', 'text', '# Aturan Turunan
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar*

![Ilustrasi Aturan Turunan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/07_aturan_turunan.webp)

## Pengertian & Inti Materi
Kombinasi aturan ini memungkinkan kita menurunkan hampir semua fungsi aljabar tanpa menghitung limit lagi.

## Rumus / Aturan Kunci
**`(xⁿ)'' = n·xⁿ⁻¹   |   (uv)'' = u''v + uv''`**

## Contoh Soal & Pembahasan
Turunan dari (2x + 1)³ adalah 3(2x+1)² · 2 = 6(2x+1)².

> **Tips Cepat:** Pada aturan rantai, turunkan bagian luar dulu lalu kali turunan dalamnya.', '(xⁿ)'' = n·xⁿ⁻¹   |   (uv)'' = u''v + uv''', '(xⁿ)'' = n·xⁿ⁻¹   |   (uv)'' = u''v + uv''', 'Kombinasi aturan ini memungkinkan kita menurunkan hampir semua fungsi aljabar tanpa menghitung limit lagi.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar* Pada aturan rantai, turunkan bagian luar dulu lalu kali turunan dalamnya.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/07_aturan_turunan.webp', 'SMA Kelas 11', 'Kalkulus Dasar', 206, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-057', 'course-math', 'Turunan Fungsi Polinomial', 'SMA Kelas 11 • Kalkulus Dasar', 'text', '# Turunan Fungsi Polinomial
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar*

![Ilustrasi Turunan Fungsi Polinomial](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/08_turunan_fungsi_polinomial.webp)

## Pengertian & Inti Materi
Turunan polinomial dihitung suku demi suku dan langsung memetakan di mana grafik mencapai puncak/lembah.

## Rumus / Aturan Kunci
**`f''(x) > 0: naik  |  f''(x) < 0: turun  |  f''(x) = 0: stasioner`**

## Contoh Soal & Pembahasan
f(x) = x³ − 3x → f''(x) = 3x² − 3 = 0 di x = −1 dan x = 1.

> **Tips Cepat:** Pangkat turun 1 tingkat: kubik → kuadrat → linear.', 'f''(x) > 0: naik  |  f''(x) < 0: turun  |  f''(x) = 0: stasioner', 'f''(x) > 0: naik  |  f''(x) < 0: turun  |  f''(x) = 0: stasioner', 'Turunan polinomial dihitung suku demi suku dan langsung memetakan di mana grafik mencapai puncak/lembah.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar* Pangkat turun 1 tingkat: kubik → kuadrat → linear.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/08_turunan_fungsi_polinomial.webp', 'SMA Kelas 11', 'Kalkulus Dasar', 207, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-058', 'course-math', 'Turunan Fungsi Trigonometri', 'SMA Kelas 11 • Kalkulus Dasar', 'text', '# Turunan Fungsi Trigonometri
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar*

![Ilustrasi Turunan Fungsi Trigonometri](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/09_turunan_trigonometri_dasar.webp)

## Pengertian & Inti Materi
Perubahan laju gelombang sinus mengikuti gelombang cosinus yang bergeser 90°.

## Rumus / Aturan Kunci
**`(sin x)'' = cos x   |   (cos x)'' = −sin x   |   (tan x)'' = sec²x`**

## Contoh Soal & Pembahasan
Turunan dari sin(3x) adalah 3 cos(3x) (aturan rantai).

> **Tips Cepat:** Aturan ini hanya berlaku jika sudut x dinyatakan dalam radian.', '(sin x)'' = cos x   |   (cos x)'' = −sin x   |   (tan x)'' = sec²x', '(sin x)'' = cos x   |   (cos x)'' = −sin x   |   (tan x)'' = sec²x', 'Perubahan laju gelombang sinus mengikuti gelombang cosinus yang bergeser 90°.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar* Aturan ini hanya berlaku jika sudut x dinyatakan dalam radian.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/09_turunan_trigonometri_dasar.webp', 'SMA Kelas 11', 'Kalkulus Dasar', 208, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-059', 'course-math', 'Gradien Garis Singgung', 'SMA Kelas 11 • Kalkulus Dasar', 'text', '# Gradien Garis Singgung
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar*

![Ilustrasi Gradien Garis Singgung](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/10_gradien_garis_singgung.webp)

## Pengertian & Inti Materi
Turunan pertama di suatu titik bernilai sama persis dengan kemiringan garis singgung kurva di titik itu.

## Rumus / Aturan Kunci
**`m = f''(x₁)   ⇒   y − y₁ = m(x − x₁)`**

## Contoh Soal & Pembahasan
Pada y = x² di (2,4), m = 2(2) = 4 → y = 4x − 4.

> **Tips Cepat:** Masukkan x₁ ke f(x) untuk y₁, ke f''(x) untuk gradien m.', 'm = f''(x₁)   ⇒   y − y₁ = m(x − x₁)', 'm = f''(x₁)   ⇒   y − y₁ = m(x − x₁)', 'Turunan pertama di suatu titik bernilai sama persis dengan kemiringan garis singgung kurva di titik itu.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar* Masukkan x₁ ke f(x) untuk y₁, ke f''(x) untuk gradien m.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/10_gradien_garis_singgung.webp', 'SMA Kelas 11', 'Kalkulus Dasar', 209, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-060', 'course-math', 'Laju Perubahan', 'SMA Kelas 11 • Kalkulus Dasar', 'text', '# Laju Perubahan
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar*

![Ilustrasi Laju Perubahan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/11_laju_perubahan.webp)

## Pengertian & Inti Materi
Kalkulus lahir untuk menjelaskan perubahan terus-menerus seperti gerak benda, arus listrik, dan pertumbuhan.

## Rumus / Aturan Kunci
**`s(t)  →[turunan]→  v(t)  →[turunan]→  a(t)`**

## Contoh Soal & Pembahasan
Jika s(t) = t² + 4t, maka v(t) = 2t + 4 dan a(t) = 2.

> **Tips Cepat:** Kata kunci ''laju perubahan'' atau ''kecepatan'' = turunan pertama!', 's(t)  →[turunan]→  v(t)  →[turunan]→  a(t)', 's(t)  →[turunan]→  v(t)  →[turunan]→  a(t)', 'Kalkulus lahir untuk menjelaskan perubahan terus-menerus seperti gerak benda, arus listrik, dan pertumbuhan.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar* Kata kunci ''laju perubahan'' atau ''kecepatan'' = turunan pertama!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/11_laju_perubahan.webp', 'SMA Kelas 11', 'Kalkulus Dasar', 210, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-061', 'course-math', 'Aplikasi Turunan Sederhana', 'SMA Kelas 11 • Kalkulus Dasar', 'text', '# Aplikasi Turunan Sederhana
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar*

![Ilustrasi Aplikasi Turunan Sederhana](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/12_aplikasi_turunan_sederhana.webp)

## Pengertian & Inti Materi
Turunan membantu menentukan ukuran kotak volume terbesar atau biaya produksi minimum.

## Rumus / Aturan Kunci
**`Nilai maks/min tercapai saat f''(x) = 0 atau di ujung interval`**

## Contoh Soal & Pembahasan
Keliling persegi panjang 20 m → luas maks 25 m² saat ukuran 5×5.

> **Tips Cepat:** Uji dengan f''''(x): negatif berarti maks, positif berarti min.', 'Nilai maks/min tercapai saat f''(x) = 0 atau di ujung interval', 'Nilai maks/min tercapai saat f''(x) = 0 atau di ujung interval', 'Turunan membantu menentukan ukuran kotak volume terbesar atau biaya produksi minimum.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • E Kalkulus Dasar* Uji dengan f''''(x): negatif berarti maks, positif berarti min.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/E_Kalkulus_Dasar/12_aplikasi_turunan_sederhana.webp', 'SMA Kelas 11', 'Kalkulus Dasar', 211, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-062', 'course-math', 'Distribusi Probabilitas', 'SMA Kelas 11 • Statistika dan Probabilitas', 'text', '# Distribusi Probabilitas
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • F Statistika dan Probabilitas*

![Ilustrasi Distribusi Probabilitas](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/F_Statistika_dan_Probabilitas/01_distribusi_probabilitas.webp)

## Pengertian & Inti Materi
Distribusi probabilitas memasangkan setiap kemungkinan hasil dengan peluang kemunculannya.

## Rumus / Aturan Kunci
**`∑ P(xᵢ) = 1   dan   0 ≤ P(xᵢ) ≤ 1`**

## Contoh Soal & Pembahasan
Pada pelemparan dadu setimbang, setiap sisi 1–6 punya peluang 1/6; jumlahnya 1.

> **Tips Cepat:** Selalu jumlahkan semua peluang di tabel — hasilnya wajib tepat 1!', '∑ P(xᵢ) = 1   dan   0 ≤ P(xᵢ) ≤ 1', '∑ P(xᵢ) = 1   dan   0 ≤ P(xᵢ) ≤ 1', 'Distribusi probabilitas memasangkan setiap kemungkinan hasil dengan peluang kemunculannya.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • F Statistika dan Probabilitas* Selalu jumlahkan semua peluang di tabel — hasilnya wajib tepat 1!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/F_Statistika_dan_Probabilitas/01_distribusi_probabilitas.webp', 'SMA Kelas 11', 'Statistika dan Probabilitas', 212, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-063', 'course-math', 'Variabel Acak', 'SMA Kelas 11 • Statistika dan Probabilitas', 'text', '# Variabel Acak
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • F Statistika dan Probabilitas*

![Ilustrasi Variabel Acak](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/F_Statistika_dan_Probabilitas/02_variabel_acak.webp)

## Pengertian & Inti Materi
Variabel acak ditulis huruf kapital (X), sedangkan nilainya huruf kecil (x).

## Rumus / Aturan Kunci
**`X : Ruang Sampel (S) → Bilangan Real (ℝ)`**

## Contoh Soal & Pembahasan
Dua koin dilempar: X = banyaknya angka ∈ {0, 1, 2}.

> **Tips Cepat:** Cepat bedakan: ''berapa banyak?'' = diskrit; ''seberapa besar?'' = kontinu.', 'X : Ruang Sampel (S) → Bilangan Real (ℝ)', 'X : Ruang Sampel (S) → Bilangan Real (ℝ)', 'Variabel acak ditulis huruf kapital (X), sedangkan nilainya huruf kecil (x).', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • F Statistika dan Probabilitas* Cepat bedakan: ''berapa banyak?'' = diskrit; ''seberapa besar?'' = kontinu.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/F_Statistika_dan_Probabilitas/02_variabel_acak.webp', 'SMA Kelas 11', 'Statistika dan Probabilitas', 213, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-064', 'course-math', 'Distribusi Diskrit (PMF)', 'SMA Kelas 11 • Statistika dan Probabilitas', 'text', '# Distribusi Diskrit (PMF)
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • F Statistika dan Probabilitas*

![Ilustrasi Distribusi Diskrit (PMF)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/F_Statistika_dan_Probabilitas/03_distribusi_diskrit.webp)

## Pengertian & Inti Materi
Pada distribusi diskrit, grafik berbentuk batang terpisah dengan jumlah tinggi batang = 1.

## Rumus / Aturan Kunci
**`P(X ≤ k) = ∑_{x≤k} P(X = x)`**

## Contoh Soal & Pembahasan
Dua koin: P(X=0)=1/4, P(X=1)=2/4, P(X=2)=1/4.

> **Tips Cepat:** Gunakan komplemen P(X ≥ 1) = 1 − P(X = 0) agar hitungan singkat.', 'P(X ≤ k) = ∑_{x≤k} P(X = x)', 'P(X ≤ k) = ∑_{x≤k} P(X = x)', 'Pada distribusi diskrit, grafik berbentuk batang terpisah dengan jumlah tinggi batang = 1.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • F Statistika dan Probabilitas* Gunakan komplemen P(X ≥ 1) = 1 − P(X = 0) agar hitungan singkat.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/F_Statistika_dan_Probabilitas/03_distribusi_diskrit.webp', 'SMA Kelas 11', 'Statistika dan Probabilitas', 214, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-065', 'course-math', 'Distribusi Binomial', 'SMA Kelas 11 • Statistika dan Probabilitas', 'text', '# Distribusi Binomial
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • F Statistika dan Probabilitas*

![Ilustrasi Distribusi Binomial](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/F_Statistika_dan_Probabilitas/04_distribusi_binomial.webp)

## Pengertian & Inti Materi
Distribusi binomial menghitung peluang tepat k sukses dari n percobaan identik yang saling bebas.

## Rumus / Aturan Kunci
**`P(X = k) = C(n, k) · pᵏ · (1 − p)ⁿ⁻ᵏ`**

## Contoh Soal & Pembahasan
6 koin setimbang: peluang tepat 3 angka = C(6,3)(0,5)⁶ = 20/64 = 0,3125.

> **Tips Cepat:** Ingat syarat B-I-N-S: Biner, Independen, n tetap, Sukses (p) tetap.', 'P(X = k) = C(n, k) · pᵏ · (1 − p)ⁿ⁻ᵏ', 'P(X = k) = C(n, k) · pᵏ · (1 − p)ⁿ⁻ᵏ', 'Distribusi binomial menghitung peluang tepat k sukses dari n percobaan identik yang saling bebas.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • F Statistika dan Probabilitas* Ingat syarat B-I-N-S: Biner, Independen, n tetap, Sukses (p) tetap.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/F_Statistika_dan_Probabilitas/04_distribusi_binomial.webp', 'SMA Kelas 11', 'Statistika dan Probabilitas', 215, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-066', 'course-math', 'Distribusi Normal (Pengayaan)', 'SMA Kelas 11 • Statistika dan Probabilitas', 'text', '# Distribusi Normal (Pengayaan)
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • F Statistika dan Probabilitas*

![Ilustrasi Distribusi Normal (Pengayaan)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/F_Statistika_dan_Probabilitas/05_distribusi_normal.webp)

## Pengertian & Inti Materi
Banyak fenomena alam seperti tinggi badan dan skor ujian mendekati distribusi normal.

## Rumus / Aturan Kunci
**`z = (x − μ) / σ   |   68% (±1σ), 95% (±2σ), 99,7% (±3σ)`**

## Contoh Soal & Pembahasan
Nilai x = 85 dengan μ = 75 dan σ = 5 memiliki skor baku z = +2.

> **Tips Cepat:** Rata-rata, median, dan modus berada di titik puncak yang sama (μ).', 'z = (x − μ) / σ   |   68% (±1σ), 95% (±2σ), 99,7% (±3σ)', 'z = (x − μ) / σ   |   68% (±1σ), 95% (±2σ), 99,7% (±3σ)', 'Banyak fenomena alam seperti tinggi badan dan skor ujian mendekati distribusi normal.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • F Statistika dan Probabilitas* Rata-rata, median, dan modus berada di titik puncak yang sama (μ).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/F_Statistika_dan_Probabilitas/05_distribusi_normal.webp', 'SMA Kelas 11', 'Statistika dan Probabilitas', 216, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-067', 'course-math', 'Nilai Harapan (Expected Value)', 'SMA Kelas 11 • Statistika dan Probabilitas', 'text', '# Nilai Harapan (Expected Value)
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • F Statistika dan Probabilitas*

![Ilustrasi Nilai Harapan (Expected Value)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/F_Statistika_dan_Probabilitas/06_nilai_harapan.webp)

## Pengertian & Inti Materi
Expected value bukan harus angka yang mungkin terjadi sekali main, melainkan rata-rata ribuan percobaan.

## Rumus / Aturan Kunci
**`E(X) = ∑ xᵢ · P(xᵢ)   |   Binomial: E(X) = n·p`**

## Contoh Soal & Pembahasan
Lempar dadu adil: E(X) = (1+2+3+4+5+6)/6 = 3,5.

> **Tips Cepat:** Kalikan setiap nilai dengan peluangnya, lalu jumlahkan semua.', 'E(X) = ∑ xᵢ · P(xᵢ)   |   Binomial: E(X) = n·p', 'E(X) = ∑ xᵢ · P(xᵢ)   |   Binomial: E(X) = n·p', 'Expected value bukan harus angka yang mungkin terjadi sekali main, melainkan rata-rata ribuan percobaan.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • F Statistika dan Probabilitas* Kalikan setiap nilai dengan peluangnya, lalu jumlahkan semua.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/F_Statistika_dan_Probabilitas/06_nilai_harapan.webp', 'SMA Kelas 11', 'Statistika dan Probabilitas', 217, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-068', 'course-math', 'Varians & Standar Deviasi', 'SMA Kelas 11 • Statistika dan Probabilitas', 'text', '# Varians & Standar Deviasi
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • F Statistika dan Probabilitas*

![Ilustrasi Varians & Standar Deviasi](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/F_Statistika_dan_Probabilitas/07_varians_dan_standar_deviasi.webp)

## Pengertian & Inti Materi
Standar deviasi mengembalikan satuan varians ke satuan asli data.

## Rumus / Aturan Kunci
**`σ² = E(X²) − [E(X)]²   |   σ = √σ²`**

## Contoh Soal & Pembahasan
Binomial n=100, p=0,5 → μ=50, σ²=25, σ=5.

> **Tips Cepat:** Semakin kecil σ, data semakin seragam dan mendekati rata-rata.', 'σ² = E(X²) − [E(X)]²   |   σ = √σ²', 'σ² = E(X²) − [E(X)]²   |   σ = √σ²', 'Standar deviasi mengembalikan satuan varians ke satuan asli data.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • F Statistika dan Probabilitas* Semakin kecil σ, data semakin seragam dan mendekati rata-rata.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/F_Statistika_dan_Probabilitas/07_varians_dan_standar_deviasi.webp', 'SMA Kelas 11', 'Statistika dan Probabilitas', 218, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-069', 'course-math', 'Probabilitas Bersyarat', 'SMA Kelas 11 • Statistika dan Probabilitas', 'text', '# Probabilitas Bersyarat
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • F Statistika dan Probabilitas*

![Ilustrasi Probabilitas Bersyarat](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/F_Statistika_dan_Probabilitas/08_probabilitas_bersyarat.webp)

## Pengertian & Inti Materi
Informasi baru (B terjadi) mengubah peluang kejadian lain (A) jika keduanya tidak saling bebas.

## Rumus / Aturan Kunci
**`P(A | B) = P(A ∩ B) / P(B)`**

## Contoh Soal & Pembahasan
Ambil 2 bola tanpa pengembalian memengaruhi peluang pengambilan ke-2.

> **Tips Cepat:** Kata ''dengan syarat'' atau ''jika diketahui'' mempersempit ruang sampel jadi B!', 'P(A | B) = P(A ∩ B) / P(B)', 'P(A | B) = P(A ∩ B) / P(B)', 'Informasi baru (B terjadi) mengubah peluang kejadian lain (A) jika keduanya tidak saling bebas.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • F Statistika dan Probabilitas* Kata ''dengan syarat'' atau ''jika diketahui'' mempersempit ruang sampel jadi B!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/F_Statistika_dan_Probabilitas/08_probabilitas_bersyarat.webp', 'SMA Kelas 11', 'Statistika dan Probabilitas', 219, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-070', 'course-math', 'Teorema Bayes (Pengayaan)', 'SMA Kelas 11 • Statistika dan Probabilitas', 'text', '# Teorema Bayes (Pengayaan)
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • F Statistika dan Probabilitas*

![Ilustrasi Teorema Bayes (Pengayaan)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/F_Statistika_dan_Probabilitas/09_teorema_bayes.webp)

## Pengertian & Inti Materi
Teorema Bayes adalah fondasi spam filter, diagnosis medis, dan banyak algoritma machine learning.

## Rumus / Aturan Kunci
**`P(A | B) = [P(B | A) · P(A)] / P(B)`**

## Contoh Soal & Pembahasan
Digunakan untuk menghitung peluang benar-benar sakit saat hasil tes menunjukkan positif.

> **Tips Cepat:** Sangat mudah jika divisualisasikan sebagai diagram pohon dua tahap!', 'P(A | B) = [P(B | A) · P(A)] / P(B)', 'P(A | B) = [P(B | A) · P(A)] / P(B)', 'Teorema Bayes adalah fondasi spam filter, diagnosis medis, dan banyak algoritma machine learning.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • F Statistika dan Probabilitas* Sangat mudah jika divisualisasikan sebagai diagram pohon dua tahap!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/F_Statistika_dan_Probabilitas/09_teorema_bayes.webp', 'SMA Kelas 11', 'Statistika dan Probabilitas', 220, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-071', 'course-math', 'Korelasi dan Regresi Linear', 'SMA Kelas 11 • Statistika dan Probabilitas', 'text', '# Korelasi dan Regresi Linear
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • F Statistika dan Probabilitas*

![Ilustrasi Korelasi dan Regresi Linear](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/F_Statistika_dan_Probabilitas/10_korelasi_dan_regresi.webp)

## Pengertian & Inti Materi
Regresi linear mencari garis lurus yang meminimalkan jarak kuadrat terhadap titik-titik data.

## Rumus / Aturan Kunci
**`ŷ = ax + b   |   Koefisien korelasi −1 ≤ r ≤ 1`**

## Contoh Soal & Pembahasan
Nilai r mendekati +1 menandakan hubungan linear positif yang sangat kuat.

> **Tips Cepat:** Korelasi kuat tidak selalu berarti hubungan sebab-akibat!', 'ŷ = ax + b   |   Koefisien korelasi −1 ≤ r ≤ 1', 'ŷ = ax + b   |   Koefisien korelasi −1 ≤ r ≤ 1', 'Regresi linear mencari garis lurus yang meminimalkan jarak kuadrat terhadap titik-titik data.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • F Statistika dan Probabilitas* Korelasi kuat tidak selalu berarti hubungan sebab-akibat!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/F_Statistika_dan_Probabilitas/10_korelasi_dan_regresi.webp', 'SMA Kelas 11', 'Statistika dan Probabilitas', 221, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-072', 'course-math', 'Logika Matematika', 'SMA Kelas 11 • Matematika Diskrit', 'text', '# Logika Matematika
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit*

![Ilustrasi Logika Matematika](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/01_logika_matematika.webp)

## Pengertian & Inti Materi
Logika matematika membantu menyusun bukti matematis dan kondisi if-else dalam pemrograman.

## Rumus / Aturan Kunci
**`Negasi (~p): membalik nilai kebenaran p`**

## Contoh Soal & Pembahasan
''Jakarta ibu kota Indonesia'' (B); ''Berapa umurmu?'' (bukan pernyataan).

> **Tips Cepat:** Cek dulu apakah kalimat bisa diputuskan B atau S secara pasti.', 'Negasi (~p): membalik nilai kebenaran p', 'Negasi (~p): membalik nilai kebenaran p', 'Logika matematika membantu menyusun bukti matematis dan kondisi if-else dalam pemrograman.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit* Cek dulu apakah kalimat bisa diputuskan B atau S secara pasti.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/01_logika_matematika.webp', 'SMA Kelas 11', 'Matematika Diskrit', 222, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-073', 'course-math', 'Pernyataan dan Proposisi', 'SMA Kelas 11 • Matematika Diskrit', 'text', '# Pernyataan dan Proposisi
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit*

![Ilustrasi Pernyataan dan Proposisi](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/02_pernyataan_dan_proposisi.webp)

## Pengertian & Inti Materi
Nilai kebenaran proposisi majemuk ditentukan oleh nilai tiap proposisi penyusunnya.

## Rumus / Aturan Kunci
**`Proposisi majemuk = proposisi tunggal + perangkai logika`**

## Contoh Soal & Pembahasan
Jika p = ''Hujan'' dan q = ''Jalan basah'', maka p → q artinya ''Jika hujan maka jalan basah''.

> **Tips Cepat:** Huruf kecil p, q, r dipakai melambangkan proposisi.', 'Proposisi majemuk = proposisi tunggal + perangkai logika', 'Proposisi majemuk = proposisi tunggal + perangkai logika', 'Nilai kebenaran proposisi majemuk ditentukan oleh nilai tiap proposisi penyusunnya.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit* Huruf kecil p, q, r dipakai melambangkan proposisi.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/02_pernyataan_dan_proposisi.webp', 'SMA Kelas 11', 'Matematika Diskrit', 223, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-074', 'course-math', 'Konjungsi (∧) dan Disjungsi (∨)', 'SMA Kelas 11 • Matematika Diskrit', 'text', '# Konjungsi (∧) dan Disjungsi (∨)
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit*

![Ilustrasi Konjungsi (∧) dan Disjungsi (∨)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/03_konjungsi_dan_disjungsi.webp)

## Pengertian & Inti Materi
Operator && dan || di bahasa pemrograman bekerja persis seperti konjungsi dan disjungsi.

## Rumus / Aturan Kunci
**`∧ ketat (butuh semua B)   |   ∨ longgar (cukup satu B)`**

## Contoh Soal & Pembahasan
p = B, q = S → p ∧ q = S, sedangkan p ∨ q = B.

> **Tips Cepat:** Hukum De Morgan: ~(p∧q) ≡ ~p∨~q dan ~(p∨q) ≡ ~p∧~q.', '∧ ketat (butuh semua B)   |   ∨ longgar (cukup satu B)', '∧ ketat (butuh semua B)   |   ∨ longgar (cukup satu B)', 'Operator && dan || di bahasa pemrograman bekerja persis seperti konjungsi dan disjungsi.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit* Hukum De Morgan: ~(p∧q) ≡ ~p∨~q dan ~(p∨q) ≡ ~p∧~q.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/03_konjungsi_dan_disjungsi.webp', 'SMA Kelas 11', 'Matematika Diskrit', 224, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-075', 'course-math', 'Implikasi (→) dan Biimplikasi (↔)', 'SMA Kelas 11 • Matematika Diskrit', 'text', '# Implikasi (→) dan Biimplikasi (↔)
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit*

![Ilustrasi Implikasi (→) dan Biimplikasi (↔)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/04_implikasi_dan_biimplikasi.webp)

## Pengertian & Inti Materi
Implikasi ibarat janji: hanya dianggap melanggar (salah) jika syarat terpenuhi tetapi akibat tidak terjadi.

## Rumus / Aturan Kunci
**`p → q salah HANYA saat B → S  |  p → q ≡ ~q → ~p`**

## Contoh Soal & Pembahasan
~p ∨ q memiliki tabel kebenaran identik dengan p → q.

> **Tips Cepat:** Hanya kontraposisi yang selalu ekuivalen dengan implikasi aslinya!', 'p → q salah HANYA saat B → S  |  p → q ≡ ~q → ~p', 'p → q salah HANYA saat B → S  |  p → q ≡ ~q → ~p', 'Implikasi ibarat janji: hanya dianggap melanggar (salah) jika syarat terpenuhi tetapi akibat tidak terjadi.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit* Hanya kontraposisi yang selalu ekuivalen dengan implikasi aslinya!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/04_implikasi_dan_biimplikasi.webp', 'SMA Kelas 11', 'Matematika Diskrit', 225, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-076', 'course-math', 'Tabel Kebenaran', 'SMA Kelas 11 • Matematika Diskrit', 'text', '# Tabel Kebenaran
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit*

![Ilustrasi Tabel Kebenaran](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/05_tabel_kebenaran.webp)

## Pengertian & Inti Materi
Tabel kebenaran mendaftar seluruh kombinasi kemungkinan tanpa ada yang terlewat.

## Rumus / Aturan Kunci
**`Jumlah baris tabel = 2ⁿ  (n = jumlah proposisi)`**

## Contoh Soal & Pembahasan
Untuk 3 proposisi (p, q, r), dibutuhkan 2³ = 8 baris.

> **Tips Cepat:** Tautologi = semua B; Kontradiksi = semua S.', 'Jumlah baris tabel = 2ⁿ  (n = jumlah proposisi)', 'Jumlah baris tabel = 2ⁿ  (n = jumlah proposisi)', 'Tabel kebenaran mendaftar seluruh kombinasi kemungkinan tanpa ada yang terlewat.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit* Tautologi = semua B; Kontradiksi = semua S.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/05_tabel_kebenaran.webp', 'SMA Kelas 11', 'Matematika Diskrit', 226, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-077', 'course-math', 'Himpunan & Operasinya', 'SMA Kelas 11 • Matematika Diskrit', 'text', '# Himpunan & Operasinya
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit*

![Ilustrasi Himpunan & Operasinya](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/06_himpunan.webp)

## Pengertian & Inti Materi
Himpunan adalah koleksi objek terdefinisi jelas yang menjadi fondasi struktur data set.

## Rumus / Aturan Kunci
**`A ∪ B (gabung)  |  A ∩ B (irisan)  |  Aᶜ (komplemen)`**

## Contoh Soal & Pembahasan
Jika A = {1,2,3} dan B = {2,3,4}, maka A ∩ B = {2,3}.

> **Tips Cepat:** Urutan dan duplikasi elemen dalam himpunan tidak berpengaruh.', 'A ∪ B (gabung)  |  A ∩ B (irisan)  |  Aᶜ (komplemen)', 'A ∪ B (gabung)  |  A ∩ B (irisan)  |  Aᶜ (komplemen)', 'Himpunan adalah koleksi objek terdefinisi jelas yang menjadi fondasi struktur data set.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit* Urutan dan duplikasi elemen dalam himpunan tidak berpengaruh.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/06_himpunan.webp', 'SMA Kelas 11', 'Matematika Diskrit', 227, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-078', 'course-math', 'Relasi & Sifat-Sifatnya', 'SMA Kelas 11 • Matematika Diskrit', 'text', '# Relasi & Sifat-Sifatnya
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit*

![Ilustrasi Relasi & Sifat-Sifatnya](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/07_relasi.webp)

## Pengertian & Inti Materi
Relasi memodelkan hubungan seperti ''lebih kecil dari'', ''teman dari'', atau tabel basis data relasional.

## Rumus / Aturan Kunci
**`R ⊆ A × B   |   Refleksif + Simetris + Transitif = Ekuivalensi`**

## Contoh Soal & Pembahasan
Relasi ''='' bersifat refleksif, simetris, sekaligus transitif.

> **Tips Cepat:** Relasi boleh memetakan satu anggota A ke lebih dari satu anggota B.', 'R ⊆ A × B   |   Refleksif + Simetris + Transitif = Ekuivalensi', 'R ⊆ A × B   |   Refleksif + Simetris + Transitif = Ekuivalensi', 'Relasi memodelkan hubungan seperti ''lebih kecil dari'', ''teman dari'', atau tabel basis data relasional.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit* Relasi boleh memetakan satu anggota A ke lebih dari satu anggota B.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/07_relasi.webp', 'SMA Kelas 11', 'Matematika Diskrit', 228, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-079', 'course-math', 'Fungsi sebagai Pemetaan', 'SMA Kelas 11 • Matematika Diskrit', 'text', '# Fungsi sebagai Pemetaan
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit*

![Ilustrasi Fungsi sebagai Pemetaan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/08_fungsi_sebagai_pemetaan.webp)

## Pengertian & Inti Materi
Fungsi bijektif memasangkan domain dan kodomain satu-satu sempurna sehingga selalu punya invers.

## Rumus / Aturan Kunci
**`Injektif (1-1) + Surjektif (onto) = Bijektif`**

## Contoh Soal & Pembahasan
Diagram di atas menunjukkan pemetaan bijektif: tiap elemen A ke tepat 1 elemen unik B.

> **Tips Cepat:** Setiap elemen domain WAJIB punya tepat satu panah keluar.', 'Injektif (1-1) + Surjektif (onto) = Bijektif', 'Injektif (1-1) + Surjektif (onto) = Bijektif', 'Fungsi bijektif memasangkan domain dan kodomain satu-satu sempurna sehingga selalu punya invers.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit* Setiap elemen domain WAJIB punya tepat satu panah keluar.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/08_fungsi_sebagai_pemetaan.webp', 'SMA Kelas 11', 'Matematika Diskrit', 229, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-080', 'course-math', 'Prinsip Inklusi-Eksklusi', 'SMA Kelas 11 • Matematika Diskrit', 'text', '# Prinsip Inklusi-Eksklusi
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit*

![Ilustrasi Prinsip Inklusi-Eksklusi](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/09_prinsip_inklusi_eksklusi.webp)

## Pengertian & Inti Materi
Prinsip ini mencegah kesalahan double-counting saat menjumlahkan himpunan yang saling tumpang tindih.

## Rumus / Aturan Kunci
**`Pola tanda selalu selang-seling: +, −, +, −, …`**

## Contoh Soal & Pembahasan
20 suka kopi, 15 suka teh, 7 suka keduanya → 20+15−7 = 28 orang.

> **Tips Cepat:** Setiap irisan yang dihitung dua kali harus dikurangi sekali.', 'Pola tanda selalu selang-seling: +, −, +, −, …', 'Pola tanda selalu selang-seling: +, −, +, −, …', 'Prinsip ini mencegah kesalahan double-counting saat menjumlahkan himpunan yang saling tumpang tindih.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit* Setiap irisan yang dihitung dua kali harus dikurangi sekali.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/09_prinsip_inklusi_eksklusi.webp', 'SMA Kelas 11', 'Matematika Diskrit', 230, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-081', 'course-math', 'Teori Graf Dasar', 'SMA Kelas 11 • Matematika Diskrit', 'text', '# Teori Graf Dasar
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit*

![Ilustrasi Teori Graf Dasar](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/10_teori_graf_dasar.webp)

## Pengertian & Inti Materi
Graf memodelkan jaringan kota, rute internet, pertemanan media sosial, hingga peta navigasi.

## Rumus / Aturan Kunci
**`∑ deg(v) = 2|E|   (Handshaking Lemma)`**

## Contoh Soal & Pembahasan
Pada graf di atas, ada 5 simpul dan 7 sisi sehingga total derajatnya 14.

> **Tips Cepat:** Jumlah semua derajat simpul di graf mana pun pasti genap!', '∑ deg(v) = 2|E|   (Handshaking Lemma)', '∑ deg(v) = 2|E|   (Handshaking Lemma)', 'Graf memodelkan jaringan kota, rute internet, pertemanan media sosial, hingga peta navigasi.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit* Jumlah semua derajat simpul di graf mana pun pasti genap!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/10_teori_graf_dasar.webp', 'SMA Kelas 11', 'Matematika Diskrit', 231, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma11-082', 'course-math', 'Kombinatorika Lanjutan', 'SMA Kelas 11 • Matematika Diskrit', 'text', '# Kombinatorika Lanjutan
> *SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit*

![Ilustrasi Kombinatorika Lanjutan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/11_kombinatorika_lanjutan.webp)

## Pengertian & Inti Materi
Kombinatorika lanjutan memecahkan masalah susunan melingkar, kata berhuruf ganda, dan distribusi objek identik.

## Rumus / Aturan Kunci
**`Siklis: (n−1)!   |   Berulang: C(n+r−1, r)`**

## Contoh Soal & Pembahasan
5 orang duduk mengelilingi meja bundar: (5−1)! = 4! = 24 cara.

> **Tips Cepat:** Gunakan permutasi jika urutan penting; kombinasi jika urutan tidak penting.', 'Siklis: (n−1)!   |   Berulang: C(n+r−1, r)', 'Siklis: (n−1)!   |   Berulang: C(n+r−1, r)', 'Kombinatorika lanjutan memecahkan masalah susunan melingkar, kata berhuruf ganda, dan distribusi objek identik.', '*SMA Kelas 11 (Matematika Tingkat Lanjut) • G Matematika Diskrit* Gunakan permutasi jika urutan penting; kombinasi jika urutan tidak penting.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_11_82_Topik/G_Matematika_Diskrit/11_kombinatorika_lanjutan.webp', 'SMA Kelas 11', 'Matematika Diskrit', 232, 35)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-001', 'course-math', 'Limit Fungsi Lanjutan', 'SMA Kelas 12 • Kalkulus', 'text', '# Limit Fungsi Lanjutan
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Limit Fungsi Lanjutan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/01_limit_fungsi_lanjutan.webp)

## Pengertian & Inti Materi
Limit lanjutan menganalisis perilaku ekstrem di sekitar titik diskontinu atau osilasi cepat.

## Rumus / Aturan Kunci
**`lim (x→c) f(x) = L  ⇔  Kiri = Kanan = L`**

## Contoh Soal & Pembahasan
Untuk −x ≤ x sin(1/x) ≤ x, keduanya → 0 sehingga limit tengahnya 0.

> **Tips Cepat:** Teorema apit ampuh untuk limit x·sin(1/x) saat x→0.', 'lim (x→c) f(x) = L  ⇔  Kiri = Kanan = L', 'lim (x→c) f(x) = L  ⇔  Kiri = Kanan = L', 'Limit lanjutan menganalisis perilaku ekstrem di sekitar titik diskontinu atau osilasi cepat.', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* Teorema apit ampuh untuk limit x·sin(1/x) saat x→0.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/01_limit_fungsi_lanjutan.webp', 'SMA Kelas 12', 'Kalkulus', 233, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-002', 'course-math', 'Limit Tak Hingga', 'SMA Kelas 12 • Kalkulus', 'text', '# Limit Tak Hingga
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Limit Tak Hingga](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/02_limit_tak_hingga.webp)

## Pengertian & Inti Materi
Limit menuju tak hingga menentukan asimtot datar grafik rasional dan kestabilan jangka panjang.

## Rumus / Aturan Kunci
**`lim (x→∞) (aₙxⁿ+…)/(bₘxᵐ+…) : bandingkan n & m`**

## Contoh Soal & Pembahasan
lim (x→∞) (3x²+2)/(x²+1) = 3/1 = 3.

> **Tips Cepat:** Bagi pembilang dan penyebut dengan pangkat tertinggi penyebut.', 'lim (x→∞) (aₙxⁿ+…)/(bₘxᵐ+…) : bandingkan n & m', 'lim (x→∞) (aₙxⁿ+…)/(bₘxᵐ+…) : bandingkan n & m', 'Limit menuju tak hingga menentukan asimtot datar grafik rasional dan kestabilan jangka panjang.', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* Bagi pembilang dan penyebut dengan pangkat tertinggi penyebut.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/02_limit_tak_hingga.webp', 'SMA Kelas 12', 'Kalkulus', 234, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-003', 'course-math', 'Limit Bentuk Tak Tentu', 'SMA Kelas 12 • Kalkulus', 'text', '# Limit Bentuk Tak Tentu
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Limit Bentuk Tak Tentu](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/03_limit_bentuk_tak_tentu.webp)

## Pengertian & Inti Materi
Aturan L''Hôpital mempermudah evaluasi limit rumit menggunakan turunan pembilang dan penyebut.

## Rumus / Aturan Kunci
**`lim f(x)/g(x) = lim f''(x)/g''(x)   (khusus 0/0 & ∞/∞)`**

## Contoh Soal & Pembahasan
lim (x→0) (eˣ−1)/x = lim eˣ/1 = e⁰ = 1.

> **Tips Cepat:** Jangan pernah pakai L''Hôpital sebelum memastikan bentuknya 0/0 atau ∞/∞!', 'lim f(x)/g(x) = lim f''(x)/g''(x)   (khusus 0/0 & ∞/∞)', 'lim f(x)/g(x) = lim f''(x)/g''(x)   (khusus 0/0 & ∞/∞)', 'Aturan L''Hôpital mempermudah evaluasi limit rumit menggunakan turunan pembilang dan penyebut.', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* Jangan pernah pakai L''Hôpital sebelum memastikan bentuknya 0/0 atau ∞/∞!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/03_limit_bentuk_tak_tentu.webp', 'SMA Kelas 12', 'Kalkulus', 235, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-004', 'course-math', 'Kekontinuan Fungsi', 'SMA Kelas 12 • Kalkulus', 'text', '# Kekontinuan Fungsi
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Kekontinuan Fungsi](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/04_kekontinuan_fungsi.webp)

## Pengertian & Inti Materi
Kekontinuan menjamin kurva tidak putus sehingga berbagai teorema kalkulus dapat diterapkan.

## Rumus / Aturan Kunci
**`Kontinu pada [a,b] → Berlaku Teorema Nilai Antara`**

## Contoh Soal & Pembahasan
f(x) = |x|/x mengalami diskontinuitas loncatan di x = 0.

> **Tips Cepat:** Jika kontinu & tanda f(a), f(b) berbeda, pasti ada akar di antaranya.', 'Kontinu pada [a,b] → Berlaku Teorema Nilai Antara', 'Kontinu pada [a,b] → Berlaku Teorema Nilai Antara', 'Kekontinuan menjamin kurva tidak putus sehingga berbagai teorema kalkulus dapat diterapkan.', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* Jika kontinu & tanda f(a), f(b) berbeda, pasti ada akar di antaranya.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/04_kekontinuan_fungsi.webp', 'SMA Kelas 12', 'Kalkulus', 236, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-005', 'course-math', 'Definisi Turunan', 'SMA Kelas 12 • Kalkulus', 'text', '# Definisi Turunan
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Definisi Turunan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/05_definisi_turunan.webp)

## Pengertian & Inti Materi
Definisi limit menjadi dasar untuk menurunkan semua rumus diferensial lainnya.

## Rumus / Aturan Kunci
**`f''(c) = lim (x→c) [f(x) − f(c)] / (x − c)`**

## Contoh Soal & Pembahasan
Dengan definisi limit, turunan f(x) = x² terbukti f''(x) = 2x.

> **Tips Cepat:** Fungsi yang terdiferensialkan pasti kontinu (kebalikannya belum tentu).', 'f''(c) = lim (x→c) [f(x) − f(c)] / (x − c)', 'f''(c) = lim (x→c) [f(x) − f(c)] / (x − c)', 'Definisi limit menjadi dasar untuk menurunkan semua rumus diferensial lainnya.', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* Fungsi yang terdiferensialkan pasti kontinu (kebalikannya belum tentu).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/05_definisi_turunan.webp', 'SMA Kelas 12', 'Kalkulus', 237, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-006', 'course-math', 'Aturan Rantai (Chain Rule)', 'SMA Kelas 12 • Kalkulus', 'text', '# Aturan Rantai (Chain Rule)
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Aturan Rantai (Chain Rule)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/06_aturan_rantai.webp)

## Pengertian & Inti Materi
Aturan rantai adalah alat terpenting untuk menurunkan fungsi berpangkat, akar, trig, dan eksponen majemuk.

## Rumus / Aturan Kunci
**`Turunkan LUAR (tetap isi dalam) × Turunkan DALAM`**

## Contoh Soal & Pembahasan
d/dx sin(x²) = cos(x²) · 2x.

> **Tips Cepat:** Ibarat mengupas bawang lapis demi lapis dari luar ke dalam.', 'Turunkan LUAR (tetap isi dalam) × Turunkan DALAM', 'Turunkan LUAR (tetap isi dalam) × Turunkan DALAM', 'Aturan rantai adalah alat terpenting untuk menurunkan fungsi berpangkat, akar, trig, dan eksponen majemuk.', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* Ibarat mengupas bawang lapis demi lapis dari luar ke dalam.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/06_aturan_rantai.webp', 'SMA Kelas 12', 'Kalkulus', 238, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-007', 'course-math', 'Turunan Fungsi Implisit', 'SMA Kelas 12 • Kalkulus', 'text', '# Turunan Fungsi Implisit
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Turunan Fungsi Implisit](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/07_turunan_fungsi_implisit.webp)

## Pengertian & Inti Materi
Persamaan seperti lingkaran x² + y² = r² diturunkan langsung tanpa perlu menulis y = ±√(r²−x²).

## Rumus / Aturan Kunci
**`Setiap menurunkan suku y, kalikan dengan dy/dx!`**

## Contoh Soal & Pembahasan
x² + y² = 6,25 → 2x + 2y(dy/dx) = 0 → dy/dx = −x/y.

> **Tips Cepat:** Kelompokkan semua suku berfaktor dy/dx di satu sisi lalu faktorkan.', 'Setiap menurunkan suku y, kalikan dengan dy/dx!', 'Setiap menurunkan suku y, kalikan dengan dy/dx!', 'Persamaan seperti lingkaran x² + y² = r² diturunkan langsung tanpa perlu menulis y = ±√(r²−x²).', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* Kelompokkan semua suku berfaktor dy/dx di satu sisi lalu faktorkan.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/07_turunan_fungsi_implisit.webp', 'SMA Kelas 12', 'Kalkulus', 239, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-008', 'course-math', 'Turunan Fungsi Eksponensial', 'SMA Kelas 12 • Kalkulus', 'text', '# Turunan Fungsi Eksponensial
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Turunan Fungsi Eksponensial](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/08_turunan_fungsi_eksponensial.webp)

## Pengertian & Inti Materi
Bilangan natural e ≈ 2,71828 adalah satu-satunya basis yang kemiringannya selalu sama dengan nilainya.

## Rumus / Aturan Kunci
**`(eˣ)'' = eˣ   |   (aˣ)'' = aˣ · ln(a)`**

## Contoh Soal & Pembahasan
Turunan dari e³ˣ adalah 3e³ˣ.

> **Tips Cepat:** Jangan lupa aturan rantai: (eᵘ)'' = eᵘ · u''.', '(eˣ)'' = eˣ   |   (aˣ)'' = aˣ · ln(a)', '(eˣ)'' = eˣ   |   (aˣ)'' = aˣ · ln(a)', 'Bilangan natural e ≈ 2,71828 adalah satu-satunya basis yang kemiringannya selalu sama dengan nilainya.', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* Jangan lupa aturan rantai: (eᵘ)'' = eᵘ · u''.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/08_turunan_fungsi_eksponensial.webp', 'SMA Kelas 12', 'Kalkulus', 240, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-009', 'course-math', 'Turunan Fungsi Logaritma', 'SMA Kelas 12 • Kalkulus', 'text', '# Turunan Fungsi Logaritma
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Turunan Fungsi Logaritma](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/09_turunan_fungsi_logaritma.webp)

## Pengertian & Inti Materi
Logaritma natural mengubah perkalian dan pangkat rumit menjadi penjumlahan sederhana sebelum diferensiasi.

## Rumus / Aturan Kunci
**`(ln u)'' = u'' / u`**

## Contoh Soal & Pembahasan
Turunan dari ln(x² + 1) adalah 2x / (x² + 1).

> **Tips Cepat:** Gunakan sifat logaritma (kali→tambah, pangkat→depan) sebelum menurunkan!', '(ln u)'' = u'' / u', '(ln u)'' = u'' / u', 'Logaritma natural mengubah perkalian dan pangkat rumit menjadi penjumlahan sederhana sebelum diferensiasi.', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* Gunakan sifat logaritma (kali→tambah, pangkat→depan) sebelum menurunkan!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/09_turunan_fungsi_logaritma.webp', 'SMA Kelas 12', 'Kalkulus', 241, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-010', 'course-math', 'Turunan Fungsi Trigonometri', 'SMA Kelas 12 • Kalkulus', 'text', '# Turunan Fungsi Trigonometri
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Turunan Fungsi Trigonometri](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/10_turunan_fungsi_trigonometri.webp)

## Pengertian & Inti Materi
Keenam turunan trigonometri dapat diturunkan dari aturan hasil bagi pada sin dan cos.

## Rumus / Aturan Kunci
**`Semua fungsi berawalan ''co-'' memiliki turunan NEGATIF (−)`**

## Contoh Soal & Pembahasan
d/dx [sec(2x)] = 2 sec(2x) tan(2x).

> **Tips Cepat:** Selalu pastikan sudut dalam radian sebelum menggunakan rumus ini.', 'Semua fungsi berawalan ''co-'' memiliki turunan NEGATIF (−)', 'Semua fungsi berawalan ''co-'' memiliki turunan NEGATIF (−)', 'Keenam turunan trigonometri dapat diturunkan dari aturan hasil bagi pada sin dan cos.', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* Selalu pastikan sudut dalam radian sebelum menggunakan rumus ini.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/10_turunan_fungsi_trigonometri.webp', 'SMA Kelas 12', 'Kalkulus', 242, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-011', 'course-math', 'Turunan Tingkat Tinggi', 'SMA Kelas 12 • Kalkulus', 'text', '# Turunan Tingkat Tinggi
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Turunan Tingkat Tinggi](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/11_turunan_tingkat_tinggi.webp)

## Pengertian & Inti Materi
Turunan kedua mengukur seberapa cepat kemiringan grafik sendiri berubah.

## Rumus / Aturan Kunci
**`f''''(x) = d²y/dx² = d/dx [f''(x)]`**

## Contoh Soal & Pembahasan
Jika f(x) = x⁴, maka f''(x) = 4x³, f''''(x) = 12x², f''''''(x) = 24x.

> **Tips Cepat:** Titik belok terjadi saat kecekungan berubah tanda (uji sekitar f''''=0).', 'f''''(x) = d²y/dx² = d/dx [f''(x)]', 'f''''(x) = d²y/dx² = d/dx [f''(x)]', 'Turunan kedua mengukur seberapa cepat kemiringan grafik sendiri berubah.', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* Titik belok terjadi saat kecekungan berubah tanda (uji sekitar f''''=0).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/11_turunan_tingkat_tinggi.webp', 'SMA Kelas 12', 'Kalkulus', 243, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-012', 'course-math', 'Maksimum dan Minimum', 'SMA Kelas 12 • Kalkulus', 'text', '# Maksimum dan Minimum
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Maksimum dan Minimum](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/12_maksimum_dan_minimum.webp)

## Pengertian & Inti Materi
Teorema Nilai Ekstrem menjamin fungsi kontinu pada [a,b] pasti punya nilai maks & min mutlak.

## Rumus / Aturan Kunci
**`Bandingkan nilai di titik kritis DAN kedua ujung interval!`**

## Contoh Soal & Pembahasan
Pada f(x) = x³ − 3x, maks lokal di x = −1 (y=2) dan min lokal di x = 1 (y=−2).

> **Tips Cepat:** Nilai maksimum global pada [a,b] bisa terjadi di titik ujung.', 'Bandingkan nilai di titik kritis DAN kedua ujung interval!', 'Bandingkan nilai di titik kritis DAN kedua ujung interval!', 'Teorema Nilai Ekstrem menjamin fungsi kontinu pada [a,b] pasti punya nilai maks & min mutlak.', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* Nilai maksimum global pada [a,b] bisa terjadi di titik ujung.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/12_maksimum_dan_minimum.webp', 'SMA Kelas 12', 'Kalkulus', 244, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-013', 'course-math', 'Optimasi Matematika', 'SMA Kelas 12 • Kalkulus', 'text', '# Optimasi Matematika
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Optimasi Matematika](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/13_optimasi_matematika.webp)

## Pengertian & Inti Materi
Optimasi adalah salah satu penerapan kalkulus paling berharga di teknik, ekonomi, dan sains.

## Rumus / Aturan Kunci
**`Identifikasi Kendala → Substitusi → f''(x) = 0 → Uji`**

## Contoh Soal & Pembahasan
Pagar 40 m tanpa 1 sisi (L=x(40−2x)) memberi luas maks 200 m² pada x=10 m.

> **Tips Cepat:** Jangan lupa jawab apa yang ditanya (ukuran atau nilainya).', 'Identifikasi Kendala → Substitusi → f''(x) = 0 → Uji', 'Identifikasi Kendala → Substitusi → f''(x) = 0 → Uji', 'Optimasi adalah salah satu penerapan kalkulus paling berharga di teknik, ekonomi, dan sains.', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* Jangan lupa jawab apa yang ditanya (ukuran atau nilainya).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/13_optimasi_matematika.webp', 'SMA Kelas 12', 'Kalkulus', 245, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-014', 'course-math', 'Analisis Grafik Fungsi', 'SMA Kelas 12 • Kalkulus', 'text', '# Analisis Grafik Fungsi
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Analisis Grafik Fungsi](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/14_analisis_grafik_fungsi.webp)

## Pengertian & Inti Materi
Dengan kalkulus, kita dapat menggambar sketsa kurva secara akurat tanpa menebak banyak titik.

## Rumus / Aturan Kunci
**`Naik: f''>0 | Turun: f''<0 | Cekung atas: f''''>0`**

## Contoh Soal & Pembahasan
f(x)=x³−3x naik pada (−∞,−1)∪(1,∞), turun pada (−1,1), titik belok di (0,0).

> **Tips Cepat:** Gabungkan domain, asimtot, titik kritis, dan titik belok.', 'Naik: f''>0 | Turun: f''<0 | Cekung atas: f''''>0', 'Naik: f''>0 | Turun: f''<0 | Cekung atas: f''''>0', 'Dengan kalkulus, kita dapat menggambar sketsa kurva secara akurat tanpa menebak banyak titik.', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* Gabungkan domain, asimtot, titik kritis, dan titik belok.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/14_analisis_grafik_fungsi.webp', 'SMA Kelas 12', 'Kalkulus', 246, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-015', 'course-math', 'Integral Tak Tentu', 'SMA Kelas 12 • Kalkulus', 'text', '# Integral Tak Tentu
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Integral Tak Tentu](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/15_integral_tak_tentu.webp)

## Pengertian & Inti Materi
Integral tak tentu mengembalikan fungsi turunan menjadi keluarga fungsi asalnya.

## Rumus / Aturan Kunci
**`∫ f(x) dx = F(x) + C   ⇔   F''(x) = f(x)`**

## Contoh Soal & Pembahasan
∫ 3x² dx = x³ + C.

> **Tips Cepat:** Jangan pernah lupa menulis ''+ C'' pada integral tak tentu!', '∫ f(x) dx = F(x) + C   ⇔   F''(x) = f(x)', '∫ f(x) dx = F(x) + C   ⇔   F''(x) = f(x)', 'Integral tak tentu mengembalikan fungsi turunan menjadi keluarga fungsi asalnya.', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* Jangan pernah lupa menulis ''+ C'' pada integral tak tentu!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/15_integral_tak_tentu.webp', 'SMA Kelas 12', 'Kalkulus', 247, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-016', 'course-math', 'Integral Tentu', 'SMA Kelas 12 • Kalkulus', 'text', '# Integral Tentu
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Integral Tentu](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/16_integral_tentu.webp)

## Pengertian & Inti Materi
Integral tentu dihitung dengan selisih nilai antiturunan di batas atas dan batas bawah.

## Rumus / Aturan Kunci
**`∫ₐᵇ f(x) dx = F(b) − F(a)`**

## Contoh Soal & Pembahasan
∫₀² 3x² dx = [x³]₀² = 8 − 0 = 8.

> **Tips Cepat:** Daerah di bawah sumbu-x bernilai negatif pada integral tentu.', '∫ₐᵇ f(x) dx = F(b) − F(a)', '∫ₐᵇ f(x) dx = F(b) − F(a)', 'Integral tentu dihitung dengan selisih nilai antiturunan di batas atas dan batas bawah.', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* Daerah di bawah sumbu-x bernilai negatif pada integral tentu.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/16_integral_tentu.webp', 'SMA Kelas 12', 'Kalkulus', 248, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-017', 'course-math', 'Aturan Substitusi (u-Sub)', 'SMA Kelas 12 • Kalkulus', 'text', '# Aturan Substitusi (u-Sub)
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Aturan Substitusi (u-Sub)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/17_aturan_substitusi.webp)

## Pengertian & Inti Materi
Substitusi berhasil ketika turunan dari fungsi dalam ikut muncul sebagai faktor di integrand.

## Rumus / Aturan Kunci
**`∫ f(g(x))·g''(x) dx = ∫ f(u) du`**

## Contoh Soal & Pembahasan
∫ 2x(x²+1)⁴ dx → u = x²+1 → ∫ u⁴ du = (x²+1)⁵/5 + C.

> **Tips Cepat:** Untuk integral tentu, ikut ubah batas a dan b ke batas variabel u!', '∫ f(g(x))·g''(x) dx = ∫ f(u) du', '∫ f(g(x))·g''(x) dx = ∫ f(u) du', 'Substitusi berhasil ketika turunan dari fungsi dalam ikut muncul sebagai faktor di integrand.', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* Untuk integral tentu, ikut ubah batas a dan b ke batas variabel u!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/17_aturan_substitusi.webp', 'SMA Kelas 12', 'Kalkulus', 249, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-018', 'course-math', 'Integrasi Parsial (Pengayaan)', 'SMA Kelas 12 • Kalkulus', 'text', '# Integrasi Parsial (Pengayaan)
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Integrasi Parsial (Pengayaan)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/18_integrasi_parsial.webp)

## Pengertian & Inti Materi
Integrasi parsial ampuh untuk perkalian dua fungsi berbeda jenis seperti x·eˣ atau x·sin(x).

## Rumus / Aturan Kunci
**`∫ u dv = uv − ∫ v du`**

## Contoh Soal & Pembahasan
∫ x eˣ dx = x eˣ − eˣ + C.

> **Tips Cepat:** Pilih u yang menjadi lebih sederhana saat diturunkan!', '∫ u dv = uv − ∫ v du', '∫ u dv = uv − ∫ v du', 'Integrasi parsial ampuh untuk perkalian dua fungsi berbeda jenis seperti x·eˣ atau x·sin(x).', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* Pilih u yang menjadi lebih sederhana saat diturunkan!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/18_integrasi_parsial.webp', 'SMA Kelas 12', 'Kalkulus', 250, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-019', 'course-math', 'Luas Daerah di Bawah Kurva', 'SMA Kelas 12 • Kalkulus', 'text', '# Luas Daerah di Bawah Kurva
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Luas Daerah di Bawah Kurva](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/19_luas_daerah_kurva.webp)

## Pengertian & Inti Materi
Integral tentu merangkum jumlah tak hingga persegi panjang sangat tipis di bawah kurva.

## Rumus / Aturan Kunci
**`Luas = ∫ₐᵇ (y_atas − y_bawah) dx`**

## Contoh Soal & Pembahasan
∫_{0,5}^{2,5} (½x² + 1) dx = [x³/6 + x]_{0,5}^{2,5} ≈ 4,58.

> **Tips Cepat:** Luas geometri selalu positif — pisah batas bila kurva memotong sumbu-x!', 'Luas = ∫ₐᵇ (y_atas − y_bawah) dx', 'Luas = ∫ₐᵇ (y_atas − y_bawah) dx', 'Integral tentu merangkum jumlah tak hingga persegi panjang sangat tipis di bawah kurva.', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* Luas geometri selalu positif — pisah batas bila kurva memotong sumbu-x!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/19_luas_daerah_kurva.webp', 'SMA Kelas 12', 'Kalkulus', 251, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-020', 'course-math', 'Volume Benda Putar (Pengayaan)', 'SMA Kelas 12 • Kalkulus', 'text', '# Volume Benda Putar (Pengayaan)
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Volume Benda Putar (Pengayaan)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/20_volume_benda_putar.webp)

## Pengertian & Inti Materi
Memutar grafik 2D mengelilingi sumbu-x atau y membentuk objek 3D yang volumenya dihitung lewat integral.

## Rumus / Aturan Kunci
**`Cakram: V = π ∫ₐᵇ [f(x)]² dx`**

## Contoh Soal & Pembahasan
y = √x pada [0, 3] diputar terhadap sumbu-x → V = π∫₀³ x dx = 4,5π.

> **Tips Cepat:** Metode cincin: π ∫ (R_luar² − r_dalam²) dx.', 'Cakram: V = π ∫ₐᵇ [f(x)]² dx', 'Cakram: V = π ∫ₐᵇ [f(x)]² dx', 'Memutar grafik 2D mengelilingi sumbu-x atau y membentuk objek 3D yang volumenya dihitung lewat integral.', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* Metode cincin: π ∫ (R_luar² − r_dalam²) dx.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/20_volume_benda_putar.webp', 'SMA Kelas 12', 'Kalkulus', 252, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-021', 'course-math', 'Teorema Dasar Kalkulus', 'SMA Kelas 12 • Kalkulus', 'text', '# Teorema Dasar Kalkulus
> *SMA Kelas 12 (Persiapan Universitas) • A Kalkulus*

![Ilustrasi Teorema Dasar Kalkulus](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/21_teorema_dasar_kalkulus.webp)

## Pengertian & Inti Materi
Teorema Dasar Kalkulus menyatukan dua cabang besar kalkulus menjadi satu kerangka utuh.

## Rumus / Aturan Kunci
**`Diferensiasi dan Integrasi adalah dua operasi saling INVERS`**

## Contoh Soal & Pembahasan
d/dx ∫₁ˣ sin(t²) dt = sin(x²).

> **Tips Cepat:** TDK mengubah masalah penjumlahan Riemann yang rumit menjadi cukup cari antiturunan.', 'Diferensiasi dan Integrasi adalah dua operasi saling INVERS', 'Diferensiasi dan Integrasi adalah dua operasi saling INVERS', 'Teorema Dasar Kalkulus menyatukan dua cabang besar kalkulus menjadi satu kerangka utuh.', '*SMA Kelas 12 (Persiapan Universitas) • A Kalkulus* TDK mengubah masalah penjumlahan Riemann yang rumit menjadi cukup cari antiturunan.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/A_Kalkulus/21_teorema_dasar_kalkulus.webp', 'SMA Kelas 12', 'Kalkulus', 253, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-022', 'course-math', 'Matriks Tingkat Lanjut', 'SMA Kelas 12 • Aljabar Linear', 'text', '# Matriks Tingkat Lanjut
> *SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear*

![Ilustrasi Matriks Tingkat Lanjut](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/01_matriks_tingkat_lanjut.webp)

## Pengertian & Inti Materi
Matriks tingkat lanjut mengklasifikasikan struktur khusus yang sangat efisien dalam komputasi.

## Rumus / Aturan Kunci
**`(AB)ᵀ = Bᵀ Aᵀ   |   tr(A) = Σ aᵢᵢ`**

## Contoh Soal & Pembahasan
Matriks rotasi adalah contoh matriks ortogonal (AᵀA = I).

> **Tips Cepat:** Urutan matriks selalu berbalik saat ditranspose atau diinvers.', '(AB)ᵀ = Bᵀ Aᵀ   |   tr(A) = Σ aᵢᵢ', '(AB)ᵀ = Bᵀ Aᵀ   |   tr(A) = Σ aᵢᵢ', 'Matriks tingkat lanjut mengklasifikasikan struktur khusus yang sangat efisien dalam komputasi.', '*SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear* Urutan matriks selalu berbalik saat ditranspose atau diinvers.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/01_matriks_tingkat_lanjut.webp', 'SMA Kelas 12', 'Aljabar Linear', 254, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-023', 'course-math', 'Determinan Lanjutan', 'SMA Kelas 12 • Aljabar Linear', 'text', '# Determinan Lanjutan
> *SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear*

![Ilustrasi Determinan Lanjutan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/02_determinan.webp)

## Pengertian & Inti Materi
Determinan adalah pengukur skala volume transformasi dan syarat keterbalikan matriks.

## Rumus / Aturan Kunci
**`det(AB) = det(A)·det(B)   |   det(Aᵀ) = det(A)`**

## Contoh Soal & Pembahasan
det(kA) = kⁿ det(A) untuk matriks berukuran n×n.

> **Tips Cepat:** Untuk matriks segitiga, determinannya cukup hasil kali diagonal utama!', 'det(AB) = det(A)·det(B)   |   det(Aᵀ) = det(A)', 'det(AB) = det(A)·det(B)   |   det(Aᵀ) = det(A)', 'Determinan adalah pengukur skala volume transformasi dan syarat keterbalikan matriks.', '*SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear* Untuk matriks segitiga, determinannya cukup hasil kali diagonal utama!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/02_determinan.webp', 'SMA Kelas 12', 'Aljabar Linear', 255, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-024', 'course-math', 'Invers Matriks', 'SMA Kelas 12 • Aljabar Linear', 'text', '# Invers Matriks
> *SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear*

![Ilustrasi Invers Matriks](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/03_invers_matriks.webp)

## Pengertian & Inti Materi
Matriks singular (det = 0) mereduksi dimensi ruang sehingga tidak dapat dibalik.

## Rumus / Aturan Kunci
**`A · A⁻¹ = A⁻¹ · A = I`**

## Contoh Soal & Pembahasan
Invers 3×3 lebih cepat dicari lewat OBE [A | I] dibanding menghitung 9 kofaktor.

> **Tips Cepat:** Cek jawaban dengan mengalikan A dan A⁻¹ — harus menghasilkan I!', 'A · A⁻¹ = A⁻¹ · A = I', 'A · A⁻¹ = A⁻¹ · A = I', 'Matriks singular (det = 0) mereduksi dimensi ruang sehingga tidak dapat dibalik.', '*SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear* Cek jawaban dengan mengalikan A dan A⁻¹ — harus menghasilkan I!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/03_invers_matriks.webp', 'SMA Kelas 12', 'Aljabar Linear', 256, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-025', 'course-math', 'Sistem Persamaan Linear (SPL)', 'SMA Kelas 12 • Aljabar Linear', 'text', '# Sistem Persamaan Linear (SPL)
> *SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear*

![Ilustrasi Sistem Persamaan Linear (SPL)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/04_sistem_persamaan_linear.webp)

## Pengertian & Inti Materi
Setiap SPL dapat ditulis ringkas sebagai Ax = b dan dianalisis lewat peringkat (rank) matriks.

## Rumus / Aturan Kunci
**`Bentuk Matriks Augmented: [A | b]`**

## Contoh Soal & Pembahasan
Jika det(A) ≠ 0, SPL persegi Ax = b pasti memiliki tepat satu solusi.

> **Tips Cepat:** Satu saja baris kontradiksi [0 … 0 | angka] berarti tidak ada solusi.', 'Bentuk Matriks Augmented: [A | b]', 'Bentuk Matriks Augmented: [A | b]', 'Setiap SPL dapat ditulis ringkas sebagai Ax = b dan dianalisis lewat peringkat (rank) matriks.', '*SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear* Satu saja baris kontradiksi [0 … 0 | angka] berarti tidak ada solusi.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/04_sistem_persamaan_linear.webp', 'SMA Kelas 12', 'Aljabar Linear', 257, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-026', 'course-math', 'Eliminasi Gauss', 'SMA Kelas 12 • Aljabar Linear', 'text', '# Eliminasi Gauss
> *SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear*

![Ilustrasi Eliminasi Gauss](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/05_eliminasi_gauss.webp)

## Pengertian & Inti Materi
Eliminasi Gauss adalah metode standar penyelesaian SPL besar di dunia teknik dan komputer.

## Rumus / Aturan Kunci
**`[A | b]  —OBE→  Matriks Segitiga Atas  →  Substitusi Mundur`**

## Contoh Soal & Pembahasan
Dari baris terbawah langsung didapat nilai z, lalu substitusi ke atas untuk y dan x.

> **Tips Cepat:** Jadikan elemen diagonal pertama (pivot) = 1 untuk mempermudah hitungan.', '[A | b]  —OBE→  Matriks Segitiga Atas  →  Substitusi Mundur', '[A | b]  —OBE→  Matriks Segitiga Atas  →  Substitusi Mundur', 'Eliminasi Gauss adalah metode standar penyelesaian SPL besar di dunia teknik dan komputer.', '*SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear* Jadikan elemen diagonal pertama (pivot) = 1 untuk mempermudah hitungan.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/05_eliminasi_gauss.webp', 'SMA Kelas 12', 'Aljabar Linear', 258, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-027', 'course-math', 'Eliminasi Gauss-Jordan', 'SMA Kelas 12 • Aljabar Linear', 'text', '# Eliminasi Gauss-Jordan
> *SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear*

![Ilustrasi Eliminasi Gauss-Jordan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/06_eliminasi_gauss_jordan.webp)

## Pengertian & Inti Materi
Gauss-Jordan membawa matriks koefisien tepat ke matriks identitas sehingga jawaban langsung terlihat.

## Rumus / Aturan Kunci
**`[A | b]  —OBE→  [I | x]`**

## Contoh Soal & Pembahasan
Juga dipakai langsung untuk mencari invers matriks via [A | I] → [I | A⁻¹].

> **Tips Cepat:** Hasil solusi langsung terbaca di kolom paling kanan.', '[A | b]  —OBE→  [I | x]', '[A | b]  —OBE→  [I | x]', 'Gauss-Jordan membawa matriks koefisien tepat ke matriks identitas sehingga jawaban langsung terlihat.', '*SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear* Hasil solusi langsung terbaca di kolom paling kanan.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/06_eliminasi_gauss_jordan.webp', 'SMA Kelas 12', 'Aljabar Linear', 259, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-028', 'course-math', 'Vektor Ruang Tiga Dimensi', 'SMA Kelas 12 • Aljabar Linear', 'text', '# Vektor Ruang Tiga Dimensi
> *SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear*

![Ilustrasi Vektor Ruang Tiga Dimensi](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/07_vektor_ruang_3d.webp)

## Pengertian & Inti Materi
Vektor di ℝ³ menjadi bahasa utama fisika ruang, robotika, dan pemodelan 3D.

## Rumus / Aturan Kunci
**`u = xi + yj + zk`**

## Contoh Soal & Pembahasan
Untuk u = (2, −1, 2), |u| = √(4+1+4) = 3 sehingga û = (2/3, −1/3, 2/3).

> **Tips Cepat:** i, j, k adalah basis ortonormal sumbu X, Y, dan Z.', 'u = xi + yj + zk', 'u = xi + yj + zk', 'Vektor di ℝ³ menjadi bahasa utama fisika ruang, robotika, dan pemodelan 3D.', '*SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear* i, j, k adalah basis ortonormal sumbu X, Y, dan Z.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/07_vektor_ruang_3d.webp', 'SMA Kelas 12', 'Aljabar Linear', 260, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-029', 'course-math', 'Dot Product (Perkalian Titik)', 'SMA Kelas 12 • Aljabar Linear', 'text', '# Dot Product (Perkalian Titik)
> *SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear*

![Ilustrasi Dot Product (Perkalian Titik)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/08_dot_product.webp)

## Pengertian & Inti Materi
Dot product menghasilkan skalar yang mengukur kesejajaran dua vektor.

## Rumus / Aturan Kunci
**`u · v = u₁v₁ + u₂v₂ + u₃v₃ = |u||v| cos θ`**

## Contoh Soal & Pembahasan
(1, 2, −2) · (2, 1, 2) = 2 + 2 − 4 = 0 (tegak lurus!).

> **Tips Cepat:** Jika u · v = 0 → tegak lurus; jika > 0 → sudut lancip; < 0 → tumpul.', 'u · v = u₁v₁ + u₂v₂ + u₃v₃ = |u||v| cos θ', 'u · v = u₁v₁ + u₂v₂ + u₃v₃ = |u||v| cos θ', 'Dot product menghasilkan skalar yang mengukur kesejajaran dua vektor.', '*SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear* Jika u · v = 0 → tegak lurus; jika > 0 → sudut lancip; < 0 → tumpul.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/08_dot_product.webp', 'SMA Kelas 12', 'Aljabar Linear', 261, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-030', 'course-math', 'Cross Product (Perkalian Silang)', 'SMA Kelas 12 • Aljabar Linear', 'text', '# Cross Product (Perkalian Silang)
> *SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear*

![Ilustrasi Cross Product (Perkalian Silang)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/09_cross_product.webp)

## Pengertian & Inti Materi
Arah vektor hasil u × v mengikuti kaidah tangan kanan dan tegak lurus terhadap u maupun v.

## Rumus / Aturan Kunci
**`|u × v| = |u||v| sin θ  (luas jajargenjang)`**

## Contoh Soal & Pembahasan
i × j = k,  j × k = i,  k × i = j.

> **Tips Cepat:** Cross product HANYA ada di 3D dan bersifat anti-komutatif: u×v = −(v×u).', '|u × v| = |u||v| sin θ  (luas jajargenjang)', '|u × v| = |u||v| sin θ  (luas jajargenjang)', 'Arah vektor hasil u × v mengikuti kaidah tangan kanan dan tegak lurus terhadap u maupun v.', '*SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear* Cross product HANYA ada di 3D dan bersifat anti-komutatif: u×v = −(v×u).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/09_cross_product.webp', 'SMA Kelas 12', 'Aljabar Linear', 262, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-031', 'course-math', 'Kombinasi Linear & Rentang (Span)', 'SMA Kelas 12 • Aljabar Linear', 'text', '# Kombinasi Linear & Rentang (Span)
> *SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear*

![Ilustrasi Kombinasi Linear & Rentang (Span)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/10_kombinasi_linear.webp)

## Pengertian & Inti Materi
Kombinasi linear dan kebebasan linear menentukan apakah sebuah himpunan vektor cukup menjadi basis.

## Rumus / Aturan Kunci
**`Span{v₁, …, vₖ} = himpunan semua kombinasi linearnya`**

## Contoh Soal & Pembahasan
Setiap (x, y) di ℝ² adalah kombinasi linear x(1,0) + y(0,1).

> **Tips Cepat:** Dua vektor tak sejajar di ℝ² sudah cukup merentang seluruh bidang ℝ²!', 'Span{v₁, …, vₖ} = himpunan semua kombinasi linearnya', 'Span{v₁, …, vₖ} = himpunan semua kombinasi linearnya', 'Kombinasi linear dan kebebasan linear menentukan apakah sebuah himpunan vektor cukup menjadi basis.', '*SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear* Dua vektor tak sejajar di ℝ² sudah cukup merentang seluruh bidang ℝ²!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/10_kombinasi_linear.webp', 'SMA Kelas 12', 'Aljabar Linear', 263, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-032', 'course-math', 'Ruang Vektor (Pengayaan)', 'SMA Kelas 12 • Aljabar Linear', 'text', '# Ruang Vektor (Pengayaan)
> *SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear*

![Ilustrasi Ruang Vektor (Pengayaan)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/11_ruang_vektor.webp)

## Pengertian & Inti Materi
Konsep ruang vektor menggeneralisasi vektor panah ke polinomial, matriks, dan fungsi.

## Rumus / Aturan Kunci
**`dim(ℝⁿ) = n   |   Jumlah vektor basis selalu sama`**

## Contoh Soal & Pembahasan
Polinomial berderajat ≤ 2 memiliki basis {1, x, x²} sehingga berdimensi 3.

> **Tips Cepat:** Cek dulu apakah vektor nol (0) ada di dalam himpunan!', 'dim(ℝⁿ) = n   |   Jumlah vektor basis selalu sama', 'dim(ℝⁿ) = n   |   Jumlah vektor basis selalu sama', 'Konsep ruang vektor menggeneralisasi vektor panah ke polinomial, matriks, dan fungsi.', '*SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear* Cek dulu apakah vektor nol (0) ada di dalam himpunan!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/11_ruang_vektor.webp', 'SMA Kelas 12', 'Aljabar Linear', 264, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-033', 'course-math', 'Eigenvalue & Eigenvector (Pengayaan)', 'SMA Kelas 12 • Aljabar Linear', 'text', '# Eigenvalue & Eigenvector (Pengayaan)
> *SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear*

![Ilustrasi Eigenvalue & Eigenvector (Pengayaan)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/12_eigenvalue_eigenvector.webp)

## Pengertian & Inti Materi
Eigenvalue dan eigenvector menjadi inti algoritma PCA, PageRank Google, hingga mekanika kuantum.

## Rumus / Aturan Kunci
**`det(A − λI) = 0   ⇒   Av = λv`**

## Contoh Soal & Pembahasan
Untuk matriks diagonal [[3,0],[0,5]], nilai eigennya langsung 3 dan 5.

> **Tips Cepat:** Jumlah semua eigenvalue = trace(A); hasil kalinya = det(A)!', 'det(A − λI) = 0   ⇒   Av = λv', 'det(A − λI) = 0   ⇒   Av = λv', 'Eigenvalue dan eigenvector menjadi inti algoritma PCA, PageRank Google, hingga mekanika kuantum.', '*SMA Kelas 12 (Persiapan Universitas) • B Aljabar Linear* Jumlah semua eigenvalue = trace(A); hasil kalinya = det(A)!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/B_Aljabar_Linear/12_eigenvalue_eigenvector.webp', 'SMA Kelas 12', 'Aljabar Linear', 265, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-034', 'course-math', 'Geometri Analitik', 'SMA Kelas 12 • Geometri Lanjutan', 'text', '# Geometri Analitik
> *SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan*

![Ilustrasi Geometri Analitik](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/01_geometri_analitik.webp)

## Pengertian & Inti Materi
Geometri analitik memungkinkan komputer mengolah bentuk, batas tabrakan, dan lintasan.

## Rumus / Aturan Kunci
**`Setiap titik (x, y) di kurva memenuhi persamaannya`**

## Contoh Soal & Pembahasan
Perpotongan garis dan lingkaran diselesaikan dengan substitusi membentuk persamaan kuadrat.

> **Tips Cepat:** Ubah masalah geometri rumit ke sistem koordinat paling sederhana (pusat 0,0).', 'Setiap titik (x, y) di kurva memenuhi persamaannya', 'Setiap titik (x, y) di kurva memenuhi persamaannya', 'Geometri analitik memungkinkan komputer mengolah bentuk, batas tabrakan, dan lintasan.', '*SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan* Ubah masalah geometri rumit ke sistem koordinat paling sederhana (pusat 0,0).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/01_geometri_analitik.webp', 'SMA Kelas 12', 'Geometri Lanjutan', 266, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-035', 'course-math', 'Lingkaran Lanjutan', 'SMA Kelas 12 • Geometri Lanjutan', 'text', '# Lingkaran Lanjutan
> *SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan*

![Ilustrasi Lingkaran Lanjutan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/02_lingkaran.webp)

## Pengertian & Inti Materi
Menganalisis hubungan dua lingkaran sangat berguna dalam pemodelan radar dan jangkauan sinyal.

## Rumus / Aturan Kunci
**`D = b² − 4ac   (uji diskriminan substitusi)`**

## Contoh Soal & Pembahasan
Titik (x₁, y₁) di dalam lingkaran jika (x₁−a)²+(y₁−b)² < r².

> **Tips Cepat:** Bandingkan jarak pusat ke garis (d) dengan r — jauh lebih cepat dari D!', 'D = b² − 4ac   (uji diskriminan substitusi)', 'D = b² − 4ac   (uji diskriminan substitusi)', 'Menganalisis hubungan dua lingkaran sangat berguna dalam pemodelan radar dan jangkauan sinyal.', '*SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan* Bandingkan jarak pusat ke garis (d) dengan r — jauh lebih cepat dari D!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/02_lingkaran.webp', 'SMA Kelas 12', 'Geometri Lanjutan', 267, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-036', 'course-math', 'Parabola & Garis Singgung', 'SMA Kelas 12 • Geometri Lanjutan', 'text', '# Parabola & Garis Singgung
> *SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan*

![Ilustrasi Parabola & Garis Singgung](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/03_parabola.webp)

## Pengertian & Inti Materi
Menggeser pusat puncak ke (h, k) memudahkan analisis lintasan proyektil yang tidak mulai dari (0,0).

## Rumus / Aturan Kunci
**`y = mx + p/m   (gradien m pada y² = 4px)`**

## Contoh Soal & Pembahasan
Panjang latus rectum y² = 12x adalah 12 (p = 3).

> **Tips Cepat:** Fokus selalu berada di dalam lengkungan parabola sejauh |p| dari puncak.', 'y = mx + p/m   (gradien m pada y² = 4px)', 'y = mx + p/m   (gradien m pada y² = 4px)', 'Menggeser pusat puncak ke (h, k) memudahkan analisis lintasan proyektil yang tidak mulai dari (0,0).', '*SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan* Fokus selalu berada di dalam lengkungan parabola sejauh |p| dari puncak.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/03_parabola.webp', 'SMA Kelas 12', 'Geometri Lanjutan', 268, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-037', 'course-math', 'Elips & Eksentrisitas', 'SMA Kelas 12 • Geometri Lanjutan', 'text', '# Elips & Eksentrisitas
> *SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan*

![Ilustrasi Elips & Eksentrisitas](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/04_elips.webp)

## Pengertian & Inti Materi
Hukum Kepler menyatakan orbit planet berbentuk elips dengan matahari di salah satu fokusnya.

## Rumus / Aturan Kunci
**`Sumbu mayor = 2a   |   Sumbu minor = 2b   |   e = c/a`**

## Contoh Soal & Pembahasan
Jika a = 5 dan c = 4, maka e = 4/5 = 0,8.

> **Tips Cepat:** Makin dekat e ke 0, makin mirip lingkaran; makin dekat ke 1, makin lonjong.', 'Sumbu mayor = 2a   |   Sumbu minor = 2b   |   e = c/a', 'Sumbu mayor = 2a   |   Sumbu minor = 2b   |   e = c/a', 'Hukum Kepler menyatakan orbit planet berbentuk elips dengan matahari di salah satu fokusnya.', '*SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan* Makin dekat e ke 0, makin mirip lingkaran; makin dekat ke 1, makin lonjong.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/04_elips.webp', 'SMA Kelas 12', 'Geometri Lanjutan', 269, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-038', 'course-math', 'Hiperbola Lanjutan', 'SMA Kelas 12 • Geometri Lanjutan', 'text', '# Hiperbola Lanjutan
> *SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan*

![Ilustrasi Hiperbola Lanjutan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/05_hiperbola.webp)

## Pengertian & Inti Materi
Hiperbola dipakai dalam sistem navigasi radio dan cermin teleskop Cassegrain.

## Rumus / Aturan Kunci
**`Suku positif menentukan ke arah mana cabang hiperbola terbuka!`**

## Contoh Soal & Pembahasan
Untuk x²/16 − y²/9 = 1: a=4, b=3, c=5, sehingga e = 5/4 = 1,25.

> **Tips Cepat:** Jika suku x² positif → buka kiri/kanan; jika y² positif → buka atas/bawah.', 'Suku positif menentukan ke arah mana cabang hiperbola terbuka!', 'Suku positif menentukan ke arah mana cabang hiperbola terbuka!', 'Hiperbola dipakai dalam sistem navigasi radio dan cermin teleskop Cassegrain.', '*SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan* Jika suku x² positif → buka kiri/kanan; jika y² positif → buka atas/bawah.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/05_hiperbola.webp', 'SMA Kelas 12', 'Geometri Lanjutan', 270, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-039', 'course-math', 'Koordinat Polar (r, θ)', 'SMA Kelas 12 • Geometri Lanjutan', 'text', '# Koordinat Polar (r, θ)
> *SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan*

![Ilustrasi Koordinat Polar (r, θ)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/06_koordinat_polar.webp)

## Pengertian & Inti Materi
Koordinat polar membuat persamaan lingkaran, spiral, dan kurva bunga jadi jauh lebih sederhana.

## Rumus / Aturan Kunci
**`x = r cos θ   |   y = r sin θ   |   r² = x² + y²`**

## Contoh Soal & Pembahasan
Kurva r = 2 cos(3θ) membentuk 3 kelopak mawar simetris.

> **Tips Cepat:** Untuk r = a cos(nθ): n ganjil punya n kelopak; n genap punya 2n kelopak.', 'x = r cos θ   |   y = r sin θ   |   r² = x² + y²', 'x = r cos θ   |   y = r sin θ   |   r² = x² + y²', 'Koordinat polar membuat persamaan lingkaran, spiral, dan kurva bunga jadi jauh lebih sederhana.', '*SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan* Untuk r = a cos(nθ): n ganjil punya n kelopak; n genap punya 2n kelopak.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/06_koordinat_polar.webp', 'SMA Kelas 12', 'Geometri Lanjutan', 271, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-040', 'course-math', 'Geometri Ruang (Dimensi Tiga)', 'SMA Kelas 12 • Geometri Lanjutan', 'text', '# Geometri Ruang (Dimensi Tiga)
> *SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan*

![Ilustrasi Geometri Ruang (Dimensi Tiga)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/07_geometri_ruang.webp)

## Pengertian & Inti Materi
Geometri ruang melatih visualisasi spasial untuk arsitektur, desain produk, dan mekanika.

## Rumus / Aturan Kunci
**`Diagonal bidang = s√2   |   Diagonal ruang = s√3`**

## Contoh Soal & Pembahasan
Kubus rusuk 6 cm memiliki diagonal ruang 6√3 cm.

> **Tips Cepat:** Selalu tarik segitiga siku-siku pembantu untuk menghitung jarak di kubus.', 'Diagonal bidang = s√2   |   Diagonal ruang = s√3', 'Diagonal bidang = s√2   |   Diagonal ruang = s√3', 'Geometri ruang melatih visualisasi spasial untuk arsitektur, desain produk, dan mekanika.', '*SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan* Selalu tarik segitiga siku-siku pembantu untuk menghitung jarak di kubus.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/07_geometri_ruang.webp', 'SMA Kelas 12', 'Geometri Lanjutan', 272, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-041', 'course-math', 'Vektor Ruang & Persamaan Garis', 'SMA Kelas 12 • Geometri Lanjutan', 'text', '# Vektor Ruang & Persamaan Garis
> *SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan*

![Ilustrasi Vektor Ruang & Persamaan Garis](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/08_vektor_ruang.webp)

## Pengertian & Inti Materi
Persamaan garis di ruang membutuhkan satu titik lewati dan satu vektor penunjuk arah.

## Rumus / Aturan Kunci
**`Garis di ℝ³ = titik awal (r₀) + t · vektor arah (v)`**

## Contoh Soal & Pembahasan
Garis melalui (1,0,2) searah (2,3,−1): x=1+2t, y=3t, z=2−t.

> **Tips Cepat:** Tidak ada bentuk tunggal y = mx + c di ruang 3D!', 'Garis di ℝ³ = titik awal (r₀) + t · vektor arah (v)', 'Garis di ℝ³ = titik awal (r₀) + t · vektor arah (v)', 'Persamaan garis di ruang membutuhkan satu titik lewati dan satu vektor penunjuk arah.', '*SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan* Tidak ada bentuk tunggal y = mx + c di ruang 3D!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/08_vektor_ruang.webp', 'SMA Kelas 12', 'Geometri Lanjutan', 273, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-042', 'course-math', 'Jarak Titik dan Bidang', 'SMA Kelas 12 • Geometri Lanjutan', 'text', '# Jarak Titik dan Bidang
> *SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan*

![Ilustrasi Jarak Titik dan Bidang](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/09_jarak_titik_dan_bidang.webp)

## Pengertian & Inti Materi
Perluasan langsung dari rumus jarak titik ke garis di 2D ke dalam ruang 3D.

## Rumus / Aturan Kunci
**`d = |Ax₁+By₁+Cz₁+D| / √(A²+B²+C²)`**

## Contoh Soal & Pembahasan
Jarak (0,0,0) ke 2x + y − 2z − 9 = 0 adalah |−9|/√(4+1+4) = 3.

> **Tips Cepat:** Pastikan koefisien (A, B, C) kedua bidang sejajar sudah dibuat sama.', 'd = |Ax₁+By₁+Cz₁+D| / √(A²+B²+C²)', 'd = |Ax₁+By₁+Cz₁+D| / √(A²+B²+C²)', 'Perluasan langsung dari rumus jarak titik ke garis di 2D ke dalam ruang 3D.', '*SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan* Pastikan koefisien (A, B, C) kedua bidang sejajar sudah dibuat sama.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/09_jarak_titik_dan_bidang.webp', 'SMA Kelas 12', 'Geometri Lanjutan', 274, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-043', 'course-math', 'Persamaan Bidang Datar', 'SMA Kelas 12 • Geometri Lanjutan', 'text', '# Persamaan Bidang Datar
> *SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan*

![Ilustrasi Persamaan Bidang Datar](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/10_persamaan_bidang.webp)

## Pengertian & Inti Materi
Sebuah bidang di ℝ³ ditentukan secara unik oleh satu titik padanya dan arah tegak lurusnya (normal).

## Rumus / Aturan Kunci
**`A(x − x₀) + B(y − y₀) + C(z − z₀) = 0`**

## Contoh Soal & Pembahasan
Normal n = (1, 1, 2) melalui (1, 1, 2) → x + y + 2z = 6.

> **Tips Cepat:** Koefisien (A, B, C) langsung menunjukkan vektor normal yang tegak lurus bidang.', 'A(x − x₀) + B(y − y₀) + C(z − z₀) = 0', 'A(x − x₀) + B(y − y₀) + C(z − z₀) = 0', 'Sebuah bidang di ℝ³ ditentukan secara unik oleh satu titik padanya dan arah tegak lurusnya (normal).', '*SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan* Koefisien (A, B, C) langsung menunjukkan vektor normal yang tegak lurus bidang.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/10_persamaan_bidang.webp', 'SMA Kelas 12', 'Geometri Lanjutan', 275, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-044', 'course-math', 'Transformasi Koordinat', 'SMA Kelas 12 • Geometri Lanjutan', 'text', '# Transformasi Koordinat
> *SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan*

![Ilustrasi Transformasi Koordinat](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/11_transformasi_koordinat.webp)

## Pengertian & Inti Materi
Mengubah sudut pandang koordinat membuat persamaan irisan kerucut miring jadi bentuk baku sederhana.

## Rumus / Aturan Kunci
**`Memutar sumbu menghilangkan suku campuran Bxy!`**

## Contoh Soal & Pembahasan
Kurva xy = 1 menjadi hiperbola baku setelah sumbu diputar 45°.

> **Tips Cepat:** Rotasi sumbu menjaga bentuk, panjang, dan luas objek tetap utuh.', 'Memutar sumbu menghilangkan suku campuran Bxy!', 'Memutar sumbu menghilangkan suku campuran Bxy!', 'Mengubah sudut pandang koordinat membuat persamaan irisan kerucut miring jadi bentuk baku sederhana.', '*SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan* Rotasi sumbu menjaga bentuk, panjang, dan luas objek tetap utuh.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/11_transformasi_koordinat.webp', 'SMA Kelas 12', 'Geometri Lanjutan', 276, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-045', 'course-math', 'Geometri Non-Euclidean (Pengayaan)', 'SMA Kelas 12 • Geometri Lanjutan', 'text', '# Geometri Non-Euclidean (Pengayaan)
> *SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan*

![Ilustrasi Geometri Non-Euclidean (Pengayaan)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/12_geometri_non_euclidean.webp)

## Pengertian & Inti Materi
Geometri non-Euclidean dipakai dalam navigasi bumi bulat dan teori relativitas umum Einstein.

## Rumus / Aturan Kunci
**`Pada ruang melengkung, postulat ke-5 Euclid tidak berlaku!`**

## Contoh Soal & Pembahasan
Segitiga dari kutub utara ke dua titik di khatulistiwa (selisih 90°) punya jumlah sudut 270°.

> **Tips Cepat:** Jalur terpendek pesawat antar benua di globe adalah lingkaran besar, bukan garis lurus peta.', 'Pada ruang melengkung, postulat ke-5 Euclid tidak berlaku!', 'Pada ruang melengkung, postulat ke-5 Euclid tidak berlaku!', 'Geometri non-Euclidean dipakai dalam navigasi bumi bulat dan teori relativitas umum Einstein.', '*SMA Kelas 12 (Persiapan Universitas) • C Geometri Lanjutan* Jalur terpendek pesawat antar benua di globe adalah lingkaran besar, bukan garis lurus peta.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/C_Geometri_Lanjutan/12_geometri_non_euclidean.webp', 'SMA Kelas 12', 'Geometri Lanjutan', 277, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-046', 'course-math', 'Identitas Trigonometri Kompleks', 'SMA Kelas 12 • Trigonometri Lanjutan', 'text', '# Identitas Trigonometri Kompleks
> *SMA Kelas 12 (Persiapan Universitas) • D Trigonometri Lanjutan*

![Ilustrasi Identitas Trigonometri Kompleks](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/D_Trigonometri_Lanjutan/01_identitas_trigonometri_kompleks.webp)

## Pengertian & Inti Materi
Identitas kompleks mengubah operasi perkalian trigonometri menjadi bentuk jumlahan yang lebih mudah diproses.

## Rumus / Aturan Kunci
**`Ubah perkalian gelombang menjadi penjumlahan untuk modulasi sinyal!`**

## Contoh Soal & Pembahasan
2 sin 75° cos 15° = sin 90° + sin 60° = 1 + √3/2.

> **Tips Cepat:** Sering dipakai pada fisika interferensi gelombang dan integral trig.', 'Ubah perkalian gelombang menjadi penjumlahan untuk modulasi sinyal!', 'Ubah perkalian gelombang menjadi penjumlahan untuk modulasi sinyal!', 'Identitas kompleks mengubah operasi perkalian trigonometri menjadi bentuk jumlahan yang lebih mudah diproses.', '*SMA Kelas 12 (Persiapan Universitas) • D Trigonometri Lanjutan* Sering dipakai pada fisika interferensi gelombang dan integral trig.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/D_Trigonometri_Lanjutan/01_identitas_trigonometri_kompleks.webp', 'SMA Kelas 12', 'Trigonometri Lanjutan', 278, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-047', 'course-math', 'Persamaan Trigonometri Lanjutan', 'SMA Kelas 12 • Trigonometri Lanjutan', 'text', '# Persamaan Trigonometri Lanjutan
> *SMA Kelas 12 (Persiapan Universitas) • D Trigonometri Lanjutan*

![Ilustrasi Persamaan Trigonometri Lanjutan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/D_Trigonometri_Lanjutan/02_persamaan_trigonometri_lanjutan.webp)

## Pengertian & Inti Materi
Persamaan a cos x + b sin x = c memiliki batas nilai maksimum R = √(a² + b²).

## Rumus / Aturan Kunci
**`Solusi ada jika dan hanya jika |c| ≤ √(a² + b²)`**

## Contoh Soal & Pembahasan
cos x + sin x = √2 cos(x − 45°), nilai maksimumnya √2.

> **Tips Cepat:** Selalu buang akar u yang bernilai < −1 atau > 1!', 'Solusi ada jika dan hanya jika |c| ≤ √(a² + b²)', 'Solusi ada jika dan hanya jika |c| ≤ √(a² + b²)', 'Persamaan a cos x + b sin x = c memiliki batas nilai maksimum R = √(a² + b²).', '*SMA Kelas 12 (Persiapan Universitas) • D Trigonometri Lanjutan* Selalu buang akar u yang bernilai < −1 atau > 1!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/D_Trigonometri_Lanjutan/02_persamaan_trigonometri_lanjutan.webp', 'SMA Kelas 12', 'Trigonometri Lanjutan', 279, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-048', 'course-math', 'Fungsi Invers Trigonometri', 'SMA Kelas 12 • Trigonometri Lanjutan', 'text', '# Fungsi Invers Trigonometri
> *SMA Kelas 12 (Persiapan Universitas) • D Trigonometri Lanjutan*

![Ilustrasi Fungsi Invers Trigonometri](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/D_Trigonometri_Lanjutan/03_fungsi_invers_trigonometri.webp)

## Pengertian & Inti Materi
Invers trigonometri vital dalam menghitung sudut dari segitiga dan menyelesaikan integral akar kuadrat.

## Rumus / Aturan Kunci
**`Turunan: (arcsin x)'' = 1/√(1−x²)  |  (arctan x)'' = 1/(1+x²)`**

## Contoh Soal & Pembahasan
arctan(1) = π/4 (45°) dan arccos(−1/2) = 2π/3 (120°).

> **Tips Cepat:** Perhatikan batas range utama agar nilai sudut tidak tertukar kuadran.', 'Turunan: (arcsin x)'' = 1/√(1−x²)  |  (arctan x)'' = 1/(1+x²)', 'Turunan: (arcsin x)'' = 1/√(1−x²)  |  (arctan x)'' = 1/(1+x²)', 'Invers trigonometri vital dalam menghitung sudut dari segitiga dan menyelesaikan integral akar kuadrat.', '*SMA Kelas 12 (Persiapan Universitas) • D Trigonometri Lanjutan* Perhatikan batas range utama agar nilai sudut tidak tertukar kuadran.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/D_Trigonometri_Lanjutan/03_fungsi_invers_trigonometri.webp', 'SMA Kelas 12', 'Trigonometri Lanjutan', 280, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-049', 'course-math', 'Grafik Trigonometri Lanjutan', 'SMA Kelas 12 • Trigonometri Lanjutan', 'text', '# Grafik Trigonometri Lanjutan
> *SMA Kelas 12 (Persiapan Universitas) • D Trigonometri Lanjutan*

![Ilustrasi Grafik Trigonometri Lanjutan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/D_Trigonometri_Lanjutan/04_grafik_trigonometri_lanjutan.webp)

## Pengertian & Inti Materi
Menguasai parameter A, B, C, D memungkinkan kita memodelkan pasang surut air laut dan arus AC.

## Rumus / Aturan Kunci
**`Pergeseran fase = C   |   Garis tengah = D`**

## Contoh Soal & Pembahasan
y = 3 sin(2(x − π/4)) + 1 memiliki amplitudo 3, periode π, garis tengah y = 1.

> **Tips Cepat:** Faktorkan B keluar dulu sebelum membaca pergeseran fase C!', 'Pergeseran fase = C   |   Garis tengah = D', 'Pergeseran fase = C   |   Garis tengah = D', 'Menguasai parameter A, B, C, D memungkinkan kita memodelkan pasang surut air laut dan arus AC.', '*SMA Kelas 12 (Persiapan Universitas) • D Trigonometri Lanjutan* Faktorkan B keluar dulu sebelum membaca pergeseran fase C!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/D_Trigonometri_Lanjutan/04_grafik_trigonometri_lanjutan.webp', 'SMA Kelas 12', 'Trigonometri Lanjutan', 281, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-050', 'course-math', 'Hukum Sinus & Cosinus (Kasus Ambigu)', 'SMA Kelas 12 • Trigonometri Lanjutan', 'text', '# Hukum Sinus & Cosinus (Kasus Ambigu)
> *SMA Kelas 12 (Persiapan Universitas) • D Trigonometri Lanjutan*

![Ilustrasi Hukum Sinus & Cosinus (Kasus Ambigu)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/D_Trigonometri_Lanjutan/05_hukum_sinus_cosinus_lanjutan.webp)

## Pengertian & Inti Materi
Dalam kasus dua sisi dan satu sudut tak diapit (SSA), geometri segitiga tidak selalu tunggal.

## Rumus / Aturan Kunci
**`Gunakan sin B = (b sin A) / a lalu periksa jumlah sudut < 180°`**

## Contoh Soal & Pembahasan
Jika b=10, A=30°, h=5, dan a=7 (5 < 7 < 10), terbentuk dua segitiga berbeda.

> **Tips Cepat:** Selalu uji apakah sudut B₂ = 180°−B₁ masih menyisakan ruang untuk C.', 'Gunakan sin B = (b sin A) / a lalu periksa jumlah sudut < 180°', 'Gunakan sin B = (b sin A) / a lalu periksa jumlah sudut < 180°', 'Dalam kasus dua sisi dan satu sudut tak diapit (SSA), geometri segitiga tidak selalu tunggal.', '*SMA Kelas 12 (Persiapan Universitas) • D Trigonometri Lanjutan* Selalu uji apakah sudut B₂ = 180°−B₁ masih menyisakan ruang untuk C.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/D_Trigonometri_Lanjutan/05_hukum_sinus_cosinus_lanjutan.webp', 'SMA Kelas 12', 'Trigonometri Lanjutan', 282, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-051', 'course-math', 'Bentuk Polar Bilangan Kompleks', 'SMA Kelas 12 • Trigonometri Lanjutan', 'text', '# Bentuk Polar Bilangan Kompleks
> *SMA Kelas 12 (Persiapan Universitas) • D Trigonometri Lanjutan*

![Ilustrasi Bentuk Polar Bilangan Kompleks](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/D_Trigonometri_Lanjutan/06_bentuk_polar_kompleks.webp)

## Pengertian & Inti Materi
Bentuk polar mengubah pemangkatan dan pengakaran bilangan kompleks jadi hitungan super cepat.

## Rumus / Aturan Kunci
**`z = r(cos θ + i sin θ)   |   zⁿ = rⁿ(cos nθ + i sin nθ)`**

## Contoh Soal & Pembahasan
z = 3 + 2i memiliki modulus r = √13 dan argumen θ = arctan(2/3).

> **Tips Cepat:** Mengalikan kompleks cukup kali modulus dan tambah sudutnya!', 'z = r(cos θ + i sin θ)   |   zⁿ = rⁿ(cos nθ + i sin nθ)', 'z = r(cos θ + i sin θ)   |   zⁿ = rⁿ(cos nθ + i sin nθ)', 'Bentuk polar mengubah pemangkatan dan pengakaran bilangan kompleks jadi hitungan super cepat.', '*SMA Kelas 12 (Persiapan Universitas) • D Trigonometri Lanjutan* Mengalikan kompleks cukup kali modulus dan tambah sudutnya!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/D_Trigonometri_Lanjutan/06_bentuk_polar_kompleks.webp', 'SMA Kelas 12', 'Trigonometri Lanjutan', 283, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-052', 'course-math', 'Bentuk Euler (Pengayaan)', 'SMA Kelas 12 • Trigonometri Lanjutan', 'text', '# Bentuk Euler (Pengayaan)
> *SMA Kelas 12 (Persiapan Universitas) • D Trigonometri Lanjutan*

![Ilustrasi Bentuk Euler (Pengayaan)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/D_Trigonometri_Lanjutan/07_bilangan_kompleks_euler.webp)

## Pengertian & Inti Materi
Salah satu persamaan terindah dalam matematika karena menjembatani lima konstanta fundamental.

## Rumus / Aturan Kunci
**`e^(iθ) = cos θ + i sin θ   ⇒   e^(iπ) + 1 = 0`**

## Contoh Soal & Pembahasan
Untuk θ = π/2: e^(iπ/2) = cos(π/2) + i sin(π/2) = i.

> **Tips Cepat:** Bentuk Euler mengubah perkalian dan turunan sinyal listrik jadi aljabar eksponen biasa.', 'e^(iθ) = cos θ + i sin θ   ⇒   e^(iπ) + 1 = 0', 'e^(iθ) = cos θ + i sin θ   ⇒   e^(iπ) + 1 = 0', 'Salah satu persamaan terindah dalam matematika karena menjembatani lima konstanta fundamental.', '*SMA Kelas 12 (Persiapan Universitas) • D Trigonometri Lanjutan* Bentuk Euler mengubah perkalian dan turunan sinyal listrik jadi aljabar eksponen biasa.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/D_Trigonometri_Lanjutan/07_bilangan_kompleks_euler.webp', 'SMA Kelas 12', 'Trigonometri Lanjutan', 284, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-053', 'course-math', 'Distribusi Normal & Skor Z', 'SMA Kelas 12 • Statistika Lanjutan', 'text', '# Distribusi Normal & Skor Z
> *SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan*

![Ilustrasi Distribusi Normal & Skor Z](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/01_distribusi_normal.webp)

## Pengertian & Inti Materi
Skor Z mengukur berapa banyak simpangan baku jarak suatu data dari rata-rata populasi.

## Rumus / Aturan Kunci
**`P(a < X < b) = Φ((b−μ)/σ) − Φ((a−μ)/σ)`**

## Contoh Soal & Pembahasan
X = 85 dengan μ = 70, σ = 10 → Z = +1,5.

> **Tips Cepat:** Selalu sketsa kurva lonceng dan arsir daerah yang ditanya agar tidak keliru arah.', 'P(a < X < b) = Φ((b−μ)/σ) − Φ((a−μ)/σ)', 'P(a < X < b) = Φ((b−μ)/σ) − Φ((a−μ)/σ)', 'Skor Z mengukur berapa banyak simpangan baku jarak suatu data dari rata-rata populasi.', '*SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan* Selalu sketsa kurva lonceng dan arsir daerah yang ditanya agar tidak keliru arah.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/01_distribusi_normal.webp', 'SMA Kelas 12', 'Statistika Lanjutan', 285, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-054', 'course-math', 'Distribusi Binomial Lanjutan', 'SMA Kelas 12 • Statistika Lanjutan', 'text', '# Distribusi Binomial Lanjutan
> *SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan*

![Ilustrasi Distribusi Binomial Lanjutan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/02_distribusi_binomial.webp)

## Pengertian & Inti Materi
Uji kelayakan np ≥ 10 dan nq ≥ 10 memastikan bentuk histogram binomial sudah simetris.

## Rumus / Aturan Kunci
**`P(X = k) = C(n,k) pᵏ (1−p)ⁿ⁻ᵏ`**

## Contoh Soal & Pembahasan
n=400, p=0,5 → μ=200, σ=√(400·0,25)=10.

> **Tips Cepat:** Saat n sangat besar, aproksimasi normal menghemat waktu hitung faktorial raksasa.', 'P(X = k) = C(n,k) pᵏ (1−p)ⁿ⁻ᵏ', 'P(X = k) = C(n,k) pᵏ (1−p)ⁿ⁻ᵏ', 'Uji kelayakan np ≥ 10 dan nq ≥ 10 memastikan bentuk histogram binomial sudah simetris.', '*SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan* Saat n sangat besar, aproksimasi normal menghemat waktu hitung faktorial raksasa.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/02_distribusi_binomial.webp', 'SMA Kelas 12', 'Statistika Lanjutan', 286, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-055', 'course-math', 'Distribusi Poisson (Pengayaan)', 'SMA Kelas 12 • Statistika Lanjutan', 'text', '# Distribusi Poisson (Pengayaan)
> *SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan*

![Ilustrasi Distribusi Poisson (Pengayaan)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/03_distribusi_poisson.webp)

## Pengertian & Inti Materi
Poisson memodelkan antrean pelanggan, jumlah panggilan call center per menit, atau cacat produksi.

## Rumus / Aturan Kunci
**`P(X = k) = (e⁻^λ · λᵏ) / k!   |   μ = σ² = λ`**

## Contoh Soal & Pembahasan
Rata-rata 3 kejadian/jam (λ=3): peluang tepat 2 kejadian = e⁻³·9/2 ≈ 0,224.

> **Tips Cepat:** Menariknya, pada distribusi Poisson nilai rata-rata sama persis dengan variansnya!', 'P(X = k) = (e⁻^λ · λᵏ) / k!   |   μ = σ² = λ', 'P(X = k) = (e⁻^λ · λᵏ) / k!   |   μ = σ² = λ', 'Poisson memodelkan antrean pelanggan, jumlah panggilan call center per menit, atau cacat produksi.', '*SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan* Menariknya, pada distribusi Poisson nilai rata-rata sama persis dengan variansnya!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/03_distribusi_poisson.webp', 'SMA Kelas 12', 'Statistika Lanjutan', 287, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-056', 'course-math', 'Distribusi Sampling', 'SMA Kelas 12 • Statistika Lanjutan', 'text', '# Distribusi Sampling
> *SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan*

![Ilustrasi Distribusi Sampling](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/04_sampling_distribution.webp)

## Pengertian & Inti Materi
CLT adalah fondasi utama statistika inferensial karena menjamin perilaku rata-rata sampel.

## Rumus / Aturan Kunci
**`SE = σ / √n`**

## Contoh Soal & Pembahasan
Jika σ = 20 dan n = 100, maka Standard Error = 20/10 = 2.

> **Tips Cepat:** Memperbesar sampel 4 kali lipat akan memperkecil simpangan baku x̄ menjadi setengahnya.', 'SE = σ / √n', 'SE = σ / √n', 'CLT adalah fondasi utama statistika inferensial karena menjamin perilaku rata-rata sampel.', '*SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan* Memperbesar sampel 4 kali lipat akan memperkecil simpangan baku x̄ menjadi setengahnya.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/04_sampling_distribution.webp', 'SMA Kelas 12', 'Statistika Lanjutan', 288, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-057', 'course-math', 'Estimasi Parameter', 'SMA Kelas 12 • Statistika Lanjutan', 'text', '# Estimasi Parameter
> *SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan*

![Ilustrasi Estimasi Parameter](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/05_estimasi_parameter.webp)

## Pengertian & Inti Materi
Statistik sampel digunakan untuk menaksir parameter populasi yang tidak mungkin disensus seluruhnya.

## Rumus / Aturan Kunci
**`s² = [ Σ(xᵢ − x̄)² ] / (n − 1)`**

## Contoh Soal & Pembahasan
Rata-rata tinggi dari 50 sampel siswa adalah estimasi titik bagi rata-rata seluruh sekolah.

> **Tips Cepat:** Pembagi (n − 1) disebut koreksi Bessel agar s² tidak bias terhadap σ²!', 's² = [ Σ(xᵢ − x̄)² ] / (n − 1)', 's² = [ Σ(xᵢ − x̄)² ] / (n − 1)', 'Statistik sampel digunakan untuk menaksir parameter populasi yang tidak mungkin disensus seluruhnya.', '*SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan* Pembagi (n − 1) disebut koreksi Bessel agar s² tidak bias terhadap σ²!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/05_estimasi_parameter.webp', 'SMA Kelas 12', 'Statistika Lanjutan', 289, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-058', 'course-math', 'Interval Kepercayaan (CI)', 'SMA Kelas 12 • Statistika Lanjutan', 'text', '# Interval Kepercayaan (CI)
> *SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan*

![Ilustrasi Interval Kepercayaan (CI)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/06_interval_kepercayaan.webp)

## Pengertian & Inti Materi
Interval kepercayaan memberi tahu seberapa pasti estimasi kita berada di sekitar nilai populasi asli.

## Rumus / Aturan Kunci
**`CI = x̄ ± z* · (σ / √n)   |   95%: z* = 1,96`**

## Contoh Soal & Pembahasan
x̄ = 70, SE = 2, CI 95% → 70 ± 3,92 = [66,08 ; 73,92].

> **Tips Cepat:** Makin tinggi tingkat kepercayaan (95%→99%), makin lebar rentang intervalnya!', 'CI = x̄ ± z* · (σ / √n)   |   95%: z* = 1,96', 'CI = x̄ ± z* · (σ / √n)   |   95%: z* = 1,96', 'Interval kepercayaan memberi tahu seberapa pasti estimasi kita berada di sekitar nilai populasi asli.', '*SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan* Makin tinggi tingkat kepercayaan (95%→99%), makin lebar rentang intervalnya!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/06_interval_kepercayaan.webp', 'SMA Kelas 12', 'Statistika Lanjutan', 290, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-059', 'course-math', 'Pengujian Hipotesis', 'SMA Kelas 12 • Statistika Lanjutan', 'text', '# Pengujian Hipotesis
> *SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan*

![Ilustrasi Pengujian Hipotesis](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/07_pengujian_hipotesis.webp)

## Pengertian & Inti Materi
Uji hipotesis memakai bukti data sampel untuk menilai apakah klaim awal layak dipertahankan.

## Rumus / Aturan Kunci
**`H₀ selalu memuat tanda sama dengan (=, ≤, atau ≥)`**

## Contoh Soal & Pembahasan
Dengan α = 0,05, hasil p-value = 0,02 membuat kita menolak H₀.

> **Tips Cepat:** Gagal menolak H₀ bukan berarti ''membuktikan H₀ 100% benar''!', 'H₀ selalu memuat tanda sama dengan (=, ≤, atau ≥)', 'H₀ selalu memuat tanda sama dengan (=, ≤, atau ≥)', 'Uji hipotesis memakai bukti data sampel untuk menilai apakah klaim awal layak dipertahankan.', '*SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan* Gagal menolak H₀ bukan berarti ''membuktikan H₀ 100% benar''!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/07_pengujian_hipotesis.webp', 'SMA Kelas 12', 'Statistika Lanjutan', 291, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-060', 'course-math', 'Uji-t (Student''s t-test)', 'SMA Kelas 12 • Statistika Lanjutan', 'text', '# Uji-t (Student''s t-test)
> *SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan*

![Ilustrasi Uji-t (Student''s t-test)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/08_uji_t.webp)

## Pengertian & Inti Materi
Uji-t membandingkan rata-rata sampel terhadap acuan atau membandingkan dua kelompok sampel.

## Rumus / Aturan Kunci
**`t = (x̄ − μ₀) / (s / √n)   |   df = n − 1`**

## Contoh Soal & Pembahasan
Untuk n = 16, derajat bebasnya df = 15.

> **Tips Cepat:** Saat n semakin besar, distribusi t semakin mendekati distribusi Normal baku Z.', 't = (x̄ − μ₀) / (s / √n)   |   df = n − 1', 't = (x̄ − μ₀) / (s / √n)   |   df = n − 1', 'Uji-t membandingkan rata-rata sampel terhadap acuan atau membandingkan dua kelompok sampel.', '*SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan* Saat n semakin besar, distribusi t semakin mendekati distribusi Normal baku Z.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/08_uji_t.webp', 'SMA Kelas 12', 'Statistika Lanjutan', 292, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-061', 'course-math', 'Uji Chi-Square (χ²)', 'SMA Kelas 12 • Statistika Lanjutan', 'text', '# Uji Chi-Square (χ²)
> *SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan*

![Ilustrasi Uji Chi-Square (χ²)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/09_uji_chi_square.webp)

## Pengertian & Inti Materi
Chi-square membandingkan frekuensi yang diamati (O) terhadap frekuensi harapan (E).

## Rumus / Aturan Kunci
**`χ² = Σ [ (O − E)² / E ]`**

## Contoh Soal & Pembahasan
Jika nilai χ² hitung > 9,49 (df=4, α=0,05), maka H₀ ditolak.

> **Tips Cepat:** Hanya dipakai untuk frekuensi hitungan (bukan persentase!).', 'χ² = Σ [ (O − E)² / E ]', 'χ² = Σ [ (O − E)² / E ]', 'Chi-square membandingkan frekuensi yang diamati (O) terhadap frekuensi harapan (E).', '*SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan* Hanya dipakai untuk frekuensi hitungan (bukan persentase!).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/09_uji_chi_square.webp', 'SMA Kelas 12', 'Statistika Lanjutan', 293, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-062', 'course-math', 'Regresi Linear & R²', 'SMA Kelas 12 • Statistika Lanjutan', 'text', '# Regresi Linear & R²
> *SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan*

![Ilustrasi Regresi Linear & R²](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/10_regresi_linear.webp)

## Pengertian & Inti Materi
Regresi meminimalkan jumlah kuadrat residual untuk menemukan garis prediksi paling akurat.

## Rumus / Aturan Kunci
**`b = Σ(x−x̄)(y−ȳ) / Σ(x−x̄)²`**

## Contoh Soal & Pembahasan
Nilai R² = 0,81 berarti 81% variasi y dapat dijelaskan secara linear oleh x.

> **Tips Cepat:** Hindari ekstrapolasi jauh di luar rentang data x observasi!', 'b = Σ(x−x̄)(y−ȳ) / Σ(x−x̄)²', 'b = Σ(x−x̄)(y−ȳ) / Σ(x−x̄)²', 'Regresi meminimalkan jumlah kuadrat residual untuk menemukan garis prediksi paling akurat.', '*SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan* Hindari ekstrapolasi jauh di luar rentang data x observasi!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/10_regresi_linear.webp', 'SMA Kelas 12', 'Statistika Lanjutan', 294, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-063', 'course-math', 'Korelasi Pearson (r)', 'SMA Kelas 12 • Statistika Lanjutan', 'text', '# Korelasi Pearson (r)
> *SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan*

![Ilustrasi Korelasi Pearson (r)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/11_korelasi.webp)

## Pengertian & Inti Materi
Korelasi Pearson peka terhadap pencilan (outlier) yang bisa mendongkrak atau merusak nilai r.

## Rumus / Aturan Kunci
**`R² = r²  (pada regresi linear sederhana)`**

## Contoh Soal & Pembahasan
Jika r = −0,9, kedua variabel punya hubungan linear negatif sangat kuat.

> **Tips Cepat:** Selalu plot diagram pencar dulu sebelum mempercayai angka r.', 'R² = r²  (pada regresi linear sederhana)', 'R² = r²  (pada regresi linear sederhana)', 'Korelasi Pearson peka terhadap pencilan (outlier) yang bisa mendongkrak atau merusak nilai r.', '*SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan* Selalu plot diagram pencar dulu sebelum mempercayai angka r.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/11_korelasi.webp', 'SMA Kelas 12', 'Statistika Lanjutan', 295, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-064', 'course-math', 'Analisis Varians (ANOVA) (Pengayaan)', 'SMA Kelas 12 • Statistika Lanjutan', 'text', '# Analisis Varians (ANOVA) (Pengayaan)
> *SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan*

![Ilustrasi Analisis Varians (ANOVA) (Pengayaan)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/12_anova.webp)

## Pengertian & Inti Materi
ANOVA menguji apakah perbedaan antar rata-rata kelompok lebih besar daripada variasi acak internal.

## Rumus / Aturan Kunci
**`H₀: μ₁ = μ₂ = … = μₖ   |   Uji F satu arah kanan`**

## Contoh Soal & Pembahasan
Cocok membandingkan efektivitas 3 metode belajar berbeda sekaligus.

> **Tips Cepat:** Jika F signifikan, lanjutkan uji post-hoc (mis. Tukey) untuk melihat pasangan mana yang beda.', 'H₀: μ₁ = μ₂ = … = μₖ   |   Uji F satu arah kanan', 'H₀: μ₁ = μ₂ = … = μₖ   |   Uji F satu arah kanan', 'ANOVA menguji apakah perbedaan antar rata-rata kelompok lebih besar daripada variasi acak internal.', '*SMA Kelas 12 (Persiapan Universitas) • E Statistika Lanjutan* Jika F signifikan, lanjutkan uji post-hoc (mis. Tukey) untuk melihat pasangan mana yang beda.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/E_Statistika_Lanjutan/12_anova.webp', 'SMA Kelas 12', 'Statistika Lanjutan', 296, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-065', 'course-math', 'Logika Proposisional', 'SMA Kelas 12 • Matematika Diskrit dan Logika', 'text', '# Logika Proposisional
> *SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika*

![Ilustrasi Logika Proposisional](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/01_logika_proposisional.webp)

## Pengertian & Inti Materi
Logika proposisional memanipulasi nilai kebenaran secara simbolis layaknya aljabar angka.

## Rumus / Aturan Kunci
**`p → q ≡ ~p ∨ q ≡ ~q → ~p`**

## Contoh Soal & Pembahasan
Negasi dari ''hujan DAN dingin'' adalah ''tidak hujan ATAU tidak dingin''.

> **Tips Cepat:** Hafal De Morgan — dipakai terus di pembuktian, set, dan if-statement kode!', 'p → q ≡ ~p ∨ q ≡ ~q → ~p', 'p → q ≡ ~p ∨ q ≡ ~q → ~p', 'Logika proposisional memanipulasi nilai kebenaran secara simbolis layaknya aljabar angka.', '*SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika* Hafal De Morgan — dipakai terus di pembuktian, set, dan if-statement kode!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/01_logika_proposisional.webp', 'SMA Kelas 12', 'Matematika Diskrit dan Logika', 297, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-066', 'course-math', 'Logika Predikat & Kuantor', 'SMA Kelas 12 • Matematika Diskrit dan Logika', 'text', '# Logika Predikat & Kuantor
> *SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika*

![Ilustrasi Logika Predikat & Kuantor](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/02_logika_predikat.webp)

## Pengertian & Inti Materi
Logika predikat memperluas proposisi agar mampu menyatakan sifat objek dan himpunan.

## Rumus / Aturan Kunci
**`Negasi selalu menukar ∀ ↔ ∃ lalu menegasikan predikat!`**

## Contoh Soal & Pembahasan
Negasi ''semua siswa lulus'' adalah ''ada siswa yang tidak lulus''.

> **Tips Cepat:** Satu contoh penyangkal (counterexample) sudah cukup meruntuhkan klaim ∀!', 'Negasi selalu menukar ∀ ↔ ∃ lalu menegasikan predikat!', 'Negasi selalu menukar ∀ ↔ ∃ lalu menegasikan predikat!', 'Logika predikat memperluas proposisi agar mampu menyatakan sifat objek dan himpunan.', '*SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika* Satu contoh penyangkal (counterexample) sudah cukup meruntuhkan klaim ∀!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/02_logika_predikat.webp', 'SMA Kelas 12', 'Matematika Diskrit dan Logika', 298, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-067', 'course-math', 'Pembuktian Matematika', 'SMA Kelas 12 • Matematika Diskrit dan Logika', 'text', '# Pembuktian Matematika
> *SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika*

![Ilustrasi Pembuktian Matematika](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/03_pembuktian_matematika.webp)

## Pengertian & Inti Materi
Pembuktian memberikan kepastian logis mutlak yang tidak bisa dicapai oleh percobaan contoh saja.

## Rumus / Aturan Kunci
**`Pilih kontradiksi untuk membuktikan ''tak hingga'' atau ''irasional''!`**

## Contoh Soal & Pembahasan
Irasionalitas √2 dibuktikan secara klasik lewat metode kontradiksi.

> **Tips Cepat:** Gunakan contoh penyangkal jika diminta membuktikan pernyataan SALAH.', 'Pilih kontradiksi untuk membuktikan ''tak hingga'' atau ''irasional''!', 'Pilih kontradiksi untuk membuktikan ''tak hingga'' atau ''irasional''!', 'Pembuktian memberikan kepastian logis mutlak yang tidak bisa dicapai oleh percobaan contoh saja.', '*SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika* Gunakan contoh penyangkal jika diminta membuktikan pernyataan SALAH.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/03_pembuktian_matematika.webp', 'SMA Kelas 12', 'Matematika Diskrit dan Logika', 299, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-068', 'course-math', 'Induksi Matematika', 'SMA Kelas 12 • Matematika Diskrit dan Logika', 'text', '# Induksi Matematika
> *SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika*

![Ilustrasi Induksi Matematika](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/04_induksi_matematika.webp)

## Pengertian & Inti Materi
Induksi matematika membuktikan tak hingga banyak kasus hanya dengan dua langkah terstruktur.

## Rumus / Aturan Kunci
**`P(1) ∧ [P(k) → P(k+1)]  ⇒  ∀n ≥ 1, P(n)`**

## Contoh Soal & Pembahasan
1 + 2 + … + n = n(n+1)/2 terbukti valid untuk semua n ≥ 1.

> **Tips Cepat:** Jangan lupa selalu gunakan hipotesis P(k) saat menjabarkan P(k+1).', 'P(1) ∧ [P(k) → P(k+1)]  ⇒  ∀n ≥ 1, P(n)', 'P(1) ∧ [P(k) → P(k+1)]  ⇒  ∀n ≥ 1, P(n)', 'Induksi matematika membuktikan tak hingga banyak kasus hanya dengan dua langkah terstruktur.', '*SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika* Jangan lupa selalu gunakan hipotesis P(k) saat menjabarkan P(k+1).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/04_induksi_matematika.webp', 'SMA Kelas 12', 'Matematika Diskrit dan Logika', 300, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-069', 'course-math', 'Rekursi & Relasi Rekurensi', 'SMA Kelas 12 • Matematika Diskrit dan Logika', 'text', '# Rekursi & Relasi Rekurensi
> *SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika*

![Ilustrasi Rekursi & Relasi Rekurensi](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/05_rekursi.webp)

## Pengertian & Inti Materi
Rekursi memecah masalah besar menjadi submasalah identik yang lebih kecil.

## Rumus / Aturan Kunci
**`n! = n · (n − 1)!   dengan 0! = 1`**

## Contoh Soal & Pembahasan
Barisan Fibonacci: 0, 1, 1, 2, 3, 5, 8, 13, …

> **Tips Cepat:** Tanpa base case, fungsi rekursif akan berputar tanpa henti (infinite loop).', 'n! = n · (n − 1)!   dengan 0! = 1', 'n! = n · (n − 1)!   dengan 0! = 1', 'Rekursi memecah masalah besar menjadi submasalah identik yang lebih kecil.', '*SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika* Tanpa base case, fungsi rekursif akan berputar tanpa henti (infinite loop).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/05_rekursi.webp', 'SMA Kelas 12', 'Matematika Diskrit dan Logika', 301, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-070', 'course-math', 'Teori Graf Lanjutan', 'SMA Kelas 12 • Matematika Diskrit dan Logika', 'text', '# Teori Graf Lanjutan
> *SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika*

![Ilustrasi Teori Graf Lanjutan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/06_teori_graf.webp)

## Pengertian & Inti Materi
Teori graf memecahkan masalah perutean GPS, jaringan komputer, dan penjadwalan.

## Rumus / Aturan Kunci
**`Euler = SISI  |  Hamilton = SIMPUL  |  Σ deg(v) = 2|E|`**

## Contoh Soal & Pembahasan
Jembatan Königsberg tidak punya lintasan Euler karena 4 simpul berderajat ganjil.

> **Tips Cepat:** Hitung derajat tiap simpul dulu untuk langsung mengecek syarat Euler.', 'Euler = SISI  |  Hamilton = SIMPUL  |  Σ deg(v) = 2|E|', 'Euler = SISI  |  Hamilton = SIMPUL  |  Σ deg(v) = 2|E|', 'Teori graf memecahkan masalah perutean GPS, jaringan komputer, dan penjadwalan.', '*SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika* Hitung derajat tiap simpul dulu untuk langsung mengecek syarat Euler.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/06_teori_graf.webp', 'SMA Kelas 12', 'Matematika Diskrit dan Logika', 302, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-071', 'course-math', 'Pohon (Trees)', 'SMA Kelas 12 • Matematika Diskrit dan Logika', 'text', '# Pohon (Trees)
> *SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika*

![Ilustrasi Pohon (Trees)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/07_pohon_trees.webp)

## Pengertian & Inti Materi
Pohon memodelkan hierarki folder, struktur DOM web, decision tree, dan algoritma pencarian cepat.

## Rumus / Aturan Kunci
**`|E| = |V| − 1   (berlaku untuk SEMUA pohon)`**

## Contoh Soal & Pembahasan
Pohon dengan 7 simpul pasti memiliki tepat 6 sisi.

> **Tips Cepat:** Tidak ada siklus (cycle) dan tepat 1 jalur unik antar dua simpul.', '|E| = |V| − 1   (berlaku untuk SEMUA pohon)', '|E| = |V| − 1   (berlaku untuk SEMUA pohon)', 'Pohon memodelkan hierarki folder, struktur DOM web, decision tree, dan algoritma pencarian cepat.', '*SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika* Tidak ada siklus (cycle) dan tepat 1 jalur unik antar dua simpul.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/07_pohon_trees.webp', 'SMA Kelas 12', 'Matematika Diskrit dan Logika', 303, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-072', 'course-math', 'Algoritma & Kompleksitas (Big-O)', 'SMA Kelas 12 • Matematika Diskrit dan Logika', 'text', '# Algoritma & Kompleksitas (Big-O)
> *SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika*

![Ilustrasi Algoritma & Kompleksitas (Big-O)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/08_algoritma_dasar.webp)

## Pengertian & Inti Materi
Memilih algoritma yang tepat bisa memangkas waktu komputasi dari jam menjadi milidetik.

## Rumus / Aturan Kunci
**`Binary Search: O(log n)   |   Linear Search: O(n)`**

## Contoh Soal & Pembahasan
Mencari 1 nama di 1 juta data terurut hanya butuh ≤ 20 langkah dengan binary search.

> **Tips Cepat:** Notasi Big-O hanya menyimpan suku paling dominan tanpa koefisien konstanta.', 'Binary Search: O(log n)   |   Linear Search: O(n)', 'Binary Search: O(log n)   |   Linear Search: O(n)', 'Memilih algoritma yang tepat bisa memangkas waktu komputasi dari jam menjadi milidetik.', '*SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika* Notasi Big-O hanya menyimpan suku paling dominan tanpa koefisien konstanta.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/08_algoritma_dasar.webp', 'SMA Kelas 12', 'Matematika Diskrit dan Logika', 304, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-073', 'course-math', 'Kombinatorika Lanjutan', 'SMA Kelas 12 • Matematika Diskrit dan Logika', 'text', '# Kombinatorika Lanjutan
> *SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika*

![Ilustrasi Kombinatorika Lanjutan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/09_kombinatorika.webp)

## Pengertian & Inti Materi
Prinsip sarang merpati menjamin keberadaan duplikasi saat objek melebihi jumlah wadah.

## Rumus / Aturan Kunci
**`⌊(N − 1)/K⌋ + 1  minimal objek dalam satu wadah`**

## Contoh Soal & Pembahasan
Dari 13 orang, pasti ada minimal 2 orang yang lahir di bulan yang sama.

> **Tips Cepat:** Sangat elegan untuk membuktikan kepastian tanpa menghitung satu-satu.', '⌊(N − 1)/K⌋ + 1  minimal objek dalam satu wadah', '⌊(N − 1)/K⌋ + 1  minimal objek dalam satu wadah', 'Prinsip sarang merpati menjamin keberadaan duplikasi saat objek melebihi jumlah wadah.', '*SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika* Sangat elegan untuk membuktikan kepastian tanpa menghitung satu-satu.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/09_kombinatorika.webp', 'SMA Kelas 12', 'Matematika Diskrit dan Logika', 305, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-074', 'course-math', 'Teori Bilangan', 'SMA Kelas 12 • Matematika Diskrit dan Logika', 'text', '# Teori Bilangan
> *SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika*

![Ilustrasi Teori Bilangan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/10_teori_bilangan.webp)

## Pengertian & Inti Materi
Teori bilangan adalah tulang punggung keamanan internet modern.

## Rumus / Aturan Kunci
**`FPB(a, b) × KPK(a, b) = a × b`**

## Contoh Soal & Pembahasan
FPB(48, 18) = FPB(18, 12) = FPB(12, 6) = FPB(6, 0) = 6.

> **Tips Cepat:** Algoritma Euclid jauh lebih cepat dibanding memfaktorkan bilangan raksasa!', 'FPB(a, b) × KPK(a, b) = a × b', 'FPB(a, b) × KPK(a, b) = a × b', 'Teori bilangan adalah tulang punggung keamanan internet modern.', '*SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika* Algoritma Euclid jauh lebih cepat dibanding memfaktorkan bilangan raksasa!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/10_teori_bilangan.webp', 'SMA Kelas 12', 'Matematika Diskrit dan Logika', 306, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-075', 'course-math', 'Aritmetika Modular', 'SMA Kelas 12 • Matematika Diskrit dan Logika', 'text', '# Aritmetika Modular
> *SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika*

![Ilustrasi Aritmetika Modular](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/11_aritmetika_modular.webp)

## Pengertian & Inti Materi
Aritmetika modular memungkinkan penghitungan sisa pangkat ribuan digit secara instan.

## Rumus / Aturan Kunci
**`a ≡ b (mod m)  artinya sisa bagi a & b oleh m SAMA`**

## Contoh Soal & Pembahasan
Jika hari ini Senin, 10 hari lagi adalah (1 + 10) mod 7 = 4 (Kamis).

> **Tips Cepat:** Reduksi modulo tiap langkah agar angka tidak pernah membengkak!', 'a ≡ b (mod m)  artinya sisa bagi a & b oleh m SAMA', 'a ≡ b (mod m)  artinya sisa bagi a & b oleh m SAMA', 'Aritmetika modular memungkinkan penghitungan sisa pangkat ribuan digit secara instan.', '*SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika* Reduksi modulo tiap langkah agar angka tidak pernah membengkak!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/11_aritmetika_modular.webp', 'SMA Kelas 12', 'Matematika Diskrit dan Logika', 307, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-076', 'course-math', 'Kriptografi Dasar (Aplikasi)', 'SMA Kelas 12 • Matematika Diskrit dan Logika', 'text', '# Kriptografi Dasar (Aplikasi)
> *SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika*

![Ilustrasi Kriptografi Dasar (Aplikasi)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/12_kriptografi_dasar.webp)

## Pengertian & Inti Materi
Setiap transaksi HTTPS/perbankan digital bergantung pada prinsip teori bilangan diskrit.

## Rumus / Aturan Kunci
**`c = mᵉ mod n   |   m = cᵈ mod n`**

## Contoh Soal & Pembahasan
Geser +3 pada ''A'' (0) menghasilkan (0+3) mod 26 = 3 (''D'').

> **Tips Cepat:** Kriptografi modern memanfaatkan aritmetika modular & bilangan prima raksasa.', 'c = mᵉ mod n   |   m = cᵈ mod n', 'c = mᵉ mod n   |   m = cᵈ mod n', 'Setiap transaksi HTTPS/perbankan digital bergantung pada prinsip teori bilangan diskrit.', '*SMA Kelas 12 (Persiapan Universitas) • F Matematika Diskrit dan Logika* Kriptografi modern memanfaatkan aritmetika modular & bilangan prima raksasa.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/F_Matematika_Diskrit_dan_Logika/12_kriptografi_dasar.webp', 'SMA Kelas 12', 'Matematika Diskrit dan Logika', 308, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-077', 'course-math', 'Pemrograman Linear', 'SMA Kelas 12 • Matematika Terapan', 'text', '# Pemrograman Linear
> *SMA Kelas 12 (Persiapan Universitas) • G Matematika Terapan*

![Ilustrasi Pemrograman Linear](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/G_Matematika_Terapan/01_pemrograman_linear.webp)

## Pengertian & Inti Materi
Pemrograman linear mengalokasikan sumber daya terbatas (modal, bahan, waktu) untuk hasil optimal.

## Rumus / Aturan Kunci
**`Z = ax + by   maks/min di TITIK POJOK daerah layak!`**

## Contoh Soal & Pembahasan
Dari titik (0,0), (6,0), (4,2), (0,4), fungsi Z = 3x + 2y maks di (6,0) = 18.

> **Tips Cepat:** Selalu uji semua titik sudut poligon daerah hasil irisan kendala.', 'Z = ax + by   maks/min di TITIK POJOK daerah layak!', 'Z = ax + by   maks/min di TITIK POJOK daerah layak!', 'Pemrograman linear mengalokasikan sumber daya terbatas (modal, bahan, waktu) untuk hasil optimal.', '*SMA Kelas 12 (Persiapan Universitas) • G Matematika Terapan* Selalu uji semua titik sudut poligon daerah hasil irisan kendala.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/G_Matematika_Terapan/01_pemrograman_linear.webp', 'SMA Kelas 12', 'Matematika Terapan', 309, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-078', 'course-math', 'Optimasi Terapan', 'SMA Kelas 12 • Matematika Terapan', 'text', '# Optimasi Terapan
> *SMA Kelas 12 (Persiapan Universitas) • G Matematika Terapan*

![Ilustrasi Optimasi Terapan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/G_Matematika_Terapan/02_optimasi.webp)

## Pengertian & Inti Materi
Optimasi menjembatani teori matematika dengan efisiensi dunia nyata.

## Rumus / Aturan Kunci
**`Tujuan (Z) + Variabel Keputusan + Kendala`**

## Contoh Soal & Pembahasan
Menentukan rute pengiriman terpendek atau meminimalkan biaya produksi harian.

> **Tips Cepat:** Gradient descent melangkah berlawanan arah gradien untuk mencari minimum error AI.', 'Tujuan (Z) + Variabel Keputusan + Kendala', 'Tujuan (Z) + Variabel Keputusan + Kendala', 'Optimasi menjembatani teori matematika dengan efisiensi dunia nyata.', '*SMA Kelas 12 (Persiapan Universitas) • G Matematika Terapan* Gradient descent melangkah berlawanan arah gradien untuk mencari minimum error AI.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/G_Matematika_Terapan/02_optimasi.webp', 'SMA Kelas 12', 'Matematika Terapan', 310, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-079', 'course-math', 'Model Matematika', 'SMA Kelas 12 • Matematika Terapan', 'text', '# Model Matematika
> *SMA Kelas 12 (Persiapan Universitas) • G Matematika Terapan*

![Ilustrasi Model Matematika](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/G_Matematika_Terapan/03_model_matematika.webp)

## Pengertian & Inti Materi
Matematika menjadi bahasa sains dengan menyederhanakan realitas menjadi relasi terukur.

## Rumus / Aturan Kunci
**`Model yang baik = cukup sederhana, tetap akurat!`**

## Contoh Soal & Pembahasan
Model antrean, penyebaran penyakit (SIR), hingga prediksi cuaca.

> **Tips Cepat:** Selalu periksa apakah hasil hitungan masuk akal terhadap konteks asli.', 'Model yang baik = cukup sederhana, tetap akurat!', 'Model yang baik = cukup sederhana, tetap akurat!', 'Matematika menjadi bahasa sains dengan menyederhanakan realitas menjadi relasi terukur.', '*SMA Kelas 12 (Persiapan Universitas) • G Matematika Terapan* Selalu periksa apakah hasil hitungan masuk akal terhadap konteks asli.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/G_Matematika_Terapan/03_model_matematika.webp', 'SMA Kelas 12', 'Matematika Terapan', 311, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-080', 'course-math', 'Matematika Keuangan', 'SMA Kelas 12 • Matematika Terapan', 'text', '# Matematika Keuangan
> *SMA Kelas 12 (Persiapan Universitas) • G Matematika Terapan*

![Ilustrasi Matematika Keuangan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/G_Matematika_Terapan/04_matematika_keuangan.webp)

## Pengertian & Inti Materi
Uang bernilai berbeda di waktu yang berbeda karena potensi bunga majemuk dan inflasi.

## Rumus / Aturan Kunci
**`Mₙ = M₀ (1 + i)ⁿ   |   Rule of 72: t ≈ 72 / (% bunga)`**

## Contoh Soal & Pembahasan
Rp10 juta dengan bunga 6%/tahun berlipat dua dalam kira-kira 72/6 = 12 tahun.

> **Tips Cepat:** Aturan 72 cepat menaksir kapan uang berlipat dua pada bunga majemuk!', 'Mₙ = M₀ (1 + i)ⁿ   |   Rule of 72: t ≈ 72 / (% bunga)', 'Mₙ = M₀ (1 + i)ⁿ   |   Rule of 72: t ≈ 72 / (% bunga)', 'Uang bernilai berbeda di waktu yang berbeda karena potensi bunga majemuk dan inflasi.', '*SMA Kelas 12 (Persiapan Universitas) • G Matematika Terapan* Aturan 72 cepat menaksir kapan uang berlipat dua pada bunga majemuk!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/G_Matematika_Terapan/04_matematika_keuangan.webp', 'SMA Kelas 12', 'Matematika Terapan', 312, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-081', 'course-math', 'Pertumbuhan Populasi', 'SMA Kelas 12 • Matematika Terapan', 'text', '# Pertumbuhan Populasi
> *SMA Kelas 12 (Persiapan Universitas) • G Matematika Terapan*

![Ilustrasi Pertumbuhan Populasi](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/G_Matematika_Terapan/05_pertumbuhan_populasi.webp)

## Pengertian & Inti Materi
Model logistik lebih realistis karena sumber daya alam selalu memiliki kapasitas maksimum.

## Rumus / Aturan Kunci
**`P(t) = K / [1 + ((K−P₀)/P₀) e⁻ʳᵗ]`**

## Contoh Soal & Pembahasan
Pada K = 100, laju pertumbuhan populasi paling cepat tepat saat P = K/2 = 50.

> **Tips Cepat:** Awalnya mirip eksponen, lalu melandai mendekati batas daya dukung K.', 'P(t) = K / [1 + ((K−P₀)/P₀) e⁻ʳᵗ]', 'P(t) = K / [1 + ((K−P₀)/P₀) e⁻ʳᵗ]', 'Model logistik lebih realistis karena sumber daya alam selalu memiliki kapasitas maksimum.', '*SMA Kelas 12 (Persiapan Universitas) • G Matematika Terapan* Awalnya mirip eksponen, lalu melandai mendekati batas daya dukung K.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/G_Matematika_Terapan/05_pertumbuhan_populasi.webp', 'SMA Kelas 12', 'Matematika Terapan', 313, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-082', 'course-math', 'Pemodelan Fisika', 'SMA Kelas 12 • Matematika Terapan', 'text', '# Pemodelan Fisika
> *SMA Kelas 12 (Persiapan Universitas) • G Matematika Terapan*

![Ilustrasi Pemodelan Fisika](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/G_Matematika_Terapan/06_pemodelan_fisika.webp)

## Pengertian & Inti Materi
Banyak hukum fisika ditulis sebagai persamaan diferensial yang diselesaikan dengan kalkulus.

## Rumus / Aturan Kunci
**`Persamaan diferensial menghubungkan besaran dgn lajunya!`**

## Contoh Soal & Pembahasan
Waktu paruh radioaktif T₁/₂ = ln(2) / k.

> **Tips Cepat:** Suku negatif pada −kN menandakan peluruhan atau gaya pemulih.', 'Persamaan diferensial menghubungkan besaran dgn lajunya!', 'Persamaan diferensial menghubungkan besaran dgn lajunya!', 'Banyak hukum fisika ditulis sebagai persamaan diferensial yang diselesaikan dengan kalkulus.', '*SMA Kelas 12 (Persiapan Universitas) • G Matematika Terapan* Suku negatif pada −kN menandakan peluruhan atau gaya pemulih.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/G_Matematika_Terapan/06_pemodelan_fisika.webp', 'SMA Kelas 12', 'Matematika Terapan', 314, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-083', 'course-math', 'Analisis Data Terapan', 'SMA Kelas 12 • Matematika Terapan', 'text', '# Analisis Data Terapan
> *SMA Kelas 12 (Persiapan Universitas) • G Matematika Terapan*

![Ilustrasi Analisis Data Terapan](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/G_Matematika_Terapan/07_analisis_data.webp)

## Pengertian & Inti Materi
Analisis data mengubah tabel angka mentah menjadi keputusan yang dapat dipertanggungjawabkan.

## Rumus / Aturan Kunci
**`Visualisasikan distribusi sebelum menarik kesimpulan!`**

## Contoh Soal & Pembahasan
Boxplot + scatter plot cepat menyingkap pola tersembunyi dan anomali.

> **Tips Cepat:** Mean mudah terdistorsi pencilan; bandingkan selalu dengan median.', 'Visualisasikan distribusi sebelum menarik kesimpulan!', 'Visualisasikan distribusi sebelum menarik kesimpulan!', 'Analisis data mengubah tabel angka mentah menjadi keputusan yang dapat dipertanggungjawabkan.', '*SMA Kelas 12 (Persiapan Universitas) • G Matematika Terapan* Mean mudah terdistorsi pencilan; bandingkan selalu dengan median.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/G_Matematika_Terapan/07_analisis_data.webp', 'SMA Kelas 12', 'Matematika Terapan', 315, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-084', 'course-math', 'Matematika Komputasi', 'SMA Kelas 12 • Matematika Terapan', 'text', '# Matematika Komputasi
> *SMA Kelas 12 (Persiapan Universitas) • G Matematika Terapan*

![Ilustrasi Matematika Komputasi](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/G_Matematika_Terapan/08_matematika_komputasi.webp)

## Pengertian & Inti Materi
Komputer memakai aritmetika biner presisi terbatas sehingga stabilitas algoritma sangat penting.

## Rumus / Aturan Kunci
**`Galat relatif = |x − x̂| / |x| × 100%`**

## Contoh Soal & Pembahasan
Simulasi fisika dan kecerdasan buatan bertumpu pada operasi matriks terakselerasi.

> **Tips Cepat:** Hindari mengurangkan dua angka yang hampir sama persis (cancellation error).', 'Galat relatif = |x − x̂| / |x| × 100%', 'Galat relatif = |x − x̂| / |x| × 100%', 'Komputer memakai aritmetika biner presisi terbatas sehingga stabilitas algoritma sangat penting.', '*SMA Kelas 12 (Persiapan Universitas) • G Matematika Terapan* Hindari mengurangkan dua angka yang hampir sama persis (cancellation error).', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/G_Matematika_Terapan/08_matematika_komputasi.webp', 'SMA Kelas 12', 'Matematika Terapan', 316, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-085', 'course-math', 'Simulasi Probabilitas (Monte Carlo)', 'SMA Kelas 12 • Matematika Terapan', 'text', '# Simulasi Probabilitas (Monte Carlo)
> *SMA Kelas 12 (Persiapan Universitas) • G Matematika Terapan*

![Ilustrasi Simulasi Probabilitas (Monte Carlo)](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/G_Matematika_Terapan/09_simulasi_probabilitas.webp)

## Pengertian & Inti Materi
Metode Monte Carlo dipakai di keuangan, fisika nuklir, hingga render grafika 3D realistis.

## Rumus / Aturan Kunci
**`π ≈ 4 × (Titik di dalam lingkaran / Total titik)`**

## Contoh Soal & Pembahasan
Jika 785 dari 1.000 titik acak masuk lingkaran satuan, taksiran π ≈ 3,14.

> **Tips Cepat:** Simulasi sangat berguna ketika rumus analitis terlalu rumit diselesaikan langsung.', 'π ≈ 4 × (Titik di dalam lingkaran / Total titik)', 'π ≈ 4 × (Titik di dalam lingkaran / Total titik)', 'Metode Monte Carlo dipakai di keuangan, fisika nuklir, hingga render grafika 3D realistis.', '*SMA Kelas 12 (Persiapan Universitas) • G Matematika Terapan* Simulasi sangat berguna ketika rumus analitis terlalu rumit diselesaikan langsung.', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/G_Matematika_Terapan/09_simulasi_probabilitas.webp', 'SMA Kelas 12', 'Matematika Terapan', 317, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES ('math-sma12-086', 'course-math', 'Metode Numerik Dasar', 'SMA Kelas 12 • Matematika Terapan', 'text', '# Metode Numerik Dasar
> *SMA Kelas 12 (Persiapan Universitas) • G Matematika Terapan*

![Ilustrasi Metode Numerik Dasar](https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/G_Matematika_Terapan/10_metode_numerik_dasar.webp)

## Pengertian & Inti Materi
Saat persamaan nonlinear tidak bisa difaktorkan, metode numerik menemukan akarnya secara iteratif.

## Rumus / Aturan Kunci
**`xₙ₊₁ = xₙ − f(xₙ) / f''(xₙ)`**

## Contoh Soal & Pembahasan
Untuk f(x) = x² − 2 dari x₀ = 2,4: satu langkah memberi x₁ ≈ 1,617 mendekati √2.

> **Tips Cepat:** Konvergensi kuadratik: jumlah digit akurat hampir berlipat dua tiap iterasi!', 'xₙ₊₁ = xₙ − f(xₙ) / f''(xₙ)', 'xₙ₊₁ = xₙ − f(xₙ) / f''(xₙ)', 'Saat persamaan nonlinear tidak bisa difaktorkan, metode numerik menemukan akarnya secara iteratif.', '*SMA Kelas 12 (Persiapan Universitas) • G Matematika Terapan* Konvergensi kuadratik: jumlah digit akurat hampir berlipat dua tiap iterasi!', '', 'https://scrybl-admin.pages.dev/api/media/matematika/SMA_Kelas_12_86_Topik/G_Matematika_Terapan/10_metode_numerik_dasar.webp', 'SMA Kelas 12', 'Matematika Terapan', 318, 40)
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;
