import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:practice/view/homeView.dart';
import 'controller/appController.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'NASA APOD',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0B1A2E),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      initialBinding: BindingsBuilder(() {
        Get.put(AppController());
      }),
      home: const HomeScreen(),
    );
  }
}