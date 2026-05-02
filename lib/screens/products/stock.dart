// -------------------- STOCK SCREEN --------------------
import 'package:flutter/material.dart';
import 'package:inventory/provider/product_store.dart';
import 'package:provider/provider.dart';

class StockScreen extends StatelessWidget {
  const StockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Consumer<ProductStore>(
        builder: (BuildContext context, ProductStore store, Widget? child) {
          return store.products.isNotEmpty? ListView.builder(

            itemCount: store.products.length,
            itemBuilder: (context, index) {
              final product = store.products[index];
              print(product['stock']);
              return Card(
                child: ListTile(
                  title: Text(product['name'] ?? 'Unknown'),
                  subtitle: Text("Stock: ${product['stock'] ?? 0}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () {
                          store.update(product['id'], {
                            // to avoid negative stock
                            "stock": (product['stock'] == null || product['stock'].toString() == '0') ? 0 : (product['stock']) - 1,
                          });
                        },
                        icon: const Icon(Icons.remove),
                      ),
                      IconButton(
                        onPressed: () {
                          store.update(product['id'], {
                            "stock": (product['stock'] ?? 0) + 1,
                          });
                        },
                        icon: const Icon(Icons.add),
                      )
                    ],
                  ),
                ),
              );
            },
          ): Container(alignment: Alignment.center, child: const Text("No stock found"),);
        },
      ),
    );
  }
}