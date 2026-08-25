import 'package:deep_link_lab/features/constants.dart';
import 'package:flutter/material.dart';

import '../routes/routes.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products Screen')),
      body: ListView(
        children: products.map((product) {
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
        }).toList(),
      ),
    );
  }
}
