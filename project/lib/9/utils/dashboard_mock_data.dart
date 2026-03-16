import 'package:flutter/material.dart';
import '../models/dashboard_item_model.dart';

List<DashboardItemModel> getDashboardItems() {
  return [
    DashboardItemModel(
      title: 'Profile',
      icon: Icons.account_circle,
      color: Colors.blue,
    ),
    DashboardItemModel(
      title: 'Messages',
      icon: Icons.mail,
      color: Colors.green,
    ),
    DashboardItemModel(
      title: 'Settings',
      icon: Icons.settings,
      color: Colors.orange,
    ),
    DashboardItemModel(
      title: 'Notifications',
      icon: Icons.notifications,
      color: Colors.purple,
    ),
  ];
}
