import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';
import '../utils/api_constants.dart';
import 'auth_service.dart';

class NewsService {
  final AuthService _authService = AuthService();

  Future<Map<String, dynamic>> getNews({
    int page = 1,
    String? category,
    String? search,
  }) async {
    try {
      var uri = Uri.parse('${ApiConstants.news}?page=$page');
      
      if (category != null && category.isNotEmpty) {
        uri = Uri.parse('$uri&category=$category');
      }
      
      if (search != null && search.isNotEmpty) {
        uri = Uri.parse('$uri&search=$search');
      }

      final token = await _authService.getToken();
      final headers = {
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      };

      final response = await http.get(uri, headers: headers);
      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success']) {
        final newsList = (data['data']['data'] as List)
            .map((json) => News.fromJson(json))
            .toList();
        
        return {
          'success': true,
          'news': newsList,
          'currentPage': data['data']['current_page'],
          'lastPage': data['data']['last_page'],
        };
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Failed to load news'
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Connection error: $e'};
    }
  }

  Future<Map<String, dynamic>> getNewsDetail(int id) async {
    try {
      final token = await _authService.getToken();
      final headers = {
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      };

      final response = await http.get(
        Uri.parse('${ApiConstants.news}/$id'),
        headers: headers,
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success']) {
        return {'success': true, 'news': News.fromJson(data['data'])};
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Failed to load news detail'
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Connection error: $e'};
    }
  }

  Future<Map<String, dynamic>> createNews({
    required String title,
    required String content,
    String? category,
    String? imageUrl,
    String? author,
  }) async {
    try {
      final token = await _authService.getToken();
      if (token == null) {
        return {'success': false, 'message': 'Not authenticated'};
      }

      final response = await http.post(
        Uri.parse(ApiConstants.news),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'title': title,
          'content': content,
          if (category != null) 'category': category,
          if (imageUrl != null) 'image_url': imageUrl,
          if (author != null) 'author': author,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 201 && data['success']) {
        return {'success': true, 'news': News.fromJson(data['data'])};
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Failed to create news'
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Connection error: $e'};
    }
  }

  Future<Map<String, dynamic>> toggleFavorite(int newsId) async {
    try {
      final token = await _authService.getToken();
      if (token == null) {
        return {'success': false, 'message': 'Not authenticated'};
      }

      final response = await http.post(
        Uri.parse('${ApiConstants.favorites}/$newsId/toggle'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success']) {
        return {
          'success': true,
          'is_favorited': data['is_favorited'],
          'message': data['message']
        };
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Failed to toggle favorite'
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Connection error: $e'};
    }
  }

  Future<Map<String, dynamic>> getFavorites({int page = 1}) async {
    try {
      final token = await _authService.getToken();
      if (token == null) {
        return {'success': false, 'message': 'Not authenticated'};
      }

      final response = await http.get(
        Uri.parse('${ApiConstants.favorites}?page=$page'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success']) {
        final favorites = (data['data']['data'] as List)
            .map((json) => News.fromJson(json['news']))
            .toList();
        
        return {
          'success': true,
          'favorites': favorites,
          'currentPage': data['data']['current_page'],
          'lastPage': data['data']['last_page'],
        };
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Failed to load favorites'
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Connection error: $e'};
    }
  }
}
