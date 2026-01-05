import 'package:flutter/material.dart';
import 'screens/login.dart';

void main() {
  runApp(const CampusAI());
}

class CampusAI extends StatelessWidget {
  const CampusAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Campus AI',
      home: LoginScreen(),
    );
  }
}
