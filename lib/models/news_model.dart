class News {
  final int id;
  final String title;
  final String description; // Tóm tắt
  final String content;     // Nội dung chi tiết
  final String imageUrl;
  final String date;        // Ngày đăng
  bool isFavorite;

  News({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.date,
    this.isFavorite = false,
  });
}