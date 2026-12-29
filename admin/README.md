# Scrybl Admin Dashboard

Web Admin Dashboard untuk mengelola seluruh data backend **Scrybl API** (Cloudflare Workers + D1), dirancang mengikuti sistem desain **Rhombus v1.0.0**.

## Tech Stack
- **React 19 + TypeScript + Vite 6** (ringan, cepat, mudah di-maintain)
- **Tailwind CSS v4** dengan satu file design token ([src/styles/tokens.css](src/styles/tokens.css))
- **TanStack Query v5** (caching otomatis, sinkronisasi real-time setelah CRUD)
- **Lucide React** + SVG Charts (tanpa bloat library berat)

## Fitur Lengkap
1. **Overview Dashboard** — 4 Stat Cards (Siswa, Mapel, Materi, Rata-rata Ujian), Chart Komposisi Konten, Chart Materi per Mapel, Mistake Vault & Retention summary, Top Learners (Liga Cobalt), Checklist Admin, Broadcast Cepat, & Export JSON.
2. **Mata Pelajaran (`Courses`)** — Tambah, edit, atur pose Aru, urutkan, publish/draft, hapus.
3. **Materi & Video (`Lessons`)** — Filter per mapel, CRUD materi teks (lengkap dengan rumus, highlight Tap-to-Explain, analogi & hint Aru) dan video lesson (otomatis bebas maskot Aru).
4. **Ujian & Bank Soal (`Exams`)** — CRUD paket ujian + CRUD soal pilihan ganda (4 opsi, kunci jawaban, topik, dan pembahasan otomatis untuk Mistake Vault).
5. **Akun Pengguna (`Users`)** — Cari akun, pantau XP/streak/ujian/mistake, edit profil/XP/streak, ubah role `student` ↔ `admin`, hapus akun.
6. **Aktivitas & Broadcast (`Activity`)** — Pantau Mistake Vault, Riwayat Ujian, Focus Mode 25/5, Study Buddy 1v1, dan kirim broadcast notifikasi ke semua atau user tertentu.

## Cara Menjalankan Lokal
```bash
cd admin
npm install
npm run dev
```
Buka `http://localhost:5174`.

## Cara Masuk Admin
1. Gunakan **Admin API Key** (`X-Admin-Key` yang disetel lewat `cd backend && wrangler secret put ADMIN_API_KEY`), **ATAU**
2. Masuk dengan **Email & Password** akun yang memiliki `role = 'admin'`.

## Build & Deploy ke Cloudflare Pages (Gratis 24/7)
```bash
cd admin
npm run build
wrangler pages deploy dist --project-name=scrybl-admin
```
