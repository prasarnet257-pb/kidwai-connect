import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../services/location_service.dart';
import '../configuration/constants.dart';

class VendorPriceListScreen extends StatelessWidget {
  const VendorPriceListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);
    final products = firestoreService.products;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Fruit & Vegetable Rates'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppConstants.lightGreenBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppConstants.primaryGreen),
              ),
              child: Row(
                children: const [
                  Icon(Icons.calendar_today_outlined, color: AppConstants.primaryGreen, size: 24),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Daily Updated Rates - East Kidwai Nagar Vendor Market\nPrices verified today.',
                      style: TextStyle(fontSize: 13, color: AppConstants.primaryGreen, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Vegetable & Fruit Price Board',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppConstants.textDark),
            ),
            const SizedBox(height: 12),
            ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            product.imageUrl,
                            width: 54,
                            height: 54,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 54,
                              height: 54,
                              color: AppConstants.lightGreenBg,
                              child: const Icon(Icons.eco, color: AppConstants.primaryGreen),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.name,
                                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Category: ${product.category}',
                                style: const TextStyle(fontSize: 12, color: AppConstants.textMuted),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '₹${product.price.toStringAsFixed(0)}',
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppConstants.primaryGreen),
                            ),
                            Text(product.unit, style: const TextStyle(fontSize: 11, color: AppConstants.textMuted)),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF25D366),
                minimumSize: const Size(double.infinity, 48),
              ),
              icon: const Icon(Icons.chat),
              label: const Text('ORDER FRESH VEGETABLES ON WHATSAPP'),
              onPressed: () => LocationService.launchWhatsApp(
                phoneNumber: '+919873112345',
                message: 'Hello, I want to order fresh vegetables & fruits from today\'s price list.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
