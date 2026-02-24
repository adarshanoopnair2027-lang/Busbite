import 'package:flutter/material.dart';
import 'restaurant_menu_page.dart';

class RestaurantListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Restaurants")),
      body: ListView(
        children: [
          ListTile(
            title: const Text("Kerala Kitchen"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => RestaurantMenuPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}