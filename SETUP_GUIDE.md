# Portal Berita - Setup Guide

Panduan lengkap untuk setup dan menjalankan aplikasi Portal Berita dari awal.

---

## 📋 Requirements

### Backend Requirements
- PHP >= 8.0
- Composer
- MySQL >= 5.7
- Apache/Nginx (atau php artisan serve)

### Frontend Requirements
- Flutter SDK >= 3.0.0
- Dart SDK >= 2.17.0
- Android Studio / VS Code
- Android Emulator / Physical Device

---

## 🔧 SETUP BACKEND (Laravel API)

### Step 1: Setup Database

1. Buka MySQL CLI atau phpMyAdmin
```bash
mysql -u root -p
```

2. Buat database baru
```sql
CREATE DATABASE portal_berita2;
exit;
```

### Step 2: Konfigurasi Environment

1. Masuk ke folder backend
```bash
cd portal_berita2_api
```

2. Copy file .env.example (jika belum ada .env)
```bash
copy .env.example .env
```

3. Edit file `.env` dan sesuaikan konfigurasi database:
```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=portal_berita2
DB_USERNAME=root
DB_PASSWORD=
```

4. Generate application key
```bash
php artisan key:generate
```

### Step 3: Install Dependencies

1. Install PHP dependencies
```bash
composer install
```

2. Install Laravel Passport (untuk authentication)
```bash
composer require laravel/passport --ignore-platform-req=ext-sodium
```

3. Install Passport keys
```bash
php artisan passport:install
```

**Note:** Simpan Client ID dan Client Secret yang muncul (optional, sudah auto-configured)

### Step 4: Database Migration & Seeding

1. Jalankan migrations untuk membuat tabel
```bash
php artisan migrate
```

Tabel yang dibuat:
- users
- password_reset_tokens
- oauth_* (Passport tables)
- news
- comments
- favorites

2. Jalankan seeder untuk data sample
```bash
php artisan db:seed
```

Data yang dibuat:
- 10 users (admin@example.com, user1@example.com - user9@example.com)
- 8 news articles (berbagai kategori)
- ~30 comments
- Random favorites

**Default Password untuk semua user:** `password`

### Step 5: Jalankan Server

```bash
php artisan serve
```

Server akan berjalan di: `http://127.0.0.1:8000`

Cek API dengan browser:
- http://127.0.0.1:8000/api/news (harus return JSON dengan list berita)

**Backend Setup Complete! ✅**

---

## 📱 SETUP FRONTEND (Flutter App)

### Step 1: Install Flutter Dependencies

1. Masuk ke folder root project
```bash
cd c:\portal_berita
```

2. Install dependencies dari pubspec.yaml
```bash
flutter pub get
```

Dependencies yang diinstall:
- provider (state management)
- http (API calls)
- shared_preferences (local storage)
- cached_network_image (image caching)
- google_fonts (Poppins font)
- timeago (time formatting)

### Step 2: Konfigurasi API URL

File sudah dikonfigurasi dengan benar di `lib/utils/api_constants.dart`:

```dart
static const String baseUrl = 'http://10.0.2.2:8000/api';
```

**Note:** 
- `10.0.2.2` adalah special IP untuk Android Emulator mengakses localhost
- Jika menggunakan physical device, ganti dengan IP komputer Anda (misal `http://192.168.1.100:8000/api`)
- Untuk iOS Simulator, gunakan `http://127.0.0.1:8000/api`

### Step 3: Check Connected Devices

```bash
flutter devices
```

Output contoh:
```
Android SDK built for x86 (mobile) • emulator-5554 • android-x86 • Android 11 (API 30)
```

### Step 4: Run Application

**Opsi 1: Run dengan Flutter Command**
```bash
flutter run
```

**Opsi 2: Run di specific device**
```bash
flutter run -d emulator-5554
```

**Opsi 3: Run dengan VS Code**
- Buka project di VS Code
- Pastikan device sudah dipilih di status bar (kanan bawah)
- Tekan F5 atau Run > Start Debugging

**Opsi 4: Run dengan Android Studio**
- Buka project di Android Studio
- Pilih device/emulator
- Klik tombol Run (▶️)

### Step 5: First Launch

Aplikasi akan membuka Splash Screen, lalu redirect ke Login Screen.

**Login dengan credentials:**
```
Email: admin@example.com
Password: password
```

**Frontend Setup Complete! ✅**

---

## 🧪 TESTING APLIKASI

### Test Flow 1: Authentication

1. **Register User Baru**
   - Di Login Screen, tap "Don't have an account? Register"
   - Isi form: Name, Email, Password, Confirm Password
   - Tap "Register"
   - Otomatis login dan masuk Home Screen

2. **Logout dan Login**
   - Masuk ke Profile tab
   - Scroll ke bawah, tap tombol "Logout"
   - Confirm logout
   - Di Login Screen, masukkan credentials
   - Tap "Login"

### Test Flow 2: Browse News

1. **View All News**
   - Di Home tab, lihat list news
   - Scroll untuk load more (infinite scroll)
   - Pull down untuk refresh

2. **Filter by Category**
   - Tap category chips di atas list (Technology, Sports, dll)
   - List akan filter sesuai kategori

3. **Search News**
   - Tap search icon di AppBar
   - Ketik keyword (misal: "Breaking")
   - Tekan Enter atau tap search
   - Hasil pencarian muncul

### Test Flow 3: News Detail & Comments

1. **Open News Detail**
   - Tap salah satu news card
   - News Detail Screen terbuka
   - Lihat full content, image, author, date

2. **Add to Favorites**
   - Di News Detail, tap heart icon (floating button)
   - Icon berubah filled = added to favorites
   - Tap lagi untuk remove

3. **Add Comment**
   - Scroll ke bawah ke Comment Section
   - Tap text field "Write a comment..."
   - Ketik komentar
   - Tap send icon
   - Comment muncul di list

### Test Flow 4: Favorites

1. **View Favorites**
   - Masuk ke Favorites tab (bottom nav, icon heart)
   - Lihat list news yang sudah difavoritkan
   - Tap untuk buka detail
   - Pull down untuk refresh

2. **Remove from Favorites**
   - Buka news dari favorites
   - Tap heart icon untuk remove
   - Kembali ke Favorites tab
   - News sudah hilang dari list

### Test Flow 5: My Comments

1. **View My Comments**
   - Masuk ke Comments tab (bottom nav, icon chat)
   - Lihat semua komentar yang pernah dibuat
   - Swipe left pada comment untuk delete
   - Confirm delete

### Test Flow 6: Profile & Settings

1. **View Statistics**
   - Masuk ke Profile tab
   - Lihat 2 cards: Favorites count & Comments count

2. **Edit Profile**
   - Tap "Edit Profile"
   - Form edit terbuka (UI ready, belum connect API)
   - Fill form dan tap Save

3. **Toggle Settings**
   - Toggle Notifications on/off
   - Pilih Language (English, Bahasa Indonesia, dll)
   - Toggle Dark Mode on/off
   - Settings tersimpan di SharedPreferences

4. **Help & Support**
   - Tap "Help & Support"
   - Dialog dengan FAQ terbuka
   - Lihat contact support info

5. **About**
   - Tap "About"
   - Dialog dengan app info terbuka

---

## 🐛 TROUBLESHOOTING

### Problem 1: Connection Refused
**Error:** `SocketException: Connection refused`

**Solution:**
1. Pastikan Laravel server berjalan (`php artisan serve`)
2. Check API URL di `lib/utils/api_constants.dart`
   - Emulator: `http://10.0.2.2:8000/api`
   - Physical Device: `http://192.168.x.x:8000/api` (IP komputer)
   - iOS Simulator: `http://127.0.0.1:8000/api`

### Problem 2: Token Invalid/Expired
**Error:** 401 Unauthorized

**Solution:**
1. Logout dari aplikasi
2. Login ulang untuk dapat token baru
3. Atau clear app data: `flutter run --clear`

### Problem 3: Database Error
**Error:** SQLSTATE[HY000] [1049] Unknown database

**Solution:**
1. Pastikan database sudah dibuat
2. Check konfigurasi .env
3. Run `php artisan migrate` lagi

### Problem 4: Passport Not Working
**Error:** RuntimeException: Passport keys not found

**Solution:**
```bash
php artisan passport:install --force
```

### Problem 5: Flutter Build Error
**Error:** Gradle build failed

**Solution:**
```bash
flutter clean
flutter pub get
flutter run
```

### Problem 6: Images Not Loading
**Error:** Network image error

**Solution:**
1. Check internet connection
2. Picsum.photos mungkin down, tunggu beberapa menit
3. Atau ganti image URL di NewsSeeder.php

### Problem 7: Hot Reload Not Working
**Solution:**
```bash
# Stop app dan run ulang
r (hot reload)
R (hot restart)
```

---

## 📊 DATABASE SCHEMA

### Users Table
```sql
id (Primary Key, Auto Increment)
name (VARCHAR 255)
email (VARCHAR 255, Unique)
password (VARCHAR 255, Hashed)
created_at (TIMESTAMP)
updated_at (TIMESTAMP)
```

### News Table
```sql
id (Primary Key, Auto Increment)
title (VARCHAR 255)
content (TEXT)
category (ENUM: technology, sports, entertainment, business, health, science, politics, world)
image_url (VARCHAR 255)
author_id (Foreign Key -> users.id)
published_at (TIMESTAMP)
created_at (TIMESTAMP)
updated_at (TIMESTAMP)

INDEX on (category)
INDEX on (author_id)
FOREIGN KEY (author_id) REFERENCES users(id) ON DELETE CASCADE
```

### Comments Table
```sql
id (Primary Key, Auto Increment)
news_id (Foreign Key -> news.id)
user_id (Foreign Key -> users.id)
content (TEXT)
created_at (TIMESTAMP)
updated_at (TIMESTAMP)

INDEX on (news_id)
INDEX on (user_id)
FOREIGN KEY (news_id) REFERENCES news(id) ON DELETE CASCADE
FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
```

### Favorites Table
```sql
id (Primary Key, Auto Increment)
news_id (Foreign Key -> news.id)
user_id (Foreign Key -> users.id)
created_at (TIMESTAMP)
updated_at (TIMESTAMP)

UNIQUE (news_id, user_id)
INDEX on (user_id)
FOREIGN KEY (news_id) REFERENCES news(id) ON DELETE CASCADE
FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
```

---

## 🔒 SECURITY CHECKLIST

- ✅ Password hashing dengan bcrypt
- ✅ JWT token untuk authentication
- ✅ CSRF protection (Laravel)
- ✅ SQL Injection prevention (Eloquent ORM)
- ✅ XSS prevention (input sanitization)
- ✅ Authorization checks (user can only edit own data)
- ✅ Rate limiting on API endpoints
- ✅ HTTPS ready (configure in production)

---

## 🚀 DEPLOYMENT (Production)

### Backend Deployment

1. **Setup Production Server**
   - VPS dengan PHP, MySQL, Nginx/Apache
   - Install Composer, PHP extensions

2. **Upload Code**
   ```bash
   git clone <repository>
   cd portal_berita2_api
   composer install --optimize-autoloader --no-dev
   ```

3. **Environment Configuration**
   ```bash
   cp .env.example .env
   php artisan key:generate
   php artisan passport:install
   ```

   Edit .env untuk production:
   ```env
   APP_ENV=production
   APP_DEBUG=false
   APP_URL=https://api.yoursite.com
   
   DB_HOST=production_db_host
   DB_DATABASE=production_db_name
   DB_USERNAME=production_db_user
   DB_PASSWORD=production_db_password
   ```

4. **Database Migration**
   ```bash
   php artisan migrate --force
   php artisan db:seed --force
   ```

5. **Optimize**
   ```bash
   php artisan config:cache
   php artisan route:cache
   php artisan view:cache
   ```

6. **Setup Web Server**
   - Point document root ke `/public`
   - Enable HTTPS dengan SSL certificate
   - Configure CORS for production domain

### Frontend Deployment

1. **Update API URL**
   File: `lib/utils/api_constants.dart`
   ```dart
   static const String baseUrl = 'https://api.yoursite.com/api';
   ```

2. **Build APK**
   ```bash
   flutter build apk --release
   ```
   APK location: `build/app/outputs/flutter-apk/app-release.apk`

3. **Build App Bundle (Google Play)**
   ```bash
   flutter build appbundle --release
   ```
   AAB location: `build/app/outputs/bundle/release/app-release.aab`

4. **Build iOS App**
   ```bash
   flutter build ios --release
   ```

5. **Upload to Store**
   - Google Play Store (Android)
   - Apple App Store (iOS)

---

## 📞 SUPPORT

Jika mengalami masalah:

1. Check error log:
   - Laravel: `portal_berita2_api/storage/logs/laravel.log`
   - Flutter: Console output saat run

2. Pastikan semua requirements terpenuhi

3. Jalankan command berikut untuk diagnostic:
   ```bash
   # Laravel
   php artisan --version
   php artisan route:list
   
   # Flutter
   flutter doctor
   flutter doctor -v
   ```

---

**Setup Guide Version:** 1.0  
**Last Updated:** December 2025
