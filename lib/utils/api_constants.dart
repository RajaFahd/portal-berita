class ApiConstants {
  // Change this to your Laravel backend URL
  // Use 10.0.2.2 for Android Emulator
  // Use your computer's IP address (e.g., 192.168.x.x) for physical device
  static const String baseUrl = 'http://10.0.2.2:8000/api';
  
  // Auth endpoints
  static const String login = '$baseUrl/login';
  static const String register = '$baseUrl/register';
  static const String logout = '$baseUrl/logout';
  static const String user = '$baseUrl/user';
  
  // News endpoints
  static const String news = '$baseUrl/news';
  
  // Comment endpoints
  static const String comments = '$baseUrl/comments';
  
  // Favorite endpoints
  static const String favorites = '$baseUrl/favorites';
}
