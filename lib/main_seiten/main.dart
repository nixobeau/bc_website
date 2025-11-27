import 'package:flutter/material.dart';
import 'home.dart';

void main() {
  runApp(const BCWebsiteApp());
}

class BCWebsiteApp extends StatelessWidget {
  const BCWebsiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BC Website',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white, // Hintergrund
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.black), // Body-Text schwarz
        ),
      ),
      home: const HomePage(),
    );
  }
}
