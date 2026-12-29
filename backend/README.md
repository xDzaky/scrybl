# Backend — Scrybl API (Cloudflare Workers + D1 + Workers AI)

REST API produksi **24/7 tanpa sleep** untuk aplikasi mobile **Scrybl** dan **Scrybl Admin Dashboard**.

- **Base URL Rekomendasi (Bebas blokir ISP Indonesia):** **`https://scrybl-admin.pages.dev/api`**
  *(Dialirkan lewat proxy Cloudflare Pages Functions menuju Worker utama — aman digunakan di semua HP & browser tanpa ubah DNS.)*
- **Base URL Langsung (Worker):** `https://scrybl-api.rt-market.workers.dev`
- **Admin Dashboard (Web):** `https://scrybl-admin.pages.dev`
- **Database:** Cloudflare D1 `scrybl-db` (`fabbac16-d7ff-4c02-b6c6-91fbab2669c9`, APAC)

---

## Cara Menghubungkan Frontend Mobile (`mobile/`)

```bash
cd mobile
flutter run --dart-define=SCRYBL_API_BASE_URL=https://scrybl-admin.pages.dev/api
```

Atau build APK rilis:
```bash
cd mobile
flutter build apk --release --dart-define=SCRYBL_API_BASE_URL=https://scrybl-admin.pages.dev/api
```

### Aturan Header Autentikasi
| Jenis Endpoint | Header yang Wajib Dikirim |
| :--- | :--- |
| Publik | `Content-Type: application/json` |
| User Login (Bearer) | `Authorization: Bearer <JWT_TOKEN>` + `Content-Type: application/json` |
| Admin (`/admin/*`) | `X-Admin-Key: <ADMIN_API_KEY>` *(atau JWT user dengan `role: "admin"`)* |

---

## 1. System & Hydration Awal
| Method | Endpoint | Auth | Deskripsi |
| :--- | :--- | :---: | :--- |
| `GET` | `/` | Publik | Info layanan API |
| `GET` | `/health` | Publik | Cek status Worker & koneksi D1 (`{"status":"ok","db":"connected"}`) |
| `GET` | `/sync/state` | Bearer | **1 request lengkap** saat app dibuka: mengembalikan `profile`, `settings` (termasuk `galleryAccessGranted`, `homeWidgetEnabled`, `reminderHour/Minute`), `paragraphNotes`, `studyPlans`, dan `weeklyQuests`. |

---

## 2. Autentikasi, Profil & Pengaturan
| Method | Endpoint | Auth | Request Body | Response / Catatan |
| :--- | :--- | :---: | :--- | :--- |
| `POST` | `/auth/register` | Publik | `{ "email", "password", "displayName", "studyGoal?" }` | `{ "token", "user" }` (`201`). Simpan `token` untuk header `Bearer`. |
| `POST` | `/auth/login` | Publik | `{ "email", "password" }` | `{ "token", "user" }` |
| `POST` | `/auth/forgot-password` | Publik | `{ "email" }` | `{ "ok": true, "message" }` |
| `GET` | `/me` | Bearer | — | Profil lengkap (`username`, `school`, `phone`, `avatarUrl`, `favoriteSubjects`, XP, `streakDays`, `streakFreezeCount`, tema & frame terpakai/terbuka, `completedSubjects`, `unreadNotifications`, `settings`). |
| `PATCH` | `/me` | Bearer | `{ "displayName?", "username?", "school?", "phone?", "avatarUrl?", "studyGoal?", "favoriteSubjects?" }` | Update sebagian profil user. |
| `PATCH` | `/me/settings` | Bearer | `{ "dailyReminder?", "reminderHour?", "reminderMinute?", "offlineWifiOnly?", "soundEffects?", "hapticFeedback?", "autoPlayNext?", "dataSaverMode?", "twoFactor?", "loginAlerts?", "showOnLeaderboard?", "shareProgress?", "homeWidgetEnabled?", "galleryAccessGranted?", "selectedLanguage?" }` | Sinkronisasi seluruh toggle pengaturan real-time + status izin galeri. |

---

## 3. Kurikulum — 12 Mata Pelajaran, Mastery Path & Materi
| Method | Endpoint | Auth | Deskripsi & Payload |
| :--- | :--- | :---: | :--- |
| `GET` | `/courses` | Opsional | Daftar **12 mata pelajaran** (`Matematika`, `Sains`, `Bahasa Indonesia`, `Bahasa Inggris`, `Bahasa Jepang`, `Bahasa Arab`, `Bahasa Mandarin`, `RPL`, `Informatika`, `Ekonomi & Statistika`, `Seni & Desain`, `Sejarah & Budaya`) beserta progres jika login. |
| `GET` | `/courses/:id/mastery-path` | Opsional | Daftar node bab dalam urutan `sort_order` + status (`mastered` / `reviewNeeded` / `active` / `locked`). |
| `GET` | `/lessons/:id` | Publik | Detail materi (`type: "text" \| "video"`, `aruEnabled`, `bodyMarkdown`, `formula`, `highlightText`, `tapExplainAnalogy`, `aruHint`, `videoUrl`). Layar video otomatis `aruEnabled: false`. |
| `POST` | `/lessons/:id/complete` | Bearer | Tandai bab selesai (`mastered`), buka bab berikutnya, tambah XP. |
| `POST` | `/lessons/:id/feynman-check` | Bearer | Body: `{ "explanation": "..." }`. Return `{ "score", "passed", "feedback" }` (Workers AI + fallback). |

---

## 4. Latihan — Mistake Vault & Exam Simulator
| Method | Endpoint | Auth | Request Body / Query |
| :--- | :--- | :---: | :--- |
| `GET` | `/mistakes` | Bearer | Daftar soal salah (Mistake Vault) yang belum selesai. |
| `POST` | `/mistakes` | Bearer | `{ "subject", "chapter", "questionPreview", "userAnswer", "correctAnswer?", "aruExplanation?" }` |
| `POST` | `/mistakes/:id/explain` | Bearer | Meminta penjelasan singkat & ramah dari AI Mentor Aru. |
| `POST` | `/mistakes/:id/review` | Bearer | `{ "resolved": true }` |
| `GET` | `/exams` | Publik | Daftar paket ujian beserta jumlah soal & durasi. |
| `GET` | `/exams/history` | Bearer | Rata-rata skor & riwayat sesi ujian user. |
| `GET` | `/exams/:id` | Publik | Detail paket + daftar soal (`aruEnabled: false`). |
| `POST` | `/exams/:id/submit` | Bearer | `{ "answers": [{ "questionNumber": 1, "selectedIndex": 1 }], "durationSeconds": 840 }`. Soal salah **otomatis** masuk Mistake Vault! |

---

## 5. Fitur Baru (Sinkronisasi Commit `713a3dc`)

### Bank Rumus (`Formula Bank`)
| Method | Endpoint | Auth | Query |
| :--- | :--- | :---: | :--- |
| `GET` | `/formulas` | Publik | Opsional `?category=Matematika\|Fisika\|Kimia\|Ekonomi\|RPL` dan `?q=kata_kunci` |

### Misi Mingguan (`Weekly Quests`)
| Method | Endpoint | Auth | Body |
| :--- | :--- | :---: | :--- |
| `GET` | `/quests` | Bearer | Daftar misi + progres user & status `isCompleted` / `claimed` |
| `POST` | `/quests/:id/progress` | Bearer | `{ "delta": 1 }` |
| `POST` | `/quests/:id/claim` | Bearer | — (Menambah `rewardXp` ke saldo user, cegah klaim ganda `409`) |

### Jadwal Belajar (`Study Planner`)
| Method | Endpoint | Auth | Body |
| :--- | :--- | :---: | :--- |
| `GET` | `/study-plans` | Bearer | Mengembalikan `plans` terkelompok per hari (`Sen`..`Min`) & array `items`. |
| `POST` | `/study-plans` | Bearer | `{ "dayCode": "Sen", "subject": "Matematika", "topic": "Persamaan Kuadrat", "time": "19:30" }` |
| `PATCH` | `/study-plans/:id` | Bearer | `{ "done": true, "time?": "...", "topic?": "..." }` |
| `DELETE` | `/study-plans/:id` | Bearer | Hapus jadwal |

### Grup Belajar / Kelas (`Study Groups`)
| Method | Endpoint | Auth | Body |
| :--- | :--- | :---: | :--- |
| `GET` | `/study-groups` | Bearer | Daftar grup yang diikuti user beserta peringkat anggota (`members`) |
| `POST` | `/study-groups` | Bearer | `{ "name": "Pejuang UTBK", "subject": "Matematika" }` → mengembalikan kode unik 5 karakter |
| `POST` | `/study-groups/join` | Bearer | `{ "code": "RPL2A" }` |
| `DELETE` | `/study-groups/:code/leave` | Bearer | Keluar dari grup |

### Catatan Inline per Paragraf (`Text Lesson Notes`)
| Method | Endpoint | Auth | Body |
| :--- | :--- | :---: | :--- |
| `GET` | `/notes` | Bearer | Map `{ "lessonId:paragraphIdx": "isi catatan" }` |
| `PUT` | `/notes` | Bearer | `{ "noteKey": "m2:0", "content": "Ingat syarat a ≠ 0" }` *(kirim `content: ""` untuk menghapus)* |
| `DELETE` | `/notes/:noteKey` | Bearer | Hapus catatan |

### Toko XP (`XP Shop`)
| Method | Endpoint | Auth | Body |
| :--- | :--- | :---: | :--- |
| `GET` | `/shop` | Bearer | Saldo XP, katalog tema/frame/Streak Freeze, dan daftar item yang sudah dimiliki (`owned`) |
| `POST` | `/shop/purchase` | Bearer | `{ "itemId": "theme-emerald" \| "frame-neon" \| "freeze-1" }` |
| `POST` | `/shop/equip` | Bearer | `{ "accentTheme?": "Emerald", "avatarFrame?": "Neon Cobalt" }` |

### Sertifikat & Share Card
| Method | Endpoint | Auth | Deskripsi |
| :--- | :--- | :---: | :--- |
| `GET` | `/certificates` | Bearer | Mengembalikan `recipientName`, `completedSubjects`, dan status `unlocked` per mapel untuk render/unduh PNG sertifikat & share card di perangkat. |

---

## 6. Retensi, Leaderboard, Bookmarks, Notifikasi & AI Mentor
| Method | Endpoint | Auth | Deskripsi |
| :--- | :--- | :---: | :--- |
| `GET` | `/streak` | Bearer | Status streak, sisa freeze, & misi pemulihan |
| `POST` | `/streak/freeze` | Bearer | Pakai 1 kuota Streak Freeze |
| `POST` | `/streak/recovery` | Bearer | `{ "completedQuestions": 1 }` |
| `GET` / `POST` | `/focus-sessions` | Bearer | Riwayat & simpan sesi Pomodoro 25/5 |
| `GET` / `POST` | `/study-buddy/challenges` | Bearer | Riwayat & buat tantangan 1v1 |
| `GET` | `/leaderboard?period=weekly\|monthly` | Publik | Peringkat Liga Cobalt |
| `GET` / `POST` / `DELETE` | `/bookmarks` | Bearer | Daftar, tambah, & hapus bookmark materi/rumus |
| `GET` | `/notifications` | Bearer | Daftar notifikasi user |
| `POST` | `/notifications/read-all` | Bearer | Tandai semua notifikasi dibaca |
| `POST` | `/ai/chat` | Bearer | `{ "message", "subject?", "history?" }` (Workers AI) |

---

## 7. Admin API (`/admin/*` — Header `X-Admin-Key`)
- `GET /admin/stats` — Ringkasan operasional & analytics
- `GET /admin/users`, `PATCH /admin/users/:id`, `DELETE /admin/users/:id`
- `GET /admin/courses`, `POST /admin/courses`, `PUT /admin/courses/:id`, `DELETE /admin/courses/:id`
- `GET /admin/lessons`, `POST /admin/lessons`, `PUT /admin/lessons/:id`, `DELETE /admin/lessons/:id`
- `GET /admin/exams`, `POST /admin/exams`, `PUT /admin/exams/:id`, `DELETE /admin/exams/:id`
- `GET /admin/exams/:id/questions`, `POST /admin/exams/:id/questions`, `PUT /admin/questions/:id`, `DELETE /admin/questions/:id`
- `GET /admin/mistakes`, `DELETE /admin/mistakes/:id`
- `GET /admin/activity` — Riwayat ujian, focus mode, study buddy
- `POST /admin/notifications/broadcast` — Kirim notifikasi ke semua atau 1 user

---

## Migrasi & Deploy
```bash
cd backend
npm run typecheck
npm run db:migrate:remote
npm run deploy
```
