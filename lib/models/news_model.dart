class News {
  final int id;
  final String title;
  final String description;
  final String urlToImage;
  final String publishedAt;
  final String content;
  bool isFavorite;

  News({
    required this.id,
    required this.title,
    required this.description,
    required this.urlToImage,
    required this.publishedAt,
    required this.content,
    this.isFavorite = false,
  });

// Lưu ý: Hàm fetchNews ở trên đã xử lý logic map nên không cần fromJson phức tạp ở đây
}