import 'package:go_router/go_router.dart';
import 'package:inventory/screens/dashboard.dart';
import 'package:inventory/screens/products/add_edit_product.dart';
import 'package:inventory/screens/products/products.dart';
import 'package:inventory/screens/products/stock.dart';

import 'main.dart';


final GoRouter router = GoRouter(
  initialLocation: '/dashboard',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return MainLayout(child: child);
      },
      routes: [
        GoRoute(
          path: '/dashboard',
          builder: (context, state) => const DashboardScreen(),
        ),
        GoRoute(
          path: '/products',
          builder: (context, state) => const ProductListScreen(),
        ),
        GoRoute(
          path: '/add-product',
          builder: (context, state) => const AddEditProductScreen(),
        ),
        GoRoute(
          path: '/stock',
          builder: (context, state) => const StockScreen(),
        ),
        GoRoute(
          path: '/edit-product/:id',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return AddEditProductScreen(productId: id);
          },
        ),
      ],
    ),
  ],
);