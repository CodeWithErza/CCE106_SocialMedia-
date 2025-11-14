import 'package:flutter/material.dart';
import 'package:social_media/LoginForm.dart';
import 'package:social_media/RegisterPage.dart';
import 'package:social_media/socialmedia.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Social Media',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1976D2),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFE3F2FD),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginForm(),
        '/register': (context) => const RegisterPage(),
        '/social': (context) => const SocialMedia(),
      },
    );
  }
}
