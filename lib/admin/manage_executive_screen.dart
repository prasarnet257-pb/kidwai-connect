import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../models/rwa_executive_model.dart';

class ManageExecutiveScreen extends StatelessWidget {
  const ManageExecutiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);
    final members = firestoreService.executiveMembers;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage RWA Executive Members'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: members.length,
        itemBuilder: (context, index) {
          final m = members[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(m.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${m.designation} • ${m.towerOrArea}'),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                onPressed: () {
                  firestoreService.deleteExecutiveMember(m.id);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Removed ${m.name} from committee.')),
                  );
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text('ADD MEMBER'),
        onPressed: () => _showAddDialog(context, firestoreService),
      ),
    );
  }

  void _showAddDialog(BuildContext context, FirestoreService service) {
    final nameCtrl = TextEditingController();
    final desigCtrl = TextEditingController();
    final towerCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add RWA Committee Member'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Full Name')),
            const SizedBox(height: 8),
            TextField(controller: desigCtrl, decoration: const InputDecoration(labelText: 'Designation (e.g. Secretary)')),
            const SizedBox(height: 8),
            TextField(controller: towerCtrl, decoration: const InputDecoration(labelText: 'Tower / Flat Responsibility')),
            const SizedBox(height: 8),
            TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'Public Phone (Optional)')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('CANCEL')),
          ElevatedButton(
            child: const Text('SAVE MEMBER'),
            onPressed: () {
              if (nameCtrl.text.isNotEmpty) {
                final newMember = RwaExecutiveModel(
                  id: 'exec_${DateTime.now().millisecondsSinceEpoch}',
                  name: nameCtrl.text.trim(),
                  designation: desigCtrl.text.trim(),
                  towerOrArea: towerCtrl.text.trim(),
                  publicPhoneNumber: phoneCtrl.text.trim(),
                  isAuthorizedToDisplayContact: phoneCtrl.text.isNotEmpty,
                  displayOrder: 10,
                );
                service.addExecutiveMember(newMember);
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
    );
  }
}
