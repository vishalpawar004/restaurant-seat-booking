import 'package:flutter/material.dart';
import 'package:restaurant_seat_booking/screen/login_page.dart';
import 'package:restaurant_seat_booking/theme/apptheme.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Foodie',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme, // ← single source of truth
      home: const LoginPage(),
    );
  }
}