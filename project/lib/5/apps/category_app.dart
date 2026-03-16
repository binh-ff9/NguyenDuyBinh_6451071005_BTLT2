import 'package:flutter/material.dart';
import '../views/category_menu_view.dart';

class CategoryApp1 extends StatelessWidget {
  const CategoryApp1({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Expansion Menu App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto', // Font chữ cơ bản
      ),
      home: const CategoryMenuView(),
    );
  }
}
