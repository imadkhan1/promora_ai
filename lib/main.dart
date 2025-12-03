import 'package:flutter/material.dart';
import 'package:promora_ai/screens/splash_screen.dart';

void main() {
  runApp(const PromoraApp());
}

class PromoraApp extends StatelessWidget {
  const PromoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Promora AI',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
        fontFamily: 'Inter',
      ),
      home: const MinimalSplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}