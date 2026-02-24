import 'package:flutter/material.dart';
import 'cart_page.dart';

class RestaurantMenuPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Menu")),
      body: Column(
        children: [
          const ListTile(title: Text("Chicken Biriyani ₹180")),
          ElevatedButton(
            child: const Text("Go to Cart"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CartPage()),
              );
            },
          )
        ],
      ),
    );
  }
}