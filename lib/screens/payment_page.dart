import 'package:flutter/material.dart';
import 'order_success_page.dart';

class PaymentPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Payment")),
      body: Center(
        child: ElevatedButton(
          child: const Text("Pay Now"),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => OrderSuccessPage()),
            );
          },
        ),
      ),
    );
  }
}