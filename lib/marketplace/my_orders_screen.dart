import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../services/auth_service.dart';
import '../services/location_service.dart';
import '../configuration/constants.dart';
import '../widgets/status_badge.dart';
import '../widgets/empty_state_widget.dart';

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);
    final authService = Provider.of<AuthService>(context);

    final userOrders = firestoreService.orders.where((o) {
      return o.residentUid == (authService.currentUser?.uid ?? '') || o.residentUid == 'res_1';
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders & History'),
      ),
      body: userOrders.isEmpty
          ? const EmptyStateWidget(
              title: 'No Orders Placed Yet',
              message: 'Orders placed with society shops will appear here for live status tracking.',
              icon: Icons.receipt_long_outlined,
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: userOrders.length,
              itemBuilder: (context, index) {
                final order = userOrders[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              order.shopName,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            const Spacer(),
                            StatusBadge(status: order.orderStatus),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text('Order Date: ${order.orderDate}', style: const TextStyle(fontSize: 12, color: AppConstants.textMuted)),
                        const Divider(height: 20),
                        ...order.items.map((item) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 2.0),
                              child: Row(
                                children: [
                                  Text('${item.productName} x${item.quantity}', style: const TextStyle(fontSize: 14)),
                                  const Spacer(),
                                  Text('₹${item.totalPrice.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.w600)),
                                ],
                              ),
                            )),
                        const Divider(height: 20),
                        Row(
                          children: [
                            const Text('Total Paid / Due:', style: TextStyle(fontWeight: FontWeight.bold)),
                            const Spacer(),
                            Text(
                              '₹${order.totalAmount.toStringAsFixed(0)}',
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppConstants.primaryGreen),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              ),
                              icon: const Icon(Icons.chat_bubble_outline, size: 16, color: Color(0xFF25D366)),
                              label: const Text('CONTACT SHOP', style: TextStyle(fontSize: 12, color: Color(0xFF25D366))),
                              onPressed: () => LocationService.launchWhatsApp(
                                phoneNumber: '+919873112345',
                                message: 'Hi, inquiring about my order #${order.id} status (${order.orderStatus}).',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
