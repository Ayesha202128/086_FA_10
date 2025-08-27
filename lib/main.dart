import 'package:flutter/material.dart';
import 'sign_in.dart';
import 'sign_up.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/signin",
      routes: {
        "/signin": (context) => const BackgroundWrapper(child: SignInPage()),
        "/signup": (context) => const BackgroundWrapper(child: SignUpPage()),
      },
    );
  }
}

// This widget gives background to all pages
class BackgroundWrapper extends StatelessWidget {
  final Widget child;
  const BackgroundWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
             'assets/background.png',
              fit: BoxFit.cover,
            ),
          ),

          // Page content (Sign In or Sign Up)
          Positioned.fill(child: child),
        ],
      ),
    );
  }
}
