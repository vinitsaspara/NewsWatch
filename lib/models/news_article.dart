class NewsArticle {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String author;
  final String authorImage;
  final DateTime publishedAt;
  final String category;
  final String content;
  final bool isVideo;
  final String? videoUrl;
  final int views;
  final int likes;

  NewsArticle({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.author,
    required this.authorImage,
    required this.publishedAt,
    required this.category,
    required this.content,
    this.isVideo = false,
    this.videoUrl,
    this.views = 0,
    this.likes = 0,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    return NewsArticle(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      author: json['author'] ?? '',
      authorImage: json['authorImage'] ?? '',
      publishedAt: DateTime.parse(
        json['publishedAt'] ?? DateTime.now().toString(),
      ),
      category: json['category'] ?? '',
      content: json['content'] ?? '',
      isVideo: json['isVideo'] ?? false,
      videoUrl: json['videoUrl'],
      views: json['views'] ?? 0,
      likes: json['likes'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'author': author,
      'authorImage': authorImage,
      'publishedAt': publishedAt.toIso8601String(),
      'category': category,
      'content': content,
      'isVideo': isVideo,
      'videoUrl': videoUrl,
      'views': views,
      'likes': likes,
    };
  }
}
