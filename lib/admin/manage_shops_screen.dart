import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../models/shop_model.dart';
import '../configuration/constants.dart';

class ManageShopsScreen extends StatelessWidget {
  const ManageShopsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);
    final shops = firestoreService.shops;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Shops & Vendors'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: shops.length,
        itemBuilder: (context, index) {
          final s = shops[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(s.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${s.category} • Shopkeeper: ${s.shopkeeperName}'),
              trailing: Text(s.phoneNumber, style: const TextStyle(fontSize: 12, color: AppConstants.primaryGreen)),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text('REGISTER SHOP'),
        onPressed: () => _showAddShopDialog(context, firestoreService),
      ),
    );
  }

  void _showAddShopDialog(BuildContext context, FirestoreService service) {
    final nameCtrl = TextEditingController();
    final catCtrl = TextEditingController(text: 'Grocery Stores');
    final keeperCtrl = TextEditingController();
    final locCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Register Society Shop'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Shop Name')),
            const SizedBox(height: 8),
            TextField(controller: catCtrl, decoration: const InputDecoration(labelText: 'Category')),
            const SizedBox(height: 8),
            TextField(controller: keeperCtrl, decoration: const InputDecoration(labelText: 'Shopkeeper Name')),
            const SizedBox(height: 8),
            TextField(controller: locCtrl, decoration: const InputDecoration(labelText: 'Location / Tower')),
            const SizedBox(height: 8),
            TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'Contact Phone')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('CANCEL')),
          ElevatedButton(
            child: const Text('SAVE SHOP'),
            onPressed: () {
              if (nameCtrl.text.isNotEmpty) {
                final newShop = ShopModel(
                  id: 'shop_${DateTime.now().millisecondsSinceEpoch}',
                  name: nameCtrl.text.trim(),
                  category: catCtrl.text.trim(),
                  shopkeeperName: keeperCtrl.text.trim(),
                  locationOrTower: locCtrl.text.trim(),
                  phoneNumber: phoneCtrl.text.trim(),
                  whatsAppNumber: phoneCtrl.text.trim(),
                  photoUrl: 'https://picsum.photos/id/1080/400/250',
                );
                service.addShop(newShop);
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
    );
  }
}
