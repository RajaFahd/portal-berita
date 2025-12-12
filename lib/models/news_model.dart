import 'user_model.dart';
import 'comment_model.dart';

class News {
  final int id;
  final int userId;
  final String title;
  final String content;
  final String? category;
  final String? imageUrl;
  final String? author;
  final int views;
  final DateTime createdAt;
  final DateTime updatedAt;
  final User? user;
  final List<Comment>? comments;
  bool? isFavorited;

  News({
    required this.id,
    required this.userId,
    required this.title,
    required this.content,
    this.category,
    this.imageUrl,
    this.author,
    required this.views,
    required this.createdAt,
    required this.updatedAt,
    this.user,
    this.comments,
    this.isFavorited,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'],
      userId: json['user_id'],
      title: json['title'],
      content: json['content'],
      category: json['category'],
      imageUrl: json['image_url'],
      author: json['author'],
      views: json['views'] ?? 0,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      comments: json['comments'] != null
          ? (json['comments'] as List)
              .map((comment) => Comment.fromJson(comment))
              .toList()
          : null,
      isFavorited: json['is_favorited'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'title': title,
      'content': content,
      'category': category,
      'image_url': imageUrl,
      'author': author,
      'views': views,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
