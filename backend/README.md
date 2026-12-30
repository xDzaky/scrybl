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

## 2. Autentikasi, Email OTP (Brevo), Profil & Pengaturan
| Method | Endpoint | Auth | Request Body | Response / Catatan |
| :--- | :--- | :---: | :--- | :--- |
| `POST` | `/auth/register` | Publik | `{ "email", "password", "displayName", "studyGoal?" }` | `{ "token", "user" }` (`201`). Simpan `token` untuk header `Bearer`. |
| `POST` | `/auth/login` | Publik | `{ "email", "password" }` | `{ "token", "user" }` |
| `POST` | `/auth/forgot-password` | Publik | `{ "email" }` | Kirim **OTP 6 digit** ke email via **Brevo Transactional Email** (berlaku 10 menit, cooldown 60 detik). Return `{ "ok": true, "email", "purpose": "reset_password", "otpLength": 6, "expiresInSeconds": 600, "messageId", "message" }`. Jika email belum terdaftar → `404`. |
| `POST` | `/auth/verify-reset-otp` | Publik | `{ "email", "otp" }` | Cek OTP reset password (maks 5 percobaan). Return `{ "ok": true, "resetToken", "expiresInSeconds": 900, "message" }`. |
| `POST` | `/auth/reset-password` | Publik | `{ "email", "newPassword", "resetToken" }` *(atau `{ "email", "newPassword", "otp" }`)* | Update password baru (min. 8 karakter) dan hanguskan OTP agar tidak bisa dipakai ulang. |
| `POST` | `/auth/send-otp` | Publik | `{ "email", "purpose": "email_verify" \| "two_factor" \| "reset_password" }` | Endpoint OTP reusable via Brevo untuk verifikasi email & 2FA. |
| `POST` | `/auth/verify-otp` | Publik | `{ "email", "otp", "purpose" }` | Verifikasi OTP (`email_verify` otomatis menyetel `users.email_verified = 1`). |
| `GET` | `/me` | Bearer | — | Profil lengkap (`username`, `school`, `phone`, `avatarUrl`, `favoriteSubjects`, XP, `streakDays`, `streakFreezeCount`, tema & frame terpakai/terbuka, `completedSubjects`, `unreadNotifications`, `settings`). |
| `PATCH` | `/me` | Bearer | `{ "displayName?", "username?", "school?", "phone?", "avatarUrl?", "studyGoal?", "favoriteSubjects?" }` | Update sebagian profil user. |
| `PATCH` | `/me/settings` | Bearer | `{ "dailyReminder?", "reminderHour?", "reminderMinute?", "offlineWifiOnly?", "soundEffects?", "hapticFeedback?", "autoPlayNext?", "dataSaverMode?", "twoFactor?", "loginAlerts?", "showOnLeaderboard?", "shareProgress?", "homeWidgetEnabled?", "galleryAccessGranted?", "selectedLanguage?" }` | Sinkronisasi seluruh toggle pengaturan real-time + status izin galeri. |

### Alur Integrasi Reset Password OTP di Flutter (`ForgotPasswordScreen`)
Frontend **tidak perlu** memegang API key Brevo — cukup panggil endpoint backend `https://scrybl-admin.pages.dev/api`:

1. **Tahap 1 — Minta OTP ke Email:**
   ```http
   POST /auth/forgot-password
   { "email": "user@email.com" }
   ```
   → Server mengirim email berisi kode **6 digit** (TTL **10 menit**, jeda kirim ulang **60 detik**).
2. **Tahap 2 — Verifikasi OTP (direkomendasikan 3 tahap):**
   ```http
   POST /auth/verify-reset-otp
   { "email": "user@email.com", "otp": "123456" }
   ```
   → Return `{ "ok": true, "resetToken": "..." }`.
3. **Tahap 3 — Simpan Password Baru:**
   ```http
   POST /auth/reset-password
   { "email": "user@email.com", "resetToken": "...", "newPassword": "PasswordBaru123" }
   ```
   *(Jika ingin tetap **2 tahap** seperti UI saat ini, cukup kirim langsung `{ "email", "otp", "newPassword" }` ke `/auth/reset-password`!)*

**Kode Error OTP yang Perlu Ditangani UI:**
| HTTP | `error` | Arti |
| :---: | :--- | :--- |
| `400` | `InvalidOtp` | Kode OTP salah (lihat sisa percobaan di `message`) |
| `400` | `OtpExpired` | Kode sudah lewat 10 menit — tampilkan tombol kirim ulang |
| `400` | `OtpNotFound` / `OtpUsed` | Belum minta OTP atau kode sudah pernah dipakai |
| `404` | `NotFound` | Email belum terdaftar (pada `/auth/forgot-password`) |
| `429` | `TooManyRequests` / `OtpLocked` | Cooldown 60 detik atau terlalu banyak salah input |
| `502` | `EmailDeliveryFailed` | Brevo menolak pengiriman (cek sender/IP di dashboard Brevo) |

> **Konfigurasi Brevo (`BREVO_API_KEY`):** API key **sudah aktif** terpasang sebagai **Cloudflare Worker Secret** (`BREVO_API_KEY` & `BREVO_SENDER_EMAIL=dzkyazhar29@gmail.com`) dan disimpan lokal di `backend/.dev.vars` (gitignored). Sengaja tidak di-commit ke Git agar tidak otomatis dicabut (*revoked*) oleh secret scanner Brevo/GitHub.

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

## 7. Admin API (`/admin/*` — Untuk Dashboard, Tim, & AI Agent)

Seluruh data di database D1 bisa di-**CRUD langsung lewat API** menggunakan **`X-Admin-Key`** — sehingga **tim atau AI agent** (Claude Code, Antigravity, Cursor, script, atau Postman) bisa langsung menambah/mengedit data dengan cepat tanpa harus klik manual di Web Admin Dashboard.

### Base URL & Header Wajib
```http
Base URL: https://scrybl-admin.pages.dev/api
X-Admin-Key: <ADMIN_API_KEY_DARI_WRANGLER_SECRET>
Content-Type: application/json
```

> **Catatan Keamanan:** Key di atas disiapkan untuk memudahkan kolaborasi tim & AI agent selama tahap pengembangan. Jika repo bersifat publik dan aplikasi mulai rilis ke publik, rotasi key kapan saja lewat `cd backend && wrangler secret put ADMIN_API_KEY`.

### Daftar Lengkap Admin CRUD Endpoints
| Resource | Endpoints | Kegunaan |
| :--- | :--- | :--- |
| **Overview** | `GET /admin/stats` | Ringkasan total user, mapel, materi, ujian, mistakes, & top learners |
| **Mata Pelajaran** | `GET /admin/courses`, `POST /admin/courses`, `PUT /admin/courses/:id`, `DELETE /admin/courses/:id` | Tambah/edit/publish/hapus 12+ mapel & pose Aru |
| **Materi (Teks & Video)** | `GET /admin/lessons?courseId=...`, `POST /admin/lessons`, `PUT /admin/lessons/:id`, `DELETE /admin/lessons/:id` | Tambah/edit isi materi, rumus, highlight Tap-to-Explain, hint Aru, atau URL video |
| **Ujian & Bank Soal** | `GET/POST /admin/exams`, `PUT/DELETE /admin/exams/:id`, `GET/POST /admin/exams/:id/questions`, `PUT/DELETE /admin/questions/:id` | Kelola paket Exam Simulator & soal pilihan ganda |
| **Bank Rumus** | `GET/POST /admin/formulas`, `PUT/DELETE /admin/formulas/:id` | Tambah/edit/hapus rumus per kategori (`Matematika`, `Fisika`, `Kimia`, `Ekonomi`, `RPL`, dll.) |
| **Misi Mingguan** | `GET/POST /admin/quests`, `PUT/DELETE /admin/quests/:id` | Tambah/edit/aktifkan/hapus misi mingguan & reward XP |
| **Toko XP** | `GET/POST /admin/shop`, `PUT/DELETE /admin/shop/:id` | Tambah/edit tema aksen, bingkai avatar, & Streak Freeze |
| **Sertifikat Siswa** | `GET /admin/certificates`, `POST /admin/certificates/grant`, `POST /admin/certificates/revoke` | Terbitkan atau cabut sertifikat kelulusan per mapel (otomatis kirim notifikasi) |
| **Grup Belajar** | `GET/POST /admin/study-groups`, `DELETE /admin/study-groups/:code` | Buat/hapus kode kelas & pantau anggota |
| **Akun Pengguna** | `GET /admin/users`, `PATCH /admin/users/:id`, `DELETE /admin/users/:id` | Cek akun, ubah role (`student`/`admin`), profil, XP, & streak |
| **Mistakes & Aktivitas** | `GET /admin/mistakes`, `DELETE /admin/mistakes/:id`, `GET /admin/activity` | Monitor Mistake Vault, riwayat ujian, Focus Mode, & Study Buddy |
| **Broadcast Notifikasi** | `POST /admin/notifications/broadcast` | Kirim notifikasi ke semua siswa atau `userId` tertentu |

### Contoh Cepat untuk AI Agent / Script (`curl`)

Setel variabel di terminal lokal tim / AI agent:
```bash
export SCRYBL_API="https://scrybl-admin.pages.dev/api"
export SCRYBL_ADMIN_KEY="<ADMIN_API_KEY_DARI_WRANGLER_SECRET>"
```

#### A. Membaca Data (`GET`)
```bash
# Cek status API & D1 (Publik)
curl "$SCRYBL_API/health"

# Ambil daftar 12 mata pelajaran & Bank Rumus (Publik)
curl "$SCRYBL_API/courses"
curl "$SCRYBL_API/formulas"

# Ambil statistik dashboard, daftar mapel (termasuk draft), materi, ujian, akun, & sertifikat (Admin)
curl -H "X-Admin-Key: $SCRYBL_ADMIN_KEY" "$SCRYBL_API/admin/stats"
curl -H "X-Admin-Key: $SCRYBL_ADMIN_KEY" "$SCRYBL_API/admin/courses"
curl -H "X-Admin-Key: $SCRYBL_ADMIN_KEY" "$SCRYBL_API/admin/lessons?courseId=course-math"
curl -H "X-Admin-Key: $SCRYBL_ADMIN_KEY" "$SCRYBL_API/admin/exams"
curl -H "X-Admin-Key: $SCRYBL_ADMIN_KEY" "$SCRYBL_API/admin/exams/exam-math-1/questions"
curl -H "X-Admin-Key: $SCRYBL_ADMIN_KEY" "$SCRYBL_API/admin/formulas"
curl -H "X-Admin-Key: $SCRYBL_ADMIN_KEY" "$SCRYBL_API/admin/quests"
curl -H "X-Admin-Key: $SCRYBL_ADMIN_KEY" "$SCRYBL_API/admin/shop"
curl -H "X-Admin-Key: $SCRYBL_ADMIN_KEY" "$SCRYBL_API/admin/certificates"
curl -H "X-Admin-Key: $SCRYBL_ADMIN_KEY" "$SCRYBL_API/admin/study-groups"
curl -H "X-Admin-Key: $SCRYBL_ADMIN_KEY" "$SCRYBL_API/admin/users"
```

#### B. Menambah / Mengedit Data (`POST` / `PUT`)

**1. Tambah Mata Pelajaran baru:**
```bash
curl -X POST "$SCRYBL_API/admin/courses" \
  -H "X-Admin-Key: $SCRYBL_ADMIN_KEY" \
  -H "Content-Type: application/json" \
  -d '{"title":"Biologi","subtitle":"Sel, Genetika & Ekosistem","aruPose":"science","sortOrder":13,"isPublished":true}'
```

**2. Tambah / Edit Materi Teks (atau Video):**
```bash
curl -X POST "$SCRYBL_API/admin/lessons" \
  -H "X-Admin-Key: $SCRYBL_ADMIN_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "courseId": "course-math",
    "title": "Pertidaksamaan Kuadrat",
    "subtitle": "Garis Bilangan & Interval",
    "type": "text",
    "bodyMarkdown": "Tentukan akar pembuat nol terlebih dahulu lalu uji tanda pada garis bilangan.",
    "formula": "ax² + bx + c > 0",
    "highlightText": "Uji titik x = 0 untuk cek tanda interval",
    "tapExplainAnalogy": "Seperti mengecek suhu di tiap ruangan untuk tahu mana yang positif dan negatif.",
    "aruHint": "Jangan lupa periksa apakah tanda > atau ≥ (bulatan kosong vs penuh).",
    "sortOrder": 5,
    "xpReward": 45
  }'
```

**3. Tambah Rumus ke Bank Rumus:**
```bash
curl -X POST "$SCRYBL_API/admin/formulas" \
  -H "X-Admin-Key: $SCRYBL_ADMIN_KEY" \
  -H "Content-Type: application/json" \
  -d '{"category":"Fisika","title":"Usaha","formula":"W = F · s · cos θ","note":"Satuan SI usaha adalah Joule (J)."}'
```

**4. Terbitkan Sertifikat untuk Siswa:**
```bash
curl -X POST "$SCRYBL_API/admin/certificates/grant" \
  -H "X-Admin-Key: $SCRYBL_ADMIN_KEY" \
  -H "Content-Type: application/json" \
  -d '{"userId":"<USER_ID>","subject":"Matematika"}'
```

**5. Broadcast Notifikasi ke Semua Siswa:**
```bash
curl -X POST "$SCRYBL_API/admin/notifications/broadcast" \
  -H "X-Admin-Key: $SCRYBL_ADMIN_KEY" \
  -H "Content-Type: application/json" \
  -d '{"title":"Materi Baru Tersedia!","body":"Cek bab Pertidaksamaan Kuadrat di Matematika sekarang."}'
```

---

## Migrasi & Deploy
```bash
cd backend
npm run typecheck
npm run db:migrate:remote
npm run deploy
```
