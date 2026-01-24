import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task/features/news/news_page.dart';
import 'package:task/routes/app_pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Swirl Task',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const NewsPage(),
      getPages: AppPages.pages,
    );
  }
}
