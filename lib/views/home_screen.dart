import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<NewsProvider>(context, listen: false).loadNews());
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<NewsProvider>(context);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Tin Tức 24h"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Thanh tìm kiếm
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Tìm kiếm bài viết...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              onChanged: (value) => provider.setSearchQuery(value),
            ),
          ),

          // Phần hiển thị nội dung: Loading, Lỗi, hoặc Danh sách
          Expanded(
            child: _buildBody(provider),
          ),
        ],
      ),
    );
  }

  // Hàm phụ trợ để code gọn gàng hơn
  Widget _buildBody(NewsProvider provider) {
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.errorMessage.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.wifi_off, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(provider.errorMessage, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => provider.loadNews(),
              child: const Text("Thử lại"),
            ),
          ],
        ),
      );
    }

    if (provider.items.isEmpty) {
      return const Center(child: Text("Không có bài báo nào"));
    }

    return RefreshIndicator(
      onRefresh: () => provider.loadNews(),
      child: ListView.builder(
        itemCount: provider.items.length,
        itemBuilder: (context, index) {
          final news = provider.items[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(10),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  news.urlToImage,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stack) =>
                      Container(width: 80, color: Colors.grey[300], child: const Icon(Icons.image_not_supported)),
                ),
              ),
              title: Text(news.title, maxLines: 2, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(news.publishedAt, style: const TextStyle(color: Colors.blue, fontSize: 12)),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DetailScreen(news: news)),
              ),
            ),
          );
        },
      ),
    );
  }
}