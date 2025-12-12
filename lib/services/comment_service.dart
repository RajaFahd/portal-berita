import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/comment_model.dart';
import '../utils/api_constants.dart';
import 'auth_service.dart';

class CommentService {
  final AuthService _authService = AuthService();

  Future<Map<String, dynamic>> getComments({
    int? newsId,
    bool myComments = false,
    int page = 1,
  }) async {
    try {
      final token = await _authService.getToken();
      if (token == null) {
        return {'success': false, 'message': 'Not authenticated'};
      }

      var uri = '${ApiConstants.comments}?page=$page';
      
      if (newsId != null) {
        uri += '&news_id=$newsId';
      }
      
      if (myComments) {
        uri += '&my_comments=true';
      }

      final response = await http.get(
        Uri.parse(uri),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success']) {
        final comments = (data['data']['data'] as List)
            .map((json) => Comment.fromJson(json))
            .toList();
        
        return {
          'success': true,
          'comments': comments,
          'currentPage': data['data']['current_page'],
          'lastPage': data['data']['last_page'],
        };
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Failed to load comments'
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Connection error: $e'};
    }
  }

  Future<Map<String, dynamic>> createComment({
    required int newsId,
    required String content,
  }) async {
    try {
      final token = await _authService.getToken();
      if (token == null) {
        return {'success': false, 'message': 'Not authenticated'};
      }

      final response = await http.post(
        Uri.parse(ApiConstants.comments),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'news_id': newsId,
          'content': content,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 201 && data['success']) {
        return {'success': true, 'comment': Comment.fromJson(data['data'])};
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Failed to create comment'
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Connection error: $e'};
    }
  }

  Future<Map<String, dynamic>> deleteComment(int commentId) async {
    try {
      final token = await _authService.getToken();
      if (token == null) {
        return {'success': false, 'message': 'Not authenticated'};
      }

      final response = await http.delete(
        Uri.parse('${ApiConstants.comments}/$commentId'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success']) {
        return {'success': true, 'message': data['message']};
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Failed to delete comment'
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Connection error: $e'};
    }
  }
}
