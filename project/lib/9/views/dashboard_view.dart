import 'package:flutter/material.dart';
import '../utils/dashboard_mock_data.dart';
import '../widgets/dashboard_card.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final items = getDashboardItems();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard - 6451071005'),
        backgroundColor: Colors.teal, // Màu xanh rêu giống ảnh
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 cột
            crossAxisSpacing: 16, // Khoảng cách ngang
            mainAxisSpacing: 16, // Khoảng cách dọc
          ),
          itemBuilder: (context, index) {
            return DashboardCard(item: items[index]);
          },
        ),
      ),
    );
  }
}
