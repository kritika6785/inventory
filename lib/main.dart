
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:inventory/provider/product_store.dart';
import 'package:inventory/routes.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const InventoryApp());
}

class InventoryApp extends StatelessWidget {
  const InventoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ProductStore(),
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: router,
      ),
    );
  }
}

// -------------------- MAIN LAYOUT --------------------
class MainLayout extends StatelessWidget {
  final Widget child;

  const MainLayout({super.key, required this.child});

  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.path;
    if (location.startsWith('/dashboard')) return 0;
    if (location.startsWith('/products')) return 1;
    if (location.startsWith('/add-product')) return 2;
    if (location.startsWith('/stock')) return 3;
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/dashboard');
        break;
      case 1:
        context.go('/products');
        break;
      case 2:
        context.go('/add-product');
        break;
      case 3:
        context.go('/stock');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 768;

        return Scaffold(
          appBar: isMobile
              ? AppBar(
                  title: const Text(
                    "Inventory",
                    style: TextStyle(fontWeight: FontWeight.w400),
                  ),
                  centerTitle: true,
                )
              : null,
          bottomNavigationBar: isMobile
              ? BottomNavigationBar(
                  type: BottomNavigationBarType.fixed,
                  currentIndex: _calculateSelectedIndex(context),
                  onTap: (index) => _onItemTapped(index, context),
                  selectedItemColor: Colors.blueAccent,
                  unselectedItemColor: Colors.grey,
                  items: const [
                    BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
                    BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Products'),
                    BottomNavigationBarItem(icon: Icon(Icons.add_box), label: 'Add'),
                    BottomNavigationBarItem(icon: Icon(Icons.inventory), label: 'Stock'),
                  ],
                )
              : null,
          body: Row(
            children: [
              if (!isMobile)
                SizedBox(
                  width: 220,
                  child: Sidebar(onTap: (int p1) {}),
                ),
              Expanded(child: child),
            ],
          ),
        );
      },
    );
  }
}

// -------------------- SIDEBAR --------------------
class Sidebar extends StatelessWidget {
  final Function(int) onTap;
  const Sidebar({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blueGrey.shade900,
      child: Column(
        children: [
          const SizedBox(height: 40),
          menuItem(context, Icons.dashboard, "Dashboard", "/dashboard"),
          menuItem(context, Icons.list, "Products", "/products"),
          menuItem(context, Icons.add, "Add Product", "/add-product"),
          menuItem(context, Icons.inventory, "Stock", "/stock")
        ],
      ),
    );
  }

  Widget menuItem(BuildContext context, IconData icon, String title, String route) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      onTap: () => context.go(route),
    );
  }
}
