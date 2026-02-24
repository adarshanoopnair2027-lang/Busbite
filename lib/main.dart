import 'package:flutter/material.dart';
import 'package:busbite_miniproject/screens/landing_page.dart';

void main() {
  runApp(const BusBiteApp());
}

class BusBiteApp extends StatelessWidget {
  const BusBiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(   // ⬅️ removed const
      debugShowCheckedModeBanner: false,
      home: LandingPage(),
    );
  }
}