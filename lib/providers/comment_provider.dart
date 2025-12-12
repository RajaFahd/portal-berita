import 'package:flutter/material.dart';
import '../models/comment_model.dart';
import '../services/comment_service.dart';

class CommentProvider with ChangeNotifier {
  final CommentService _commentService = CommentService();
  
  List<Comment> _comments = [];
  List<Comment> _myComments = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Comment> get comments => _comments;
  List<Comment> get myComments => _myComments;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadComments({int? newsId, bool myComments = false}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _commentService.getComments(
      newsId: newsId,
      myComments: myComments,
    );

    _isLoading = false;

    if (result['success']) {
      if (myComments) {
        _myComments = result['comments'];
      } else {
        _comments = result['comments'];
      }
    } else {
      _errorMessage = result['message'];
    }

    notifyListeners();
  }

  Future<bool> addComment(int newsId, String content) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _commentService.createComment(
      newsId: newsId,
      content: content,
    );

    _isLoading = false;

    if (result['success']) {
      await loadComments(newsId: newsId);
      notifyListeners();
      return true;
    } else {
      _errorMessage = result['message'];
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteComment(int commentId, {int? newsId}) async {
    final result = await _commentService.deleteComment(commentId);

    if (result['success']) {
      if (newsId != null) {
        await loadComments(newsId: newsId);
      } else {
        await loadComments(myComments: true);
      }
      return true;
    } else {
      _errorMessage = result['message'];
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
