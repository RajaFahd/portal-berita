# Portal Berita - News Portal Application

A full-stack news portal application built with **Laravel 12** (Backend REST API with Passport authentication) and **Flutter** (Mobile Application).

## Features

### Backend (Laravel)
- ✅ RESTful API with Laravel Passport authentication
- ✅ User registration and login with JWT tokens
- ✅ News CRUD operations
- ✅ Comment system on news articles
- ✅ Favorite/bookmark news functionality
- ✅ Category filtering and search
- ✅ View counter for articles

### Frontend (Flutter)
- ✅ Beautiful and professional UI design
- ✅ Bottom navigation: Home, Favorites, Comments, Profile
- ✅ User authentication (Login/Register)
- ✅ Browse news articles with categories
- ✅ Search functionality
- ✅ Add/remove favorites
- ✅ Comment on news articles
- ✅ View comment history
- ✅ Responsive design with cached images

## Setup Instructions

### Backend Setup (Laravel)

1. **Navigate to Laravel directory**
   ```bash
   cd portal_berita2_api
   ```

2. **Install dependencies**
   ```bash
   composer install --ignore-platform-req=ext-sodium
   ```

3. **Configure environment**
   - Copy `.env.example` to `.env` if needed
   - Update database configuration in `.env`:
     ```
     DB_CONNECTION=mysql
     DB_HOST=127.0.0.1
     DB_PORT=3306
     DB_DATABASE=portal_berita2
     DB_USERNAME=root
     DB_PASSWORD=
     ```

4. **Create database**
   ```sql
   CREATE DATABASE portal_berita2 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```

5. **Run migrations**
   ```bash
   php artisan migrate
   ```

6. **Seed database with sample data**
   ```bash
   php artisan db:seed
   ```

7. **Start Laravel server**
   ```bash
   php artisan serve
   ```
   Server will run at: `http://127.0.0.1:8000`

### Frontend Setup (Flutter)

1. **Install dependencies**
   ```bash
   flutter pub get
   ```

2. **Update API URL (if needed)**
   Open `lib/utils/api_constants.dart` and update the baseUrl if your Laravel server runs on different port:
   ```dart
   static const String baseUrl = 'http://127.0.0.1:8000/api';
   ```

3. **Run Flutter app**
   ```bash
   flutter run
   ```

## Test Credentials

After seeding the database, you can login with these test accounts:

```
Email: admin@example.com
Password: password

Email: john@example.com
Password: password

Email: jane@example.com
Password: password
```

## API Endpoints

### Authentication
- `POST /api/register` - Register new user
- `POST /api/login` - Login user
- `POST /api/logout` - Logout user (requires auth)
- `GET /api/user` - Get current user (requires auth)

### News
- `GET /api/news` - Get all news (with pagination, category filter, search)
- `GET /api/news/{id}` - Get single news detail
- `POST /api/news` - Create news (requires auth)
- `PUT /api/news/{id}` - Update news (requires auth)
- `DELETE /api/news/{id}` - Delete news (requires auth)

### Comments
- `GET /api/comments` - Get comments (with filters)
- `POST /api/comments` - Add comment (requires auth)
- `GET /api/comments/{id}` - Get single comment
- `PUT /api/comments/{id}` - Update comment (requires auth)
- `DELETE /api/comments/{id}` - Delete comment (requires auth)

### Favorites
- `GET /api/favorites` - Get user's favorites (requires auth)
- `POST /api/favorites/{newsId}/toggle` - Toggle favorite status (requires auth)
- `GET /api/favorites/{newsId}/check` - Check if favorited (requires auth)

## Database Schema

### users
- id, name, email, password, timestamps

### news
- id, user_id, title, content, category, image_url, author, views, timestamps

### comments
- id, user_id, news_id, content, timestamps

### favorites
- id, user_id, news_id, timestamps (unique: user_id + news_id)

## Technologies Used

### Backend
- Laravel 12
- Laravel Passport (OAuth2 authentication)
- MySQL
- PHP 8.2+

### Frontend
- Flutter
- Provider (State Management)
- HTTP (API calls)
- SharedPreferences (Local storage)
- CachedNetworkImage (Image caching)
- Google Fonts (Typography)
- Timeago (Time formatting)

## Screenshots

[Add your screenshots here]

## License

This project is open-source and available under the MIT License.

## Author

Developed with ❤️ by GitHub Copilot
