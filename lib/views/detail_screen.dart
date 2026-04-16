import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/news_model.dart';
import '../providers/news_provider.dart';

class DetailScreen extends StatelessWidget {
  final News news;
  const DetailScreen({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chi Tiết Tin Tức"),
        actions: [
          // Sử dụng Consumer để cập nhật nút Yêu thích ngay lập tức khi bấm
          Consumer<NewsProvider>(
            builder: (context, provider, child) {
              return IconButton(
                icon: Icon(
                  news.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: news.isFavorite ? Colors.red : null,
                ),
                onPressed: () {
                  provider.toggleFavorite(news);
                },
              );
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ảnh bìa tin tức
            Hero(
              tag: news.id, // Hiệu ứng chuyển cảnh nếu bạn muốn thêm sau này
              child: Image.network(
                news.urlToImage, // Sửa từ imageUrl thành urlToImage
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) => Container(
                  height: 250,
                  color: Colors.grey[300],
                  child: const Icon(Icons.broken_image, size: 50),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Ngày đăng tin
                  Row(
                    children: [
                      const Icon(Icons.calendar_today, size: 14, color: Colors.grey),
                      const SizedBox(width: 5),
                      Text(
                        news.publishedAt, // Sửa từ date thành publishedAt
                        style: const TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Tiêu đề bài báo
                  Text(
                    news.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                    ),
                  ),
                  const Divider(height: 30, thickness: 1),
                  // Nội dung bài báo
                  Text(
                    news.content, // Sửa từ body thành content
                    style: const TextStyle(
                      fontSize: 18,
                      height: 1.6,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}