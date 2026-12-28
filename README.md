# Scrybl — Mobile Learning App (Monorepo)

Repositori kolaborasi tim untuk aplikasi mobile **Scrybl**.

## Struktur Folder
- `mobile/` — Frontend aplikasi mobile (**Flutter / Dart**, dibuka lewat Android Studio).
- `backend/` — Placeholder untuk backend API (dikerjakan tim backend).

## Cara Menjalankan Frontend (`mobile/`)
1. Pastikan **Flutter SDK** sudah terpasang di mesin kamu (`flutter doctor`).
2. Masuk ke folder frontend:
   ```bash
   cd mobile
   flutter pub get
   flutter run
   ```
3. Untuk menyambungkan ke API backend nanti, ubah `baseUrl` di `mobile/lib/core/config/api_config.dart`.

## Aturan Desain & Produk Scrybl
- **Brand:** `Scrybl` (Primary `#1D4ED8`, Accent `#4F46E5`, Ink `#0F172A`, Surface `#F6F7FB`).
- **Maskot Aru:** Hanya muncul pada **materi penjelasan berbasis teks** (pembuka, tips/hint, penutup) dan AI Mentor.
- **Layar bersih tanpa Aru:** Seluruh layar **Video Lesson** dan layar **Exam Simulator (saat ujian berlangsung)** bebas dari maskot Aru agar siswa fokus penuh.

## Status Saat Ini
- ✅ Struktur proyek Flutter Material 3 & arsitektur feature-first
- ✅ Design system (`ScryblColors`, `ScryblTypography`, `ScryblTheme`)
- ✅ Komponen reusable `AruSpeechCard` (10 varian pose)
- ✅ 9 fitur tambahan lengkap (Mistake Vault, Tap-to-Explain, Feynman Check, Step-by-Step Solver, Exam Simulator + Analisis, 3-Min Daily Warmup, Focus Mode 25/5, Streak Freeze & Recovery, Study Buddy 1v1)
- ⏳ Integrasi REST API real dari folder `backend/`
