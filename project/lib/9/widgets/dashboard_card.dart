import 'package:flutter/material.dart';
import '../models/dashboard_item_model.dart';

class DashboardCard extends StatelessWidget {
  final DashboardItemModel item;

  const DashboardCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4, // Độ nổi của bóng đổ (shadow)
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center, // Căn giữa theo chiều dọc
        children: [
          Icon(item.icon, size: 64, color: item.color),
          const SizedBox(height: 12), // Tạo khoảng trống giữa Icon và Text
          Text(
            item.title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
