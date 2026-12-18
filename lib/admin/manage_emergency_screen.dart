import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../models/emergency_contact_model.dart';

class ManageEmergencyScreen extends StatelessWidget {
  const ManageEmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);
    final emergencyList = firestoreService.emergencyContacts;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Emergency Contacts'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: emergencyList.length,
        itemBuilder: (context, index) {
          final item = emergencyList[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${item.category} • ${item.phoneNumber}'),
              trailing: const Icon(Icons.edit, color: Colors.grey),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add_call),
        label: const Text('ADD HELPLINE'),
        onPressed: () => _showAddDialog(context, firestoreService),
      ),
    );
  }

  void _showAddDialog(BuildContext context, FirestoreService service) {
    final titleCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final catCtrl = TextEditingController(text: 'General');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Emergency Helpline'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'Helpline Title')),
            const SizedBox(height: 8),
            TextField(controller: catCtrl, decoration: const InputDecoration(labelText: 'Category')),
            const SizedBox(height: 8),
            TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'Phone Number')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('CANCEL')),
          ElevatedButton(
            child: const Text('SAVE'),
            onPressed: () {
              if (titleCtrl.text.isNotEmpty) {
                final newContact = EmergencyContactModel(
                  id: 'em_${DateTime.now().millisecondsSinceEpoch}',
                  title: titleCtrl.text.trim(),
                  category: catCtrl.text.trim(),
                  phoneNumber: phoneCtrl.text.trim(),
                );
                service.addEmergencyContact(newContact);
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
    );
  }
}
