import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const NexoraSpaceApp());
}

class NexoraSpaceApp extends StatelessWidget {
  const NexoraSpaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NEXORA SPACE',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        primaryColor: Colors.white,
        colorScheme: const ColorScheme.dark(
          surface: Color(0xFF121212),
          primary: Colors.white,
          secondary: Color(0xFF2C2C2C),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
