import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task/routes/app_pages.dart';
import 'package:task/routes/app_routes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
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
      initialRoute: Routes.NEWS,
      getPages: AppPages.pages,
    );
  }
}
