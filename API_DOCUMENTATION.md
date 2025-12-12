# Portal Berita - REST API Documentation

Base URL: `http://10.0.2.2:8000/api` (Android Emulator)  
Base URL: `http://127.0.0.1:8000/api` (Web/Desktop)

---

## Authentication

All protected endpoints require Bearer token in Authorization header:
```
Authorization: Bearer {access_token}
```

---

## Endpoints

### 1. Authentication

#### Register User
```http
POST /api/register
Content-Type: application/json

Request Body:
{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password123",
  "password_confirmation": "password123"
}

Response (200):
{
  "success": true,
  "message": "User registered successfully",
  "data": {
    "user": {
      "id": 1,
      "name": "John Doe",
      "email": "john@example.com"
    },
    "token": "eyJ0eXAiOiJKV1QiLCJhbGc..."
  }
}

Response (422):
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "email": ["The email has already been taken."]
  }
}
```

#### Login
```http
POST /api/login
Content-Type: application/json

Request Body:
{
  "email": "john@example.com",
  "password": "password123"
}

Response (200):
{
  "success": true,
  "message": "Login successful",
  "data": {
    "user": {
      "id": 1,
      "name": "John Doe",
      "email": "john@example.com"
    },
    "token": "eyJ0eXAiOiJKV1QiLCJhbGc..."
  }
}

Response (401):
{
  "success": false,
  "message": "Invalid credentials"
}
```

#### Logout
```http
POST /api/logout
Authorization: Bearer {token}

Response (200):
{
  "success": true,
  "message": "Logged out successfully"
}
```

#### Get User Profile
```http
GET /api/user
Authorization: Bearer {token}

Response (200):
{
  "success": true,
  "data": {
    "id": 1,
    "name": "John Doe",
    "email": "john@example.com"
  }
}
```

---

### 2. News

#### Get All News
```http
GET /api/news
Query Parameters:
  - category: string (optional) - Filter by category
  - search: string (optional) - Search in title & content
  - page: integer (optional, default: 1) - Page number

Examples:
GET /api/news
GET /api/news?category=technology
GET /api/news?search=covid
GET /api/news?category=sports&page=2

Response (200):
{
  "success": true,
  "data": {
    "data": [
      {
        "id": 1,
        "title": "Breaking News Title",
        "content": "Full news content...",
        "category": "technology",
        "image_url": "https://picsum.photos/800/400?random=1",
        "author_id": 1,
        "author_name": "John Doe",
        "published_at": "2025-12-10 10:00:00",
        "is_favorited": false,
        "comments_count": 5,
        "created_at": "2025-12-10T10:00:00.000000Z",
        "updated_at": "2025-12-10T10:00:00.000000Z"
      }
    ],
    "current_page": 1,
    "last_page": 3,
    "per_page": 10,
    "total": 25
  }
}
```

#### Get News Detail
```http
GET /api/news/{id}

Response (200):
{
  "success": true,
  "data": {
    "id": 1,
    "title": "Breaking News Title",
    "content": "Full news content...",
    "category": "technology",
    "image_url": "https://picsum.photos/800/400?random=1",
    "author_id": 1,
    "author_name": "John Doe",
    "published_at": "2025-12-10 10:00:00",
    "is_favorited": true,
    "comments_count": 5
  }
}

Response (404):
{
  "success": false,
  "message": "News not found"
}
```

#### Create News
```http
POST /api/news
Authorization: Bearer {token}
Content-Type: application/json

Request Body:
{
  "title": "New Article Title",
  "content": "Article content here...",
  "category": "technology",
  "image_url": "https://example.com/image.jpg"
}

Response (201):
{
  "success": true,
  "message": "News created successfully",
  "data": {
    "id": 10,
    "title": "New Article Title",
    "content": "Article content here...",
    "category": "technology",
    "image_url": "https://example.com/image.jpg",
    "author_id": 1,
    "author_name": "John Doe",
    "published_at": "2025-12-11 15:30:00"
  }
}
```

#### Update News
```http
PUT /api/news/{id}
Authorization: Bearer {token}
Content-Type: application/json

Request Body:
{
  "title": "Updated Title",
  "content": "Updated content...",
  "category": "sports",
  "image_url": "https://example.com/new-image.jpg"
}

Response (200):
{
  "success": true,
  "message": "News updated successfully",
  "data": { ... }
}

Response (403):
{
  "success": false,
  "message": "Unauthorized to update this news"
}
```

#### Delete News
```http
DELETE /api/news/{id}
Authorization: Bearer {token}

Response (200):
{
  "success": true,
  "message": "News deleted successfully"
}

Response (403):
{
  "success": false,
  "message": "Unauthorized to delete this news"
}
```

---

### 3. Comments

#### Get Comments
```http
GET /api/comments
Authorization: Bearer {token}
Query Parameters:
  - news_id: integer (optional) - Get comments for specific news
  - my_comments: boolean (optional) - Get only user's comments

Examples:
GET /api/comments?news_id=1
GET /api/comments?my_comments=true

Response (200):
{
  "success": true,
  "data": [
    {
      "id": 1,
      "news_id": 1,
      "user_id": 2,
      "user_name": "Jane Doe",
      "content": "Great article!",
      "created_at": "2025-12-10T11:30:00.000000Z"
    }
  ]
}
```

#### Create Comment
```http
POST /api/comments
Authorization: Bearer {token}
Content-Type: application/json

Request Body:
{
  "news_id": 1,
  "content": "This is my comment on the article."
}

Response (201):
{
  "success": true,
  "message": "Comment added successfully",
  "data": {
    "id": 15,
    "news_id": 1,
    "user_id": 1,
    "user_name": "John Doe",
    "content": "This is my comment on the article.",
    "created_at": "2025-12-11T15:45:00.000000Z"
  }
}

Response (404):
{
  "success": false,
  "message": "News not found"
}
```

#### Delete Comment
```http
DELETE /api/comments/{id}
Authorization: Bearer {token}

Response (200):
{
  "success": true,
  "message": "Comment deleted successfully"
}

Response (403):
{
  "success": false,
  "message": "Unauthorized to delete this comment"
}

Response (404):
{
  "success": false,
  "message": "Comment not found"
}
```

---

### 4. Favorites

#### Get User Favorites
```http
GET /api/favorites
Authorization: Bearer {token}

Response (200):
{
  "success": true,
  "data": [
    {
      "id": 1,
      "title": "Favorite News 1",
      "content": "Content...",
      "category": "technology",
      "image_url": "https://picsum.photos/800/400?random=1",
      "author_id": 2,
      "author_name": "Jane Doe",
      "published_at": "2025-12-10 10:00:00",
      "is_favorited": true,
      "comments_count": 3
    }
  ]
}
```

#### Toggle Favorite
```http
POST /api/favorites/toggle
Authorization: Bearer {token}
Content-Type: application/json

Request Body:
{
  "news_id": 1
}

Response (200) - Added:
{
  "success": true,
  "message": "News added to favorites",
  "is_favorited": true
}

Response (200) - Removed:
{
  "success": true,
  "message": "News removed from favorites",
  "is_favorited": false
}

Response (404):
{
  "success": false,
  "message": "News not found"
}
```

---

## Categories

Available news categories:
- `technology`
- `sports`
- `entertainment`
- `business`
- `health`
- `science`
- `politics`
- `world`

---

## Error Responses

### Validation Error (422)
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "field_name": ["Error message 1", "Error message 2"]
  }
}
```

### Unauthorized (401)
```json
{
  "success": false,
  "message": "Unauthenticated"
}
```

### Forbidden (403)
```json
{
  "success": false,
  "message": "Unauthorized action"
}
```

### Not Found (404)
```json
{
  "success": false,
  "message": "Resource not found"
}
```

### Server Error (500)
```json
{
  "success": false,
  "message": "Internal server error"
}
```

---

## Pagination

List endpoints (news, comments) return paginated results:

```json
{
  "success": true,
  "data": {
    "data": [ ... ],
    "current_page": 1,
    "last_page": 5,
    "per_page": 10,
    "total": 45,
    "next_page_url": "http://127.0.0.1:8000/api/news?page=2",
    "prev_page_url": null
  }
}
```

---

## Testing with Postman/Thunder Client

### 1. Register User
```
POST http://127.0.0.1:8000/api/register
Body (JSON):
{
  "name": "Test User",
  "email": "test@example.com",
  "password": "password",
  "password_confirmation": "password"
}
```

### 2. Login
```
POST http://127.0.0.1:8000/api/login
Body (JSON):
{
  "email": "test@example.com",
  "password": "password"
}

Copy the "token" from response
```

### 3. Get News (No auth required)
```
GET http://127.0.0.1:8000/api/news
```

### 4. Create Comment (Auth required)
```
POST http://127.0.0.1:8000/api/comments
Headers:
  Authorization: Bearer {paste_token_here}
Body (JSON):
{
  "news_id": 1,
  "content": "Test comment"
}
```

### 5. Toggle Favorite (Auth required)
```
POST http://127.0.0.1:8000/api/favorites/toggle
Headers:
  Authorization: Bearer {paste_token_here}
Body (JSON):
{
  "news_id": 1
}
```

---

## Default Test Account

```
Email: admin@example.com
Password: password
```

Use this account to test the API. It's created by the seeder.

---

## Rate Limiting

- **Public endpoints:** 60 requests per minute
- **Authenticated endpoints:** 60 requests per minute per user

---

## CORS Configuration

CORS is enabled for all origins during development. In production, configure specific origins in `config/cors.php`.

---

**API Version:** 1.0  
**Last Updated:** December 2025
