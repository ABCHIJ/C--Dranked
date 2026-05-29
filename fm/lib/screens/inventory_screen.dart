import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/inventory_provider.dart';

class InventoryScreen extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final inventoryProvider = Provider.of<InventoryProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Inventory Management'),
        backgroundColor: Colors.teal,
      ),
      body: ListView.builder(
        itemCount: inventoryProvider.products.length,
        itemBuilder: (context, index) {
          final product = inventoryProvider.products[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 4,
            child: ListTile(
              contentPadding: EdgeInsets.all(16),
              title: Text(
                product.productName,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                'Qty: ${product.quantity}, Sizes: ${product.sizes.join(', ')}',
                style: TextStyle(
                  color: Colors.grey[700],
                ),
              ),
              onLongPress: () => inventoryProvider.deleteProduct(index),
              trailing: Icon(Icons.delete, color: Colors.red),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddProductDialog(context),
        child: Icon(Icons.add, size: 30),
        backgroundColor: Colors.teal,
      ),
    );
  }

  void _showAddProductDialog(BuildContext context) {
    final _productNameController = TextEditingController();
    final _quantityController = TextEditingController();
    final List<TextEditingController> _sizeControllers = [
      TextEditingController(), // Initialize with one size input field
    ];

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Add Product'),
          content: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _productNameController,
                  decoration: InputDecoration(
                    labelText: 'Product Name',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.shopping_basket),
                  ),
                  validator: (value) =>
                      value!.isEmpty ? 'Please enter a product name' : null,
                ),
                SizedBox(height: 12),
                TextFormField(
                  controller: _quantityController,
                  decoration: InputDecoration(
                    labelText: 'Quantity',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.production_quantity_limits),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value!.isEmpty) return 'Please enter a quantity';
                    if (int.tryParse(value) == null)
                      return 'Enter a valid number';
                    return null;
                  },
                ),
                SizedBox(height: 12),
                // Dynamic Size Input Section
                Column(
                  children: [
                    ..._sizeControllers.map((controller) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: controller,
                                decoration: InputDecoration(
                                  labelText: 'Size',
                                  border: OutlineInputBorder(),
                                  prefixIcon: Icon(Icons.format_size),
                                ),
                                validator: (value) {
                                  if (value!.isEmpty)
                                    return 'Please enter a size';
                                  return null;
                                },
                              ),
                            ),
                            IconButton(
                              icon:
                                  Icon(Icons.remove_circle, color: Colors.red),
                              onPressed: () {
                                if (_sizeControllers.length > 1) {
                                  _sizeControllers.remove(controller);
                                }
                              },
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    ElevatedButton(
                      onPressed: () {
                        _sizeControllers.add(TextEditingController());
                      },
                      child: Text('Add Size'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                        padding:
                            EdgeInsets.symmetric(vertical: 8, horizontal: 20),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  final sizes = _sizeControllers
                      .map((controller) => controller.text.trim())
                      .where((size) => size.isNotEmpty) // Ignore empty sizes
                      .toList();
                  if (sizes.isEmpty) {
                    // If no size is entered, show an error
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text('Please enter at least one size')));
                    return;
                  }
                  final product = Product(
                    productName: _productNameController.text,
                    quantity: int.parse(_quantityController.text),
                    sizes: sizes, // Pass list of sizes
                    price: 0, // Default value for price (not used here)
                  );
                  Provider.of<InventoryProvider>(context, listen: false)
                      .addProduct(product);
                  Navigator.pop(context);
                }
              },
              child: Text('Add'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
              ),
            ),
          ],
        );
      },
    );
  }
}
