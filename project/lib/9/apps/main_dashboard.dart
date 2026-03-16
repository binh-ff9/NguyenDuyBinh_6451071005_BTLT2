import 'package:flutter/material.dart';
import '../views/dashboard_view.dart';

void main() {
  runApp(const DashboardApp());
}

class DashboardApp extends StatelessWidget {
  const DashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài 9 - Dashboard',
      theme: ThemeData(
        // Đặt màu chủ đạo là Teal (xanh rêu) cho giống ảnh mẫu
        primarySwatch: Colors.teal,
      ),
      home: const DashboardView(),
    );
  }
}
