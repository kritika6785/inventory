import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:inventory/provider/product_store.dart';
import 'package:inventory/widgets/custom_button.dart';
import 'package:inventory/widgets/custom_text_field.dart';
import 'package:provider/provider.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  String search = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: MediaQuery.of(context).size.width < 768 
          ? FloatingActionButton(
              onPressed: () => context.go('/add-product'),
              backgroundColor: Colors.blueAccent,
              child: const Icon(Icons.add, color: Colors.white),
            ) 
          : null,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    hintText: "Search products...",
                    prefixIcon: Icons.search,
                    onChanged: (val) => setState(() => search = val),
                  ),
                ),
                if (MediaQuery.of(context).size.width >= 768) ...[
                  const SizedBox(width: 16),
                  CustomButton(
                    label: "Add Product",
                    icon: Icons.add,
                    onPressed: () => context.go('/add-product'),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Consumer<ProductStore>(
                builder: (BuildContext context, store, Widget? child) {
                  final filtered = store.products
                      .where((p) => (p['name'] ?? '')
                          .toString()
                          .toLowerCase()
                          .contains(search.toLowerCase()))
                      .toList();

                  if (filtered.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.inventory_2_outlined, size: 64, color: Colors.grey.shade300),
                          const SizedBox(height: 16),
                          Text(
                            "No products found",
                            style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      var p = filtered[index];
                      return Card(
                        elevation: 0,
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(color: Colors.grey.shade200),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          leading: CircleAvatar(
                            backgroundColor: Colors.blueAccent.withOpacity(0.1),
                            child: const Icon(Icons.inventory_2, color: Colors.blueAccent, size: 20),
                          ),
                          title: Text(
                            p['name'] ?? 'Unknown Product',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            "Stock: ${p['stock'] ?? 0}",
                            style: TextStyle(
                              color: (p['stock'] ?? 0) < 10 ? Colors.red : Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "₹${p['price'] ?? 0}",
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blueAccent,
                                ),
                              ),
                              const SizedBox(width: 8),
                              IconButton(
                                icon: const Icon(Icons.edit_outlined, color: Colors.blueGrey),
                                onPressed: () {
                                  context.go('/edit-product/${p['id']}');
                                },
                                tooltip: "Edit Product",
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
