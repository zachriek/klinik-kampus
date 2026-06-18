# Campus Clinic 🏥

**Sistem Antrian dan Reservasi Klinik Kampus** berbasis web & mobile dengan arsitektur modern yang memisahkan **Backend (Laravel)**, **Frontend (React)**, dan **Mobile (Flutter)**. Sistem ini disusun sebagai tugas akhir mata kuliah **Web Framework** oleh **Kelompok 1 Ganjil**.

---

## 📋 Daftar Isi

- [Deskripsi](#-deskripsi)
- [Fitur Utama](#-fitur-utama)
- [Arsitektur Sistem](#-arsitektur-sistem)
- [Tech Stack](#-tech-stack)
- [Struktur Repository](#-struktur-repository)
- [Prasyarat](#-prasyarat)
- [Instalasi & Menjalankan](#-instalasi--menjalankan)
  - [Backend (Laravel)](#1-backend-laravel)
  - [Frontend (React)](#2-frontend-react)
  - [Mobile (Flutter)](#3-mobile-flutter)
- [Konfigurasi Environment](#-konfigurasi-environment)
- [Skema Database](#-skema-database)
- [Dokumentasi API](#-dokumentasi-api)
- [Role & Hak Akses](#-role--hak-akses)
- [Akun Demo (Seeder)](#-akun-demo-seeder)
- [Build untuk Production](#-build-untuk-production)
- [Deployment](#-deployment)
- [Tim Pengembang](#-tim-pengembang)

---

## 📖 Deskripsi

Campus Clinic adalah aplikasi untuk mengelola **antrian** dan **reservasi pasien** di klinik kampus. Pasien dapat mendaftar, memilih dokter, dan membuat reservasi secara online tanpa perlu antre fisik. Setiap reservasi otomatis mendapatkan **nomor antrian** berdasarkan dokter dan tanggal yang dipilih.

Aplikasi tersedia dalam dua kanal:

- **Web** — antarmuka React yang dapat diakses melalui browser.
- **Mobile** — aplikasi Flutter berbasis *WebView* yang membungkus situs web ke dalam aplikasi Android/iOS native.

Keduanya berbagi satu **REST API** yang sama dari backend Laravel.

---

## ✨ Fitur Utama

- **Autentikasi** — registrasi, login, dan logout berbasis token (Laravel Sanctum).
- **Manajemen Reservasi** — pasien membuat reservasi dengan memilih dokter, jenis layanan, dan tanggal.
- **Sistem Antrian Otomatis** — nomor antrian dihitung otomatis per dokter per tanggal.
- **Multi-Role** — dukungan empat peran: `patient`, `doctor`, `admin`, `staff`.
- **Dashboard per Role** — tampilan dashboard berbeda sesuai peran pengguna.
- **Daftar Dokter** — halaman publik untuk melihat dokter beserta spesialisasinya.
- **Update Status Pemeriksaan** — dokter/admin dapat mengubah status reservasi (`waiting`, `completed`, `cancelled`).
- **Aplikasi Mobile WebView** — dengan progress bar, navigasi (back/forward/reload), dan JavaScript aktif.

---

## 🏗 Arsitektur Sistem

```
┌──────────────────┐        ┌──────────────────┐
│   Mobile App     │        │    Web Browser   │
│  (Flutter        │        │   (React SPA)    │
│   WebView)       │        │                  │
└────────┬─────────┘        └────────┬─────────┘
         │  membungkus               │
         │  situs web                │ HTTP (Axios)
         └───────────┬───────────────┘
                     │
                     ▼
           ┌───────────────────┐
           │   REST API        │
           │  (Laravel 12 +    │
           │   Sanctum)        │
           └─────────┬─────────┘
                     │
                     ▼
           ┌───────────────────┐
           │   Database        │
           │  (SQLite/MySQL/   │
           │   PostgreSQL)     │
           └───────────────────┘
```

- **Frontend** memanggil API melalui Axios. Token autentikasi disimpan di `localStorage` dan dikirim sebagai header `Authorization: Bearer <token>`.
- **Mobile** tidak memanggil API secara langsung — ia menampilkan frontend web di dalam `WebView`.

---

## 🛠 Tech Stack

### Backend
| Komponen | Teknologi |
|----------|-----------|
| Framework | Laravel 12 |
| Bahasa | PHP ^8.2 |
| Autentikasi | Laravel Sanctum 4 |
| Database | SQLite (default) / MySQL / PostgreSQL |
| Tooling | Laravel Tinker, Pail, Pint, Sail |

### Frontend
| Komponen | Teknologi |
|----------|-----------|
| Library | React 18 |
| Build Tool | Vite 5 |
| Bahasa | TypeScript |
| Styling | Tailwind CSS 3 |
| Komponen UI | shadcn/ui (Radix UI) |
| Data Fetching | TanStack React Query |
| HTTP Client | Axios |
| Routing | React Router DOM 6 |
| Form & Validasi | React Hook Form + Zod |
| Ikon | Lucide React |

### Mobile
| Komponen | Teknologi |
|----------|-----------|
| Framework | Flutter (Dart SDK ^3.12) |
| WebView | `webview_flutter` ^4.14 |
| Desain | Material 3 |

---

## 📁 Struktur Repository

```
Campus-Clinic/
├── backend/                  # API Laravel
│   ├── app/
│   │   ├── Http/Controllers/ # AuthController, DoctorController, ReservationController, QueueController
│   │   └── Models/           # User, Reservation
│   ├── database/
│   │   ├── migrations/       # users, reservations, queues, dll.
│   │   └── seeders/          # DatabaseSeeder (akun demo + data dummy)
│   ├── routes/
│   │   ├── api.php           # Definisi REST API
│   │   └── web.php
│   └── composer.json
│
├── frontend/                 # Aplikasi web React
│   ├── src/
│   │   ├── components/
│   │   │   ├── dashboards/    # Admin/Doctor/Patient/Staff Dashboard
│   │   │   ├── queue/         # BookQueueDialog
│   │   │   └── ui/            # Komponen shadcn/ui
│   │   ├── contexts/         # AuthContext, QueueContext
│   │   ├── lib/api.ts        # Instance Axios + base URL
│   │   ├── pages/            # Index, Login, Register, Dashboard, Doctors, Services, FAQ, NotFound
│   │   └── App.tsx           # Routing utama
│   └── package.json
│
└── mobile/                   # Aplikasi mobile Flutter
    ├── lib/main.dart         # WebView yang membungkus frontend
    └── pubspec.yaml
```

---

## ✅ Prasyarat

| Tool | Versi minimal |
|------|---------------|
| PHP | >= 8.2 |
| Composer | terbaru |
| Node.js | >= 18 |
| npm / yarn | terbaru |
| Flutter SDK | >= 3.12 *(opsional, hanya untuk mobile)* |

---

## 🚀 Instalasi & Menjalankan

### 0. Clone Repository
```bash
git clone https://github.com/mohraihan00/Campus-Clinic.git
cd Campus-Clinic
```

### 1. Backend (Laravel)

```bash
cd backend

# Install dependencies PHP
composer install

# Salin file environment
cp .env.example .env

# Generate application key
php artisan key:generate

# (SQLite default) buat file database kosong jika belum ada
touch database/database.sqlite

# Jalankan migrasi database
php artisan migrate

# (Opsional) Jalankan seeder untuk akun demo & data dummy
php artisan db:seed

# Jalankan server backend
php artisan serve
```

Backend berjalan di: **`http://localhost:8000`** — API tersedia di **`http://localhost:8000/api`**.

> 💡 **Shortcut:** `composer run setup` menjalankan instalasi penuh (install, key:generate, migrate, build) sekaligus, dan `composer run dev` menjalankan server + queue + log + Vite secara paralel.

### 2. Frontend (React)

```bash
# Buka terminal baru
cd frontend

# Install dependencies
npm install

# Jalankan development server
npm run dev
```

Frontend berjalan di: **`http://localhost:5173`**

> ⚠️ **Penting:** Base URL API diatur di `src/lib/api.ts`. Secara default mengarah ke server production (`https://klinik.zachriek.my.id/api`). Untuk pengembangan lokal, ubah `baseURL` menjadi `http://localhost:8000/api`.

### 3. Mobile (Flutter)

```bash
cd mobile

# Install dependencies Dart
flutter pub get

# Jalankan di emulator / perangkat
flutter run
```

> ⚠️ Aplikasi mobile menampilkan situs web melalui WebView. URL target diatur pada konstanta `_initialUrl` di `lib/main.dart` (default: `https://klinik-fe-blush.vercel.app`). Ubah sesuai alamat frontend Anda bila perlu.

---

## ⚙️ Konfigurasi Environment

File `backend/.env` (berbasis `.env.example`):

| Variabel | Default | Keterangan |
|----------|---------|------------|
| `APP_NAME` | Laravel | Nama aplikasi |
| `APP_ENV` | local | Lingkungan (`local`/`production`) |
| `APP_KEY` | *(kosong)* | Diisi otomatis via `key:generate` |
| `APP_DEBUG` | true | Mode debug |
| `APP_URL` | http://localhost | URL backend |
| `DB_CONNECTION` | sqlite | Driver database (`sqlite`/`mysql`/`pgsql`) |
| `SESSION_DRIVER` | database | Penyimpanan session |

Untuk menggunakan **MySQL/PostgreSQL**, ubah `DB_CONNECTION` dan aktifkan baris `DB_HOST`, `DB_PORT`, `DB_DATABASE`, `DB_USERNAME`, `DB_PASSWORD`.

---

## 🗄 Skema Database

### Tabel `users`
| Kolom | Tipe | Keterangan |
|-------|------|------------|
| `id` | bigint | Primary key |
| `name` | string | Nama pengguna |
| `email` | string (unique) | Email login |
| `email_verified_at` | timestamp (nullable) | — |
| `password` | string | Hash password |
| `nim` | string (nullable) | NIM (untuk pasien mahasiswa) |
| `phone` | string (nullable) | Nomor telepon |
| `role` | enum | `patient` \| `doctor` \| `admin` \| `staff` (default `patient`) |
| `specialty` | string (nullable) | Spesialisasi (untuk dokter) |
| `timestamps` | — | created_at / updated_at |

### Tabel `reservations`
| Kolom | Tipe | Keterangan |
|-------|------|------------|
| `id` | bigint | Primary key |
| `user_id` | FK → users | Pasien pembuat reservasi |
| `doctor_id` | FK → users | Dokter yang dipilih |
| `service_type` | string | Jenis layanan |
| `reservation_date` | date | Tanggal reservasi |
| `queue_number` | integer | Nomor antrian (otomatis per dokter/tanggal) |
| `status` | enum | `waiting` \| `completed` \| `cancelled` (default `waiting`) |
| `timestamps` | — | created_at / updated_at |

**Relasi:** `User hasMany Reservation` (sebagai pasien & sebagai dokter); `Reservation belongsTo User` (`user`) dan `belongsTo User` (`doctor`).

---

## 🔌 Dokumentasi API

**Base URL (lokal):** `http://localhost:8000/api`
**Base URL (production):** `https://klinik.zachriek.my.id/api`

Semua request & response menggunakan format **JSON**. Endpoint terproteksi membutuhkan header:
```
Authorization: Bearer <token>
```

### Endpoint Publik

| Method | Endpoint | Deskripsi |
|--------|----------|-----------|
| `POST` | `/register` | Registrasi pengguna baru, mengembalikan `user` + `token` |
| `POST` | `/login` | Login, mengembalikan `user` + `token` |
| `GET`  | `/doctors` | Daftar seluruh dokter |
| `GET`  | `/health` | Health check (`{ "status": "ok" }`) |

### Endpoint Terproteksi (`auth:sanctum`)

| Method | Endpoint | Deskripsi |
|--------|----------|-----------|
| `POST` | `/logout` | Logout & hapus token aktif |
| `GET`  | `/user` | Data pengguna yang sedang login |
| `GET`  | `/reservations` | Daftar reservasi (difilter sesuai role) |
| `POST` | `/reservations` | Buat reservasi baru |
| `PUT`  | `/reservations/{reservation}` | Update status reservasi (dokter/admin) |

### Contoh Request

**Registrasi**
```http
POST /api/register
Content-Type: application/json

{
  "name": "Budi Pasien",
  "email": "budi@student.ac.id",
  "password": "rahasia123",
  "nim": "210101001",
  "phone": "081234567890",
  "role": "patient"
}
```

**Login**
```http
POST /api/login
Content-Type: application/json

{
  "email": "budi@student.ac.id",
  "password": "rahasia123"
}
```

**Buat Reservasi** *(perlu token)*
```http
POST /api/reservations
Authorization: Bearer <token>
Content-Type: application/json

{
  "doctor_id": 2,
  "service_type": "Pemeriksaan Umum",
  "reservation_date": "2026-06-20"
}
```
Response `201`:
```json
{
  "id": 15,
  "user_id": 8,
  "doctor_id": 2,
  "service_type": "Pemeriksaan Umum",
  "reservation_date": "2026-06-20",
  "queue_number": 3,
  "status": "waiting"
}
```

**Update Status** *(dokter/admin)*
```http
PUT /api/reservations/15
Authorization: Bearer <token>
Content-Type: application/json

{
  "status": "completed"
}
```

---

## 👥 Role & Hak Akses

| Role | Hak Akses |
|------|-----------|
| **patient** | Membuat reservasi, melihat reservasi miliknya sendiri |
| **doctor** | Melihat reservasi yang ditujukan kepadanya, mengubah status reservasi tersebut |
| **admin** | Melihat **seluruh** reservasi, mengubah status reservasi mana pun |
| **staff** | Melihat seluruh reservasi (operasional klinik) |

> Endpoint `GET /reservations` mengembalikan data yang berbeda tergantung role pengguna: admin & staff melihat semua, dokter melihat pasiennya, pasien melihat miliknya sendiri.

---

## 🔑 Akun Demo (Seeder)

Setelah menjalankan `php artisan db:seed`, akun berikut tersedia (password semua: **`password`**):

| Role | Email | Spesialisasi |
|------|-------|--------------|
| Admin | `admin@campusclinic.com` | — |
| Dokter | `jane@campusclinic.com` | Umum |
| Dokter | `ahmad@campusclinic.com` | Gigi |
| Dokter | `siti@campusclinic.com` | Anak |
| Dokter | `budi@campusclinic.com` | Penyakit Dalam |
| Dokter | `rina@campusclinic.com` | Kulit & Kelamin |
| Staff | `staff@campusclinic.com` | — |

Seeder juga membuat **20 pasien dummy** beserta **1–3 reservasi acak** untuk masing-masing.

---

## 📦 Build untuk Production

### Frontend
```bash
cd frontend
npm run build      # hasil di folder frontend/dist/
npm run preview    # pratinjau hasil build secara lokal
```

### Mobile
```bash
cd mobile
flutter build apk        # Android (APK)
flutter build appbundle  # Android (Play Store)
flutter build ios        # iOS (perlu macOS/Xcode)
```

### Backend
```bash
cd backend
php artisan config:cache
php artisan route:cache
php artisan migrate --force
```

---

## 🌐 Deployment

Instans production yang sedang berjalan:

| Layanan | URL |
|---------|-----|
| Backend API | `https://klinik.zachriek.my.id/api` |
| Frontend Web | `https://klinik-fe-blush.vercel.app` |

Frontend di-deploy ke **Vercel** dengan konfigurasi rewrite SPA (lihat `frontend/vercel.json`).

---

## 👨‍💻 Tim Pengembang

**Kelompok 1 Ganjil** — Tugas Akhir Mata Kuliah Web Framework.

---

> Dibuat dengan ❤️ untuk Campus Clinic.
