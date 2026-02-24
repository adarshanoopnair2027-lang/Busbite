import 'package:flutter/material.dart';

class VendorDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Vendor Dashboard")),
      body: const Center(child: Text("Orders & Analytics")),
    );
  }
}