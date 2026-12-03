import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/controllers/watchescontroller.dart';
import 'package:my_app/login.dart';
import 'package:my_app/home.dart';
import 'package:my_app/register.dart';

void main() {
  Get.put(WatchesController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      getPages: [
        GetPage(name: '/login', page: () => const LoginScreen()),
        GetPage(name: '/home', page: () => const Home()),
        GetPage(name: '/register', page: () => const RegisterScreen()),
      ],
    );
  }
}