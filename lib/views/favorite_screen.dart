import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';
import 'detail_screen.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<NewsProvider>(context);
    final favorites = provider.favoriteItems;

    return Scaffold(
      appBar: AppBar(title: const Text("Tin Đã Yêu Thích")),
      body: favorites.isEmpty
          ? const Center(child: Text("Chưa có bài viết yêu thích nào"))
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final news = favorites[index];
          return ListTile(
            leading: Image.network(news.urlToImage, width: 50, fit: BoxFit.cover),
            title: Text(news.title, maxLines: 1),
            subtitle: const Text("Nhấn để xem chi tiết"),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DetailScreen(news: news)),
            ),
          );
        },
      ),
    );
  }
}