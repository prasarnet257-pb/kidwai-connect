import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../configuration/constants.dart';

class ManageResidentsScreen extends StatelessWidget {
  const ManageResidentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);
    final residents = firestoreService.residents;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resident Registration Approvals'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: residents.length,
        itemBuilder: (context, index) {
          final res = residents[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(res.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${res.towerNumber} - Flat ${res.flatNumber} (${res.residentCategory})'),
              trailing: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: res.isVerified ? Colors.grey.shade400 : AppConstants.primaryGreen,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                ),
                child: Text(res.isVerified ? 'VERIFIED' : 'APPROVE', style: const TextStyle(fontSize: 11)),
                onPressed: () {
                  if (!res.isVerified) {
                    final updated = firestoreService.residents[index];
                    firestoreService.updateResident(
                      updated,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${res.name} approved as Verified Resident.')),
                    );
                  }
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
