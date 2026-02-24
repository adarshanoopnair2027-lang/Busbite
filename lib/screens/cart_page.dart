import 'package:flutter/material.dart';
import 'payment_page.dart';

class CartPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Your Cart")),
      body: Center(
        child: ElevatedButton(
          child: const Text("Proceed to Payment"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => PaymentPage()),
            );
          },
        ),
      ),
    );
  }
}