import 'package:flutter/material.dart';
import 'screens/login_page.dart';
import 'screens/signup_page.dart';
import 'screens/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Login Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LoginPage(),
      routes: {
        '/signup': (context) => const SignupPage(),
        '/home': (context) => const HomePage(email: ''),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/home') {
          final email = settings.arguments as String? ?? 'User';
          return MaterialPageRoute(
            builder: (context) => HomePage(email: email),
          );
        }
        return null;
      },
    );
  }
}
