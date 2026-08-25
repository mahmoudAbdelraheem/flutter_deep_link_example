import 'package:flutter/material.dart';

import '../routes/app_navigator.dart';
import '../routes/app_routes.dart';
import 'constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen')),
      body: ListView(
        children: [
          TextField(
            decoration: const InputDecoration(
              labelText: 'Search',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          ...products.map((product) {
            return ListTile(
              onTap: () {
                AppNavigator.navigateNamedTo(
                  AppRoutes.productDetailsScreen,
                  arguments: product.id,
                );
              },
              title: Text(product.name),
              subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
            );
          }),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
