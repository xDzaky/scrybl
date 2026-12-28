# Backend — Scrybl API

Folder ini disiapkan untuk tim **Backend**.

## Kontrak Endpoint Awal (Diselaraskan dengan `mobile/lib/core/config/api_config.dart`)
- `POST /auth/login` & `POST /auth/register`
- `GET /courses` & `GET /courses/{id}/mastery-path`
- `GET /lessons/{id}` (membedakan `type: "text" | "video"`)
- `POST /lessons/{id}/feynman-check`
- `GET /mistakes` & `POST /mistakes/{id}/explain`
- `GET /exams/{id}` & `POST /exams/{id}/submit`
- `GET /streak` & `POST /streak/freeze`
- `POST /focus-sessions`
- `GET /study-buddy/challenges`
