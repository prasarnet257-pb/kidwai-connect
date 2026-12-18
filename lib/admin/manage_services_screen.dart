import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../models/service_provider_model.dart';
import '../configuration/constants.dart';

class ManageServicesScreen extends StatelessWidget {
  const ManageServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);
    final providers = firestoreService.serviceProviders;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Domestic Help & Services'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: providers.length,
        itemBuilder: (context, index) {
          final sp = providers[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(sp.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${sp.category} • ${sp.phoneNumber}'),
              trailing: Switch(
                value: sp.isRwaVerified,
                activeColor: AppConstants.primaryGreen,
                onChanged: (val) {
                  final updated = ServiceProviderModel(
                    id: sp.id,
                    name: sp.name,
                    category: sp.category,
                    phoneNumber: sp.phoneNumber,
                    photoUrl: sp.photoUrl,
                    availability: sp.availability,
                    towersServed: sp.towersServed,
                    experienceYears: sp.experienceYears,
                    description: sp.description,
                    isRwaVerified: val,
                    verificationBadgeDate: DateTime.now().toString().split(' ')[0],
                  );
                  firestoreService.updateServiceProvider(updated);
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text('ADD PROVIDER'),
        onPressed: () => _showAddDialog(context, firestoreService),
      ),
    );
  }

  void _showAddDialog(BuildContext context, FirestoreService service) {
    final nameCtrl = TextEditingController();
    final catCtrl = TextEditingController(text: 'House Maids');
    final phoneCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Domestic Help / Service Listing'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Name')),
            const SizedBox(height: 8),
            TextField(controller: catCtrl, decoration: const InputDecoration(labelText: 'Category')),
            const SizedBox(height: 8),
            TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'Mobile Number')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('CANCEL')),
          ElevatedButton(
            child: const Text('SAVE'),
            onPressed: () {
              if (nameCtrl.text.isNotEmpty) {
                final newSp = ServiceProviderModel(
                  id: 'sp_${DateTime.now().millisecondsSinceEpoch}',
                  name: nameCtrl.text.trim(),
                  category: catCtrl.text.trim(),
                  phoneNumber: phoneCtrl.text.trim(),
                  towersServed: ['Tower T1', 'Tower T2'],
                  isRwaVerified: true,
                );
                service.addServiceProvider(newSp);
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
    );
  }
}
