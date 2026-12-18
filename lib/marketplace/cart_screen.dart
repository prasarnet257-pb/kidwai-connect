import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../services/auth_service.dart';
import '../services/location_service.dart';
import '../configuration/constants.dart';
import '../models/order_model.dart';
import '../widgets/empty_state_widget.dart';
import 'my_orders_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final TextEditingController _notesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    final firestoreService = Provider.of<FirestoreService>(context);

    // Mock cart items based on available products for testing demonstration
    final availableProducts = firestoreService.products;
    final cartItems = availableProducts.take(2).map((p) {
      return OrderItemModel(
        productId: p.id,
        productName: p.name,
        price: p.price,
        quantity: 2,
        unit: p.unit,
      );
    }).toList();

    final double totalAmount = cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping Cart & Order'),
      ),
      body: cartItems.isEmpty
          ? const EmptyStateWidget(
              title: 'Your Cart is Empty',
              message: 'Select items from local shops in the Marketplace to start an order.',
              icon: Icons.remove_shopping_cart,
            )
          : Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      const Text(
                        'Order Items',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      ...cartItems.map((item) => Card(
                            margin: const EdgeInsets.only(bottom: 8),
                            child: ListTile(
                              title: Text(item.productName, style: const TextStyle(fontWeight: FontWeight.bold)),
                              subtitle: Text('₹${item.price.toStringAsFixed(0)} x ${item.quantity} ${item.unit}'),
                              trailing: Text(
                                '₹${item.totalPrice.toStringAsFixed(0)}',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppConstants.primaryGreen),
                              ),
                            ),
                          )),
                      const Divider(height: 30),
                      const Text(
                        'Delivery Address & Notes',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppConstants.lightGreenBg,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Delivery to: ${authService.currentUser?.fullName ?? 'Resident'} '
                          '(${authService.currentUser?.towerNumber ?? 'Tower T1'} - ${authService.currentUser?.flatNumber ?? '101'})',
                          style: const TextStyle(fontWeight: FontWeight.w600, color: AppConstants.primaryGreen),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _notesController,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          hintText: 'Add special delivery instructions (e.g. Leave at door)',
                          labelText: 'Delivery Notes',
                        ),
                      ),
                    ],
                  ),
                ),

                // Bottom Checkout Bar
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, -2))],
                  ),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('Total Amount', style: TextStyle(fontSize: 12, color: AppConstants.textMuted)),
                          Text(
                            '₹${totalAmount.toStringAsFixed(0)}',
                            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppConstants.primaryGreen),
                          ),
                        ],
                      ),
                      const Spacer(),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.send_rounded),
                        label: const Text('PLACE ORDER'),
                        onPressed: () {
                          final newOrder = OrderModel(
                            id: 'order_${DateTime.now().millisecondsSinceEpoch}',
                            residentUid: authService.currentUser?.uid ?? 'res_1',
                            residentName: authService.currentUser?.fullName ?? 'Resident',
                            residentPhone: authService.currentUser?.phoneNumber ?? '+91 98100 00000',
                            towerNumber: authService.currentUser?.towerNumber ?? 'Tower T1',
                            flatNumber: authService.currentUser?.flatNumber ?? 'T1-101',
                            shopId: 'shop_1',
                            shopName: 'Kidwai Fresh Vegetables & Fruits',
                            items: cartItems,
                            totalAmount: totalAmount,
                            deliveryInstructions: _notesController.text.trim(),
                            orderStatus: 'New Order',
                            orderDate: DateTime.now().toString().split('.')[0],
                          );

                          firestoreService.submitOrder(newOrder);

                          // Open WhatsApp to send order summary directly to shopkeeper
                          final orderText = 'New Order from ${newOrder.residentName} (${newOrder.towerNumber} - ${newOrder.flatNumber}):\n' +
                              cartItems.map((e) => '- ${e.productName} x ${e.quantity}').join('\n') +
                              '\nTotal: ₹${totalAmount.toStringAsFixed(0)}';

                          LocationService.launchWhatsApp(
                            phoneNumber: '+919873112345',
                            message: orderText,
                          );

                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const MyOrdersScreen()),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
