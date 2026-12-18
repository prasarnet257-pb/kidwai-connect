import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../services/auth_service.dart';
import '../configuration/constants.dart';
import '../models/product_model.dart';

class ShopkeeperDashboardScreen extends StatelessWidget {
  const ShopkeeperDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);
    final authService = Provider.of<AuthService>(context);

    final shopOrders = firestoreService.orders;
    final shopProducts = firestoreService.products;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Shopkeeper Portal'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.shopping_bag), text: 'Customer Orders'),
              Tab(icon: Icon(Icons.inventory), text: 'Product Catalog'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Tab 1: Orders
            ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: shopOrders.length,
              itemBuilder: (context, index) {
                final order = shopOrders[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Order ID: ${order.id}', style: const TextStyle(fontWeight: FontWeight.bold)),
                        Text('Resident: ${order.residentName} (${order.towerNumber} - ${order.flatNumber})'),
                        Text('Phone: ${order.residentPhone}'),
                        const SizedBox(height: 8),
                        Text('Status: ${order.orderStatus}', style: const TextStyle(color: AppConstants.primaryGreen, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        DropdownButton<String>(
                          value: order.orderStatus,
                          isExpanded: true,
                          items: ['New Order', 'Accepted', 'Preparing', 'Out for Delivery', 'Delivered', 'Cancelled']
                              .map((status) => DropdownMenuItem(value: status, child: Text('Update Status: $status')))
                              .toList(),
                          onChanged: (newStatus) {
                            if (newStatus != null) {
                              firestoreService.updateOrderStatus(order.id, newStatus);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            // Tab 2: Products Management
            ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: shopProducts.length,
              itemBuilder: (context, index) {
                final product = shopProducts[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    title: Text(product.name),
                    subtitle: Text('₹${product.price} ${product.unit}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.edit, color: AppConstants.primaryGreen),
                      onPressed: () {
                        // Quick price edit dialog
                        _showEditPriceDialog(context, product, firestoreService);
                      },
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showEditPriceDialog(BuildContext context, ProductModel product, FirestoreService service) {
    final controller = TextEditingController(text: product.price.toStringAsFixed(0));
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit Price: ${product.name}'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'New Price (₹)'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('CANCEL')),
          ElevatedButton(
            child: const Text('SAVE'),
            onPressed: () {
              final newPrice = double.tryParse(controller.text.trim()) ?? product.price;
              final updated = ProductModel(
                id: product.id,
                shopId: product.shopId,
                name: product.name,
                category: product.category,
                price: newPrice,
                unit: product.unit,
                imageUrl: product.imageUrl,
                isAvailable: product.isAvailable,
                lastUpdated: DateTime.now().toString().split(' ')[0],
              );
              service.updateProduct(updated);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
