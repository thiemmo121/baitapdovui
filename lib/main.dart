import 'package:flutter/material.dart';
import 'menu_screen.dart'; // Import màn hình menu mới

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: MenuScreen(), // Đặt Menu làm trang đầu tiên
    );
  }
}