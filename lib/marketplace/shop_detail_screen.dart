import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/shop_model.dart';
import '../services/firestore_service.dart';
import '../services/location_service.dart';
import '../configuration/constants.dart';
import 'cart_screen.dart';

class ShopDetailScreen extends StatefulWidget {
  final ShopModel shop;

  const ShopDetailScreen({super.key, required this.shop});

  @override
  State<ShopDetailScreen> createState() => _ShopDetailScreenState();
}

class _ShopDetailScreenState extends State<ShopDetailScreen> {
  final Map<String, int> _cartQuantities = {};

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);
    final shopProducts = firestoreService.products.where((p) => p.shopId == widget.shop.id || widget.shop.id == 'shop_1').toList();

    int totalCartItems = _cartQuantities.values.fold(0, (sum, q) => sum + q);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.shop.name),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CartScreen()),
                  );
                },
              ),
              if (totalCartItems > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                    child: Text(
                      '$totalCartItems',
                      style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                widget.shop.photoUrl,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 140,
                  color: AppConstants.lightGreenBg,
                  child: const Icon(Icons.store, size: 54, color: AppConstants.primaryGreen),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              widget.shop.name,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppConstants.textDark),
            ),
            const SizedBox(height: 4),
            Text(
              '${widget.shop.category} • ${widget.shop.locationOrTower}',
              style: const TextStyle(fontSize: 14, color: AppConstants.textMuted),
            ),
            const SizedBox(height: 4),
            Text(
              'Shopkeeper: ${widget.shop.shopkeeperName} • Timing: ${widget.shop.openingHours}',
              style: const TextStyle(fontSize: 12, color: AppConstants.textMuted),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.call, size: 18),
                    label: const Text('CALL SHOP'),
                    onPressed: () => LocationService.makePhoneCall(widget.shop.phoneNumber),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF25D366)),
                    icon: const Icon(Icons.chat, size: 18),
                    label: const Text('WHATSAPP'),
                    onPressed: () => LocationService.launchWhatsApp(
                      phoneNumber: widget.shop.whatsAppNumber,
                      message: 'Hello ${widget.shop.shopkeeperName}, I would like to place an order from ${widget.shop.name}.',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Available Products & Items',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppConstants.textDark),
            ),
            const SizedBox(height: 12),
            shopProducts.isEmpty
                ? Container(
                    padding: const EdgeInsets.all(24),
                    alignment: Alignment.center,
                    child: const Text('No products currently listed for this shop. Call directly to order.'),
                  )
                : ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: shopProducts.length,
                    itemBuilder: (context, index) {
                      final product = shopProducts[index];
                      final qty = _cartQuantities[product.id] ?? 0;
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          title: Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text('₹${product.price.toStringAsFixed(0)} ${product.unit}'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (qty > 0)
                                IconButton(
                                  icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                                  onPressed: () {
                                    setState(() {
                                      if (qty > 1) {
                                        _cartQuantities[product.id] = qty - 1;
                                      } else {
                                        _cartQuantities.remove(product.id);
                                      }
                                    });
                                  },
                                ),
                              if (qty > 0)
                                Text('$qty', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              IconButton(
                                icon: const Icon(Icons.add_circle, color: AppConstants.primaryGreen),
                                onPressed: () {
                                  setState(() {
                                    _cartQuantities[product.id] = qty + 1;
                                  });

                                  ScaffoldMessenger.of(context).hideCurrentSnackBar();
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Added ${product.name} to Cart'),
                                      duration: const Duration(seconds: 1),
                                    ),
                                  );
                                },
                              ),
                            ],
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
}
