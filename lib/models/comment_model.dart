import 'user_model.dart';
import 'news_model.dart';

class Comment {
  final int id;
  final int userId;
  final int newsId;
  final String content;
  final DateTime createdAt;
  final DateTime updatedAt;
  final User? user;
  final News? news;

  Comment({
    required this.id,
    required this.userId,
    required this.newsId,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
    this.user,
    this.news,
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      id: json['id'],
      userId: json['user_id'],
      newsId: json['news_id'],
      content: json['content'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      news: json['news'] != null ? News.fromJson(json['news']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'news_id': newsId,
      'content': content,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
