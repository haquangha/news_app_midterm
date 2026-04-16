import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/news_provider.dart';
import 'views/main_navigation.dart';

void main() {
  runApp(
    // Khởi tạo Provider ở cấp cao nhất của ứng dụng
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NewsProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'News App Midterm',
      debugShowCheckedModeBanner: false, // Tắt biểu tượng debug ở góc màn hình

      // Cấu hình Theme cho ứng dụng
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.blue,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),

      // Điều hướng vào màn hình MainNavigation (Nơi có Menu Bottom Bar)
      home: const MainNavigation(),
    );
  }
}