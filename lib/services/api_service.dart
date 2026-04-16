import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class ApiService {
  // Link chính thức từ đề bài
  static const String url = 'https://jsonplaceholder.typicode.com/posts';

  Future<List<News>> fetchNews() async {
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);

        // Vì API này không có ảnh và ngày, mình sẽ tự thêm vào lúc convert
        return data.map((item) {
          return News(
            id: item['id'],
            title: item['title'],
            description: item['body'], // Dùng body làm mô tả ngắn
            content: item['body'],      // Dùng body làm nội dung chi tiết
            urlToImage: "https://picsum.photos/id/${item['id']}/600/400", // Ảnh ngẫu nhiên theo ID
            publishedAt: "${item['id'] % 30 + 1}/04/2026", // Ngày ngẫu nhiên trong tháng 4
          );
        }).toList();
      } else {
        throw Exception("Lỗi kết nối Server");
      }
    } catch (e) {
      throw Exception("Lỗi: $e");
    }
  }
}