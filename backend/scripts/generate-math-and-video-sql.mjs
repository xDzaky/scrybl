#!/usr/bin/env node
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const backendDir = path.resolve(__dirname, '..');
const repoDir = path.resolve(backendDir, '..');
const mathRoot = path.join(repoDir, 'materi', 'matematika');
const outSqlPath = path.join(backendDir, 'migrations', '0005_seed_math_and_videos.sql');
const MEDIA_BASE = 'https://scrybl-admin.pages.dev/api/media';

function sqlEscape(str) {
  return `'${String(str ?? '').replace(/'/g, "''")}'`;
}

function humanizeChapter(dirName) {
  return dirName
    .replace(/^[0-9]+_/, '')
    .replace(/^[A-G]_/, '')
    .replace(/_/g, ' ')
    .replace(/\bdan\b/gi, 'dan')
    .trim();
}

function parseMarkdownTopic(rawMd, relDirPosix) {
  const lines = rawMd.replace(/\r\n/g, '\n').split('\n');
  let title = '';
  let imageFile = '';
  let formula = '';
  let aruHint = '';
  let intiMateri = '';

  let section = '';
  for (const rawLine of lines) {
    const line = rawLine.trim();
    if (!title && line.startsWith('# ')) {
      title = line.slice(2).trim();
      continue;
    }
    const imgMatch = line.match(/!\[[^\]]*\]\(([^)]+\.webp)\)/i);
    if (!imageFile && imgMatch) {
      imageFile = imgMatch[1].trim();
    }
    if (line.startsWith('## ')) {
      section = line.slice(3).trim().toLowerCase();
      continue;
    }
    if (line.startsWith('>')) {
      const cleaned = line.replace(/^>\s*/, '').replace(/\*\*Tips Cepat:\*\*\s*/i, '').trim();
      if (cleaned) aruHint = aruHint ? `${aruHint} ${cleaned}` : cleaned;
      continue;
    }
    if (!line) continue;

    if (section.includes('pengertian') || section.includes('inti')) {
      if (!intiMateri) intiMateri = line;
    } else if (section.includes('rumus') || section.includes('aturan')) {
      if (!formula) {
        formula = line.replace(/^\*\*`?|`?\*\*$/g, '').replace(/^`|`$/g, '').trim();
      }
    }
  }

  // Rewrite relative .webp image links in markdown to full ISP-safe Cloudflare media URLs
  const bodyMarkdown = rawMd.replace(/!\[([^\]]*)\]\(([^)]+\.webp)\)/gi, (_m, alt, imgName) => {
    const cleanImg = imgName.trim().replace(/^\.\//, '');
    return `![${alt}](${MEDIA_BASE}/matematika/${relDirPosix}/${cleanImg})`;
  });

  const imageUrl = imageFile ? `${MEDIA_BASE}/matematika/${relDirPosix}/${imageFile.replace(/^\.\//, '')}` : '';

  return {
    title,
    imageUrl,
    bodyMarkdown: bodyMarkdown.trim(),
    formula: formula.slice(0, 240),
    highlightText: formula.slice(0, 180) || intiMateri.slice(0, 180),
    tapExplainAnalogy: intiMateri.slice(0, 320),
    aruHint: aruHint.slice(0, 240) || 'Pahami rumus kunci dan uji dengan contoh soal di atas.',
  };
}

const LEVELS = [
  { folder: 'SMP_61_Topik', label: 'SMP', prefix: 'math-smp', xp: 25 },
  { folder: 'SMA_Kelas_10_79_Topik', label: 'SMA Kelas 10', prefix: 'math-sma10', xp: 30 },
  { folder: 'SMA_Kelas_11_82_Topik', label: 'SMA Kelas 11', prefix: 'math-sma11', xp: 35 },
  { folder: 'SMA_Kelas_12_86_Topik', label: 'SMA Kelas 12', prefix: 'math-sma12', xp: 40 },
];

const VIDEO_LESSONS = [
  {
    id: 'm3',
    courseId: 'course-math',
    title: 'Fungsi & Grafik Kuadrat (Video)',
    subtitle: 'Visualisasi Parabola, Diskriminan & Titik Puncak',
    bodyMarkdown:
      'Penjelasan visual fungsi kuadrat, syarat a ≠ 0, rumus diskriminan D = b² − 4ac, tiga kondisi grafik, contoh soal, dan tips tanda kurung.',
    formula: 'f(x) = ax² + bx + c  |  D = b² − 4ac',
    videoFile: 'Vidio_Matematika.mp4',
    sortOrder: 3,
    xpReward: 45,
  },
  {
    id: 'vid-science',
    courseId: 'course-science',
    title: 'Usaha & Energi Mekanik (Video)',
    subtitle: 'Usaha, Energi Kinetik, Potensial & Kekekalan Energi',
    bodyMarkdown:
      'Penjelasan visual konsep Usaha (W = F × s), Energi Kinetik (Ek = ½mv²), Energi Potensial (Ep = mgh), dan Hukum Kekekalan Energi Mekanik.',
    formula: 'W = F × s  |  Em = Ep + Ek',
    videoFile: 'Vidio_Sains.mp4',
    sortOrder: 2,
    xpReward: 45,
  },
  {
    id: 'vid-language',
    courseId: 'course-language',
    title: 'Analisis Wacana: Kohesi & Koherensi (Video)',
    subtitle: 'Kepaduan Bentuk & Makna Antarparagraf',
    bodyMarkdown:
      'Penjelasan visual Analisis Wacana: membedakan kohesi (kepaduan bentuk/kata penghubung) dan koherensi (kepaduan makna/logika antarparagraf).',
    formula: 'Wacana Utuh = Kohesi (Bentuk) + Koherensi (Makna)',
    videoFile: 'Vidio_Bahasa_Indonesia.mp4',
    sortOrder: 2,
    xpReward: 45,
  },
  {
    id: 'vid-english',
    courseId: 'course-english',
    title: 'Reading Comprehension Mastery (Video)',
    subtitle: 'Skimming, Scanning & Context Clues',
    bodyMarkdown:
      'Penjelasan visual strategi Reading Comprehension: Skimming untuk Main Idea, Scanning untuk detail spesifik, dan Context Clues.',
    formula: 'Skimming (Main Idea) • Scanning (Specific Detail)',
    videoFile: 'Vidio_Bahasa_Inggris.mp4',
    sortOrder: 1,
    xpReward: 45,
  },
  {
    id: 'vid-japanese',
    courseId: 'course-japanese',
    title: 'Salam & Jikoshoukai Bahasa Jepang (Video)',
    subtitle: 'Salam Harian, Perkenalan 3 Langkah & Etika Ojigi',
    bodyMarkdown:
      'Penjelasan visual salam berdasarkan waktu (Ohayou gozaimasu, Konnichiwa, Konbanwa), perkenalan diri 3 langkah, dan etika Ojigi.',
    formula: 'Hajimemashite • Watashi wa [Nama] desu • Yoroshiku',
    videoFile: 'Vidio_Bahasa_Jepang.mp4',
    sortOrder: 1,
    xpReward: 45,
  },
  {
    id: 'vid-arabic',
    courseId: 'course-arabic',
    title: '3 Pilar Ilmu Nahwu: Isim, Fiil & Huruf (Video)',
    subtitle: 'Membedah Struktur Dasar Kalimah Bahasa Arab',
    bodyMarkdown:
      "Penjelasan visual 3 pilar kata dalam ilmu Nahwu: Isim (kata benda), Fi'il (kata kerja: Madhi, Mudhari, Amr), dan Huruf (kata penghubung).",
    formula: "اِسْمٌ (Isim) • فِعْلٌ (Fi'il) • حَرْفٌ (Harf)",
    videoFile: 'Vidio_Bahasa_Arab.mp4',
    sortOrder: 1,
    xpReward: 45,
  },
  {
    id: 'vid-mandarin',
    courseId: 'course-mandarin',
    title: 'Sapaan & 4 Nada Bahasa Mandarin (Video)',
    subtitle: 'Nǐ hǎo, Wǒ jiào, Ungkapan Sopan & Tips Nada',
    bodyMarkdown:
      'Penjelasan visual sapaan bahasa Mandarin (Nǐ hǎo, Nín hǎo, Zǎoshang hǎo), pola perkenalan Wǒ jiào, dan 4 nada dasar Pinyin.',
    formula: 'Nǐ hǎo (你好) • Wǒ jiào [Nama] • Xièxie (谢谢)',
    videoFile: 'Vidio_Bahasa_Mandarin.mp4',
    sortOrder: 1,
    xpReward: 45,
  },
  {
    id: 'vid-rpl',
    courseId: 'course-rpl',
    title: 'Object-Oriented Programming & 4 Pilar OOP (Video)',
    subtitle: 'Class vs Object, Encapsulation, Inheritance, Polymorphism',
    bodyMarkdown:
      'Penjelasan visual konsep Object-Oriented Programming: perbedaan Class vs Object, atribut & method, serta 4 pilar utama OOP.',
    formula: 'Encapsulation • Inheritance • Polymorphism • Abstraction',
    videoFile: 'Vidio_RPL.mp4',
    sortOrder: 1,
    xpReward: 45,
  },
  {
    id: 'vid-cs',
    courseId: 'course-cs',
    title: '4 Struktur Data Dasar (Video)',
    subtitle: 'Array, Stack (LIFO), Queue (FIFO) & Map/Dictionary',
    bodyMarkdown:
      'Penjelasan visual 4 struktur data dasar: Array berindeks nol, Stack (LIFO), Queue (FIFO), dan Map/Dictionary (Key-Value).',
    formula: 'Stack = LIFO • Queue = FIFO • Map = Key → Value',
    videoFile: 'Vidio_Informatika.mp4',
    sortOrder: 1,
    xpReward: 45,
  },
  {
    id: 'vid-economics',
    courseId: 'course-economics',
    title: 'Mean, Median & Modus Statistika (Video)',
    subtitle: 'Ukuran Pemusatan Data Tunggal & Berkelompok',
    bodyMarkdown:
      'Penjelasan visual 3 ukuran pemusatan data: Mean (rata-rata), Median (nilai tengah tahan outlier), dan Modus (nilai tersering).',
    formula: 'x̄ = Σx / n  |  Median = Nilai Tengah  |  Modus = Frekuensi Tertinggi',
    videoFile: 'Vidio_Ekonomi.mp4',
    sortOrder: 1,
    xpReward: 45,
  },
  {
    id: 'vid-art',
    courseId: 'course-art',
    title: 'Tipografi & Hierarki Visual (Video)',
    subtitle: 'Serif, Sans-Serif, Display, Whitespace & Aturan 2 Font',
    bodyMarkdown:
      'Penjelasan visual Tipografi & Hierarki: 3 keluarga font, 3 tingkat hierarki visual (Headline, Subjudul, Body), dan peran whitespace.',
    formula: 'Hierarki = Ukuran + Kontras + Whitespace (Maks 2 Font)',
    videoFile: 'Vidio_Seni_Desain.mp4',
    sortOrder: 1,
    xpReward: 45,
  },
  {
    id: 'vid-history',
    courseId: 'course-history',
    title: 'Era Pergerakan Nasional Indonesia (Video)',
    subtitle: 'Budi Utomo (1908), Indische Partij & Sumpah Pemuda (1928)',
    bodyMarkdown:
      'Penjelasan visual Era Pergerakan Nasional: pergeseran strategi dari kedaerahan ke organisasi modern hingga Sumpah Pemuda 1928.',
    formula: '1908 Budi Utomo → 1912 Indische Partij → 1928 Sumpah Pemuda',
    videoFile: 'Vidio_Sejarah_Budaya.mp4',
    sortOrder: 1,
    xpReward: 45,
  },
];

function main() {
  const statements = [
    '-- Migration 0005: Import 12 Cloudflare R2 Video Lessons + 308 Math Topics (SMP & SMA Kelas 10-12)',
    '-- Generated automatically by backend/scripts/generate-math-and-video-sql.mjs',
    '',
    `UPDATE courses SET subtitle = 'SMP & SMA Kelas 10–12 (312 Materi & Video)' WHERE id = 'course-math';`,
    '',
    '-- ─── 1. 12 Micro-Learning Videos (hosted on Cloudflare R2) ─────',
  ];

  for (const v of VIDEO_LESSONS) {
    const videoUrl = `${MEDIA_BASE}/videos/${v.videoFile}`;
    statements.push(
      `INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES (${sqlEscape(v.id)}, ${sqlEscape(v.courseId)}, ${sqlEscape(v.title)}, ${sqlEscape(v.subtitle)}, 'video', ${sqlEscape(v.bodyMarkdown)}, ${sqlEscape(v.formula)}, '', '', '', ${sqlEscape(videoUrl)}, '', 'Video', 'Micro-Learning', ${v.sortOrder}, ${v.xpReward})
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  video_url = excluded.video_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  xp_reward = excluded.xp_reward;`
    );
  }

  statements.push('', '-- ─── 2. 308 Materi Matematika (SMP + SMA Kelas 10-12) ──────────');

  let sortOrder = 10;
  let totalTopics = 0;

  for (const lvl of LEVELS) {
    const lvlDir = path.join(mathRoot, lvl.folder);
    if (!fs.existsSync(lvlDir)) {
      throw new Error(`Folder tidak ditemukan: ${lvlDir}`);
    }
    const chapters = fs
      .readdirSync(lvlDir, { withFileTypes: true })
      .filter((d) => d.isDirectory())
      .map((d) => d.name)
      .sort();

    let levelSeq = 0;
    for (const chDir of chapters) {
      const chPath = path.join(lvlDir, chDir);
      const chapterName = humanizeChapter(chDir);
      const mdFiles = fs
        .readdirSync(chPath)
        .filter((f) => f.endsWith('.md') && f.toLowerCase() !== 'readme.md')
        .sort();

      for (const mdFile of mdFiles) {
        levelSeq++;
        totalTopics++;
        sortOrder++;
        const id = `${lvl.prefix}-${String(levelSeq).padStart(3, '0')}`;
        const rawMd = fs.readFileSync(path.join(chPath, mdFile), 'utf8');
        const relDirPosix = `${lvl.folder}/${chDir}`;
        const parsed = parseMarkdownTopic(rawMd, relDirPosix);
        const title = parsed.title || mdFile.replace(/^\d+_/, '').replace(/\.md$/, '').replace(/_/g, ' ');
        const subtitle = `${lvl.label} • ${chapterName}`;

        statements.push(
          `INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, image_url, level_group, chapter_name, sort_order, xp_reward)
VALUES (${sqlEscape(id)}, 'course-math', ${sqlEscape(title)}, ${sqlEscape(subtitle)}, 'text', ${sqlEscape(parsed.bodyMarkdown)}, ${sqlEscape(parsed.formula)}, ${sqlEscape(parsed.highlightText)}, ${sqlEscape(parsed.tapExplainAnalogy)}, ${sqlEscape(parsed.aruHint)}, '', ${sqlEscape(parsed.imageUrl)}, ${sqlEscape(lvl.label)}, ${sqlEscape(chapterName)}, ${sortOrder}, ${lvl.xp})
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  subtitle = excluded.subtitle,
  body_markdown = excluded.body_markdown,
  formula = excluded.formula,
  highlight_text = excluded.highlight_text,
  tap_explain_analogy = excluded.tap_explain_analogy,
  aru_hint = excluded.aru_hint,
  image_url = excluded.image_url,
  level_group = excluded.level_group,
  chapter_name = excluded.chapter_name,
  sort_order = excluded.sort_order,
  xp_reward = excluded.xp_reward;`
        );
      }
    }
  }

  fs.writeFileSync(outSqlPath, statements.join('\n') + '\n', 'utf8');
  console.log(`Generated ${outSqlPath}: ${VIDEO_LESSONS.length} video lessons + ${totalTopics} math topics (${(fs.statSync(outSqlPath).size / 1024).toFixed(1)} KB).`);
}

main();
