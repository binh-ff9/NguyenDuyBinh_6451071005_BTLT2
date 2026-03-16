import 'package:flutter/material.dart';
import '../views/product_detail_view.dart';

void main() {
  runApp(const ProductApp());
}

class ProductApp extends StatelessWidget {
  const ProductApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài 10 - Product Detail',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ProductDetailView(),
    );
  }
}
