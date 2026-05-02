import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:inventory/provider/product_store.dart';
import 'package:inventory/widgets/custom_button.dart';
import 'package:inventory/widgets/custom_text_field.dart';
import 'package:provider/provider.dart';

class AddEditProductScreen extends StatefulWidget {
  final String? productId;

  const AddEditProductScreen({super.key, this.productId});

  @override
  State<AddEditProductScreen> createState() => _AddEditProductScreenState();
}

class _AddEditProductScreenState extends State<AddEditProductScreen> {
  final nameCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  final stockCtrl = TextEditingController();
  late final ProductStore productStore;

  @override
  void initState() {
    super.initState();
    productStore = Provider.of<ProductStore>(context, listen: false);
    if (widget.productId != null) {
      final product = productStore.getById(widget.productId!);
      if (product != null) {
        nameCtrl.text = (product['name'] ?? '').toString();
        priceCtrl.text = (product['price'] ?? '').toString();
        stockCtrl.text = (product['stock'] ?? '').toString();
      }
    }
  }

  void save() {
    if (nameCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a product name")),
      );
      return;
    }

    final data = {
      "id": widget.productId ?? DateTime.now().millisecondsSinceEpoch.toString(),
      "name": nameCtrl.text,
      "price": int.tryParse(priceCtrl.text) ?? 0,
      "stock": int.tryParse(stockCtrl.text) ?? 0,
    };

    if (widget.productId == null) {
      productStore.add(data);
    } else {
      productStore.update(widget.productId!, data);
    }

    context.go('/products');
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.productId == null ? "Add New Product" : "Edit Product",
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blueGrey),
          ),
          const SizedBox(height: 8),
          Text(
            "Enter the product details below to keep your inventory up to date.",
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 32),
          CustomTextField(
            controller: nameCtrl,
            hintText: "Product Name",
            labelText: "Product Name",
            prefixIcon: Icons.shopping_bag_outlined,
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: CustomTextField(
                  controller: priceCtrl,
                  keyboardType: TextInputType.number,
                  hintText: "Price (₹)",
                  labelText: "Price (₹)",
                  prefixIcon: Icons.currency_rupee,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CustomTextField(
                  controller: stockCtrl,
                  keyboardType: TextInputType.number,
                  hintText: "Stock Quantity",
                  labelText: "Stock Quantity",
                  prefixIcon: Icons.inventory_2_outlined,
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          CustomButton(
            label: widget.productId == null ? "Create Product" : "Save Changes",
            onPressed: save,
          ),
          if (widget.productId != null) ...[
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => context.go('/products'),
              child: const Text("Cancel"),
            ),
          ],
        ],
      ),
    );
  }
}
