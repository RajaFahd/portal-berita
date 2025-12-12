# Cara Menjalankan Portal Berita

## 🚀 Quick Start

### 1. Setup Database
Buat database MySQL terlebih dahulu:
```sql
CREATE DATABASE portal_berita2 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

### 2. Jalankan Laravel Backend
```bash
# Di terminal pertama
cd portal_berita2_api
php artisan migrate
php artisan db:seed
php artisan serve
```

Laravel akan berjalan di `http://127.0.0.1:8000`

### 3. Jalankan Flutter App
```bash
# Di terminal kedua
cd c:\portal_berita
flutter run
```

Pilih device (emulator/simulator) yang ingin digunakan.

## 📱 Login Credentials

Gunakan akun test berikut untuk login:
```
Email: admin@example.com
Password: password
```

atau
```
Email: john@example.com
Password: password
```

## ✨ Fitur Aplikasi

1. **Home** - Browse semua berita dengan:
   - Filter kategori (Teknologi, Politik, Olahraga, Ekonomi, Hiburan)
   - Search berita
   - Pull to refresh
   - Infinite scroll pagination
   
2. **Favorites** - Lihat berita yang di-bookmark
   - Toggle favorite dengan icon heart
   - Sync otomatis dengan server

3. **Comments** - Lihat semua komentar yang pernah dibuat
   - Hapus komentar
   - Navigasi ke artikel yang dikomentari

4. **Profile** - Kelola profil user
   - Lihat info user
   - Logout

## 🎨 Design Highlights

- Material Design 3
- Google Fonts (Poppins)
- Smooth animations & transitions
- Responsive layout
- Professional color scheme
- Cached network images
- Bottom navigation

## 🔧 Troubleshooting

### Laravel Error: "Unknown database"
Pastikan database sudah dibuat di MySQL

### Flutter Error: Connection refused
Pastikan Laravel server sudah berjalan di port 8000

### Flutter Error: Token tidak valid
Logout dan login ulang untuk mendapatkan token baru

## 📦 Struktur Project

```
portal_berita/
├── lib/
│   ├── models/          # Data models
│   ├── providers/       # State management
│   ├── screens/         # UI screens
│   ├── services/        # API services
│   ├── utils/           # Constants & theme
│   ├── widgets/         # Reusable widgets
│   └── main.dart
│
└── portal_berita2_api/
    ├── app/
    │   ├── Http/Controllers/Api/
    │   └── Models/
    ├── database/
    │   ├── migrations/
    │   └── seeders/
    └── routes/
        └── api.php
```

## 🎯 API Endpoints

Semua endpoint API tersedia di: `http://127.0.0.1:8000/api`

Lihat file `SETUP_INSTRUCTIONS.md` untuk dokumentasi lengkap API.

## 📝 Catatan

- Backend menggunakan Laravel Passport untuk authentication
- Frontend menggunakan Provider untuk state management
- Token disimpan di SharedPreferences
- Gambar di-cache menggunakan CachedNetworkImage

Selamat mencoba! 🎉
