import 'package:flutter/material.dart';

import '../features/layout_screen.dart';
import '../features/product_details_screen.dart';
import 'app_routes.dart';

class RouteGenerator {
  static Route<dynamic>? getRoute(RouteSettings routeSettings) {
    final args = routeSettings.arguments;
    switch (routeSettings.name) {
      case AppRoutes.initial:
        return MaterialPageRoute(builder: (_) => LayoutScreen());
      case AppRoutes.productDetailsScreen:
        return MaterialPageRoute(
          builder: (_) => ProductDetailsScreen(productId: args as String),
        );

      default:
        return null;
    }
  }
}
