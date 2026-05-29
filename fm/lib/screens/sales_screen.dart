import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../models/sales_entry.dart';
import '../providers/inventory_provider.dart';
import '../providers/sales_provider.dart';

class SalesScreen extends StatefulWidget {
  @override
  _SalesScreenState createState() => _SalesScreenState();
}

class _SalesScreenState extends State<SalesScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _shopNameController = TextEditingController();
  List<SalesEntry> salesEntries = [];
  double _totalCost = 0.0;

  String? selectedProduct;
  String? selectedSize;
  String? selectedDeliveryStatus = 'Delivery Pending'; // Default value

  void _calculateTotalCost() {
    _totalCost = salesEntries.fold(
      0.0,
          (sum, entry) => sum + entry.totalCost,
    );
    setState(() {});
  }

  void _addProductToSales(
      Product product,
      int quantity,
      double costPerProduct,
      String size,
      String paymentStatus,
      String paymentMode,
      String deliveryStatus) {
    setState(() {
      double totalCost = quantity * costPerProduct;
      salesEntries.add(SalesEntry(
        shopName: _shopNameController.text,
        productName: product.productName,
        quantity: quantity,
        size: size,
        price: product.price,
        costPerProduct: costPerProduct,
        totalCost: totalCost,
        paymentStatus: paymentStatus,
        paymentMode: paymentMode,
        date: DateTime.now(),
        deliveryStatus: deliveryStatus,
      ));
      _calculateTotalCost();
    });
  }

  void _submitSalesEntry() {
    if (_formKey.currentState!.validate()) {
      Provider.of<SalesProvider>(context, listen: false)
          .addSalesEntry(SalesEntry(
        shopName: _shopNameController.text,
        productName: '',
        quantity: 0,
        size: '',
        price: 0,
        costPerProduct: 0,
        totalCost: _totalCost,
        paymentStatus: 'Unpaid',
        paymentMode: '',
        date: DateTime.now(),
        deliveryStatus: 'Delivery Pending',
      ));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Sales entry added successfully!')),
      );
      Navigator.pop(context);
    }
  }

  void _showDeliveryStatusDialog(SalesEntry entry) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Update Delivery Status'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton(
                  style:
                  ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  onPressed: () {
                    setState(() {
                      entry.deliveryStatus = 'Delivered';
                    });
                    Navigator.pop(context);
                  },
                  child: Text('Mark as Delivered'),
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  style:
                  ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                  onPressed: () {
                    setState(() {
                      entry.deliveryStatus = 'Delivery Pending';
                    });
                    Navigator.pop(context);
                  },
                  child: Text('Mark as Delivery Pending'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final inventoryProvider = Provider.of<InventoryProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Sales Tracking'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Shop Name Input
              TextFormField(
                controller: _shopNameController,
                decoration: InputDecoration(
                  labelText: 'Shop Name',
                  filled: true,
                  fillColor: Colors.grey[200],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) =>
                value!.isEmpty ? 'Please enter shop name' : null,
              ),
              SizedBox(height: 16),

              // Product List
              Text('Products:',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  )),
              SizedBox(height: 8),
              ...salesEntries.map((entry) => Card(
                elevation: 3,
                margin: EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  title: Text(
                    'Product: ${entry.productName}',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Shop: ${entry.shopName}'),
                      Text('Quantity: ${entry.quantity}'),
                      Text('Size: ${entry.size}'),
                      Text('Price: ₹${entry.price.toStringAsFixed(2)}'),
                      Text(
                          'Cost per Product: ₹${entry.costPerProduct.toStringAsFixed(2)}'),
                      Text(
                          'Total Cost: ₹${entry.totalCost.toStringAsFixed(2)}'),
                      Text('Payment Status: ${entry.paymentStatus}'),
                      Text('Payment Mode: ${entry.paymentMode}'),
                      Text('Delivery Status: ${entry.deliveryStatus}'),
                      Text('Date: ${entry.date.toLocal()}'),
                    ],
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.local_shipping),
                    onPressed: () => _showDeliveryStatusDialog(entry),
                  ),
                ),
              )),

              // Add Product Button
              SizedBox(height: 16),
              ElevatedButton.icon(
                icon: Icon(Icons.add),
                label: Text('Add Product'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent, // Color for the button
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  _showProductSelectionDialog(inventoryProvider);
                },
              ),

              // Total Cost
              SizedBox(height: 24),
              Text('Total Cost: ₹${_totalCost.toStringAsFixed(2)}',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

              // Submit Button
              SizedBox(height: 16),
              Center(
                child: ElevatedButton(
                  onPressed: _submitSalesEntry,
                  child: Text('Submit Sales Entry'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showProductSelectionDialog(InventoryProvider inventoryProvider) {
    String? paymentStatus = 'Unpaid';
    String? paymentMode = 'Cash';
    String? deliveryStatus = 'Delivery Pending'; // Default delivery status
    TextEditingController costController = TextEditingController();
    TextEditingController quantityController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Select Product'),
          content: StatefulBuilder(
            builder: (context, setState) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Dropdown for Product
                    DropdownButtonFormField<String>(
                      value: selectedProduct,
                      hint: Text('Select Product'),
                      items: inventoryProvider.products
                          .map((product) => DropdownMenuItem(
                        value: product.productName,
                        child: Text(product.productName),
                      ))
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedProduct = value;
                          selectedSize =
                          null; // Reset size when product changes
                        });
                      },
                    ),
                    SizedBox(height: 12),

                    // Dropdown for Size (only shows if a product is selected)
                    DropdownButtonFormField<String>(
                      value: selectedSize,
                      hint: Text('Select Size'),
                      items: selectedProduct != null
                          ? inventoryProvider
                          .getSizesForProduct(selectedProduct!)
                          .map((size) => DropdownMenuItem(
                        value: size,
                        child: Text(size),
                      ))
                          .toList()
                          : [],
                      onChanged: (value) {
                        setState(() {
                          selectedSize = value;
                        });
                      },
                    ),
                    SizedBox(height: 12),

                    // Quantity
                    TextFormField(
                      controller: quantityController,
                      decoration: InputDecoration(labelText: 'Quantity'),
                      keyboardType: TextInputType.number,
                      style: TextStyle(fontSize: 16),
                    ),
                    SizedBox(height: 12),

                    // Cost per Product
                    TextFormField(
                      controller: costController,
                      decoration:
                      InputDecoration(labelText: 'Cost Per Product'),
                      keyboardType: TextInputType.number,
                      style: TextStyle(fontSize: 16),
                    ),
                    SizedBox(height: 12),

                    // Dropdown for Payment Status
                    DropdownButtonFormField<String>(
                      value: paymentStatus,
                      hint: Text('Select Payment Status'),
                      items: ['Paid', 'Unpaid', 'Partially Paid']
                          .map((status) => DropdownMenuItem(
                        value: status,
                        child: Text(status),
                      ))
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          paymentStatus = value!;
                        });
                      },
                    ),
                    SizedBox(height: 12),

                    // Dropdown for Payment Mode
                    DropdownButtonFormField<String>(
                      value: paymentMode,
                      hint: Text('Select Payment Mode'),
                      items: ['Cash', 'Cheque', 'UPI', 'Bank Transfer']
                          .map((mode) => DropdownMenuItem(
                        value: mode,
                        child: Text(mode),
                      ))
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          paymentMode = value!;
                        });
                      },
                    ),
                    SizedBox(height: 12),

                    // Dropdown for Delivery Status
                    DropdownButtonFormField<String>(
                      value: selectedDeliveryStatus,
                      hint: Text('Select Delivery Status'),
                      items: ['Delivery Pending', 'Delivered']
                          .map((status) => DropdownMenuItem(
                        value: status,
                        child: Text(status),
                      ))
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedDeliveryStatus = value!;
                        });
                      },
                    ),
                    SizedBox(height: 12),

                    // Submit Button
                    ElevatedButton(
                      onPressed: () {
                        if (selectedProduct != null &&
                            selectedSize != null &&
                            quantityController.text.isNotEmpty &&
                            costController.text.isNotEmpty) {
                          final product = inventoryProvider.products.firstWhere(
                                  (product) =>
                              product.productName == selectedProduct);
                          double costPerProduct =
                          double.parse(costController.text);
                          int quantity = int.parse(quantityController.text);

                          _addProductToSales(
                              product,
                              quantity,
                              costPerProduct,
                              selectedSize!,
                              paymentStatus!,
                              paymentMode!,
                              selectedDeliveryStatus!);

                          Navigator.pop(context);
                        }
                      },
                      child: Text('Add to Sales'),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
