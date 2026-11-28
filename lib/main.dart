import 'package:flutter/material.dart';
import 'home.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Horse Feeding Planner',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.brown.shade50,
        appBarTheme: AppBarThemeData(
          centerTitle: true,
          backgroundColor: Colors.brown,
          foregroundColor: Colors.white,
        ),
      ),
      home: const Home(),
    );
  }
}
