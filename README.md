# Scrybl — Mobile Learning App (Monorepo)

Repositori kolaborasi tim untuk aplikasi belajar **Scrybl**.

## Struktur Folder
- `mobile/` — Frontend aplikasi mobile (**Flutter / Dart**, dibuka lewat Android Studio).
- `backend/` — REST API produksi 24/7 (**Cloudflare Workers + Hono + D1 + Workers AI**).
- `admin/` — Web Admin Dashboard (**React 19 + Vite + Tailwind v4 + TanStack Query**, referensi desain Rhombus).

## URL Produksi (Aktif 24/7)
- **Backend API (Bebas blokir ISP Indonesia):** `https://scrybl-admin.pages.dev/api`
- **Admin Dashboard:** `https://scrybl-admin.pages.dev`
- **Dokumentasi Lengkap API, Endpoint `GET`/`POST`/`PUT`/`DELETE`, & `X-Admin-Key` untuk Tim / AI Agent:** lihat [`backend/README.md`](backend/README.md).
- **Panduan Admin Dashboard:** lihat [`admin/README.md`](admin/README.md).

## Cara Menjalankan Frontend (`mobile/`)
1. Pastikan **Flutter SDK** sudah terpasang di mesin kamu (`flutter doctor`).
2. Masuk ke folder frontend & hubungkan ke backend:
   ```bash
   cd mobile
   flutter pub get
   flutter run --dart-define=SCRYBL_API_BASE_URL=https://scrybl-admin.pages.dev/api
   ```

## Aturan Desain & Produk Scrybl
- **Brand:** `Scrybl` (Primary `#1D4ED8`, Accent `#4F46E5`, Ink `#0F172A`, Surface `#F6F7FB`).
- **Maskot Aru:** Hanya muncul pada **materi penjelasan berbasis teks** (pembuka, tips/hint, penutup) dan AI Mentor.
- **Layar bersih tanpa Aru:** Seluruh layar **Video Lesson** dan layar **Exam Simulator (saat ujian berlangsung)** bebas dari maskot Aru agar siswa fokus penuh.

## Status Saat Ini
- ✅ Frontend Flutter lengkap (12 mata pelajaran, Mastery Path, Video/Text Lesson, Feynman Check, Mistake Vault, Exam Simulator, Weekly Quests, Study Planner, Study Groups, Formula Bank, XP Shop, Sertifikat & Share Card PNG)
- ✅ Backend REST API 24/7 di Cloudflare Workers + D1 + Workers AI (`backend/`)
- ✅ Web Admin Dashboard responsif 24/7 di Cloudflare Pages (`admin/`)
