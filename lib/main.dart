import 'package:flutter/material.dart';
import 'package:automak/screens/signup_screen.dart';

void main() {
  runApp(const AutoMak());
}

class AutoMak extends StatelessWidget {
  const AutoMak({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SignUpScreen(),
    );
  }
}
