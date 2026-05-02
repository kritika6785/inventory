import 'package:flutter/material.dart';
import 'package:inventory/provider/product_store.dart';
import 'package:provider/provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductStore>(
      builder: (context, store, child) {
        final lowStock = store.products.where((p) => (p['stock'] ?? 0) < 10).length;
        final outOfStock = store.products.where((p) => (p['stock'] ?? 0) == 0).length;

        return Padding(
          padding: const EdgeInsets.all(16),
          child: GridView.count(
            crossAxisCount: MediaQuery.of(context).size.width < 800 ? 2 : 4,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            children: [
              SummaryCard(title: "Total Products", value: "${store.products.length}"),
              SummaryCard(title: "Low Stock", value: "$lowStock"),
              SummaryCard(title: "Out of Stock", value: "$outOfStock"),
              //const SummaryCard(title: "Categories", value: "8"),
            ],
          ),
        );
      },
    );
  }
}

class SummaryCard extends StatelessWidget {
  final String title;
  final String value;

  const SummaryCard({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.w500),),
          ],
        ),
      ),
    );
  }
}