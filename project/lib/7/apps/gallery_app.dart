import 'package:flutter/material.dart';
import '../views/gallery_view.dart';

class GalleryApp extends StatelessWidget {
  const GalleryApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gallery App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const GalleryView(),
    );
  }
}
