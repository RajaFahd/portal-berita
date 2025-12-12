import 'package:flutter/material.dart';
import '../models/news_model.dart';
import '../services/news_service.dart';

class NewsProvider with ChangeNotifier {
  final NewsService _newsService = NewsService();
  
  List<News> _newsList = [];
  List<News> _favorites = [];
  bool _isLoading = false;
  String? _errorMessage;
  int _currentPage = 1;
  int _lastPage = 1;
  String? _selectedCategory;
  String? _searchQuery;

  List<News> get newsList => _newsList;
  List<News> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  int get currentPage => _currentPage;
  int get lastPage => _lastPage;
  bool get hasMorePages => _currentPage < _lastPage;
  String? get selectedCategory => _selectedCategory;
  String? get searchQuery => _searchQuery;

  Future<void> loadNews({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _newsList.clear();
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _newsService.getNews(
      page: _currentPage,
      category: _selectedCategory,
      search: _searchQuery,
    );

    _isLoading = false;

    if (result['success']) {
      if (refresh) {
        _newsList = result['news'];
      } else {
        _newsList.addAll(result['news'] as List<News>);
      }
      _currentPage = result['currentPage'];
      _lastPage = result['lastPage'];
    } else {
      _errorMessage = result['message'];
    }

    notifyListeners();
  }

  Future<void> loadMoreNews() async {
    if (!_isLoading && hasMorePages) {
      _currentPage++;
      await loadNews();
    }
  }

  Future<void> loadFavorites({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _favorites.clear();
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _newsService.getFavorites(page: _currentPage);

    _isLoading = false;

    if (result['success']) {
      if (refresh) {
        _favorites = result['favorites'];
      } else {
        _favorites.addAll(result['favorites'] as List<News>);
      }
      _currentPage = result['currentPage'];
      _lastPage = result['lastPage'];
    } else {
      _errorMessage = result['message'];
    }

    notifyListeners();
  }

  Future<bool> toggleFavorite(int newsId) async {
    final result = await _newsService.toggleFavorite(newsId);

    if (result['success']) {
      // Update news list
      final newsIndex = _newsList.indexWhere((news) => news.id == newsId);
      if (newsIndex != -1) {
        _newsList[newsIndex].isFavorited = result['is_favorited'];
      }

      // Reload favorites
      await loadFavorites(refresh: true);
      
      notifyListeners();
      return true;
    } else {
      _errorMessage = result['message'];
      notifyListeners();
      return false;
    }
  }

  void setCategory(String? category) {
    _selectedCategory = category;
    loadNews(refresh: true);
  }

  void setSearchQuery(String? query) {
    _searchQuery = query;
    loadNews(refresh: true);
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
