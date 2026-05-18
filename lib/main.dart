import 'package:flutter/material.dart';
import 'screens/gallery_screen.dart';

void main() {
  runApp( ImageGalleryApp());
}

class ImageGalleryApp extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gallery App',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const GalleryScreen(),
    );
  }
}