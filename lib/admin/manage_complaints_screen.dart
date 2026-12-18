import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../widgets/status_badge.dart';

class ManageComplaintsScreen extends StatelessWidget {
  const ManageComplaintsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);
    final complaints = firestoreService.complaints;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Complaint Resolution Desk'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: complaints.length,
        itemBuilder: (context, index) {
          final c = complaints[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(c.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
                      StatusBadge(status: c.status),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text('Resident: ${c.residentName} (${c.towerNumber} - ${c.flatNumber})'),
                  Text('Category: ${c.category} • Date: ${c.complaintDate}'),
                  const SizedBox(height: 12),
                  DropdownButton<String>(
                    value: c.status,
                    isExpanded: true,
                    items: ['Submitted', 'Under Review', 'Assigned', 'In Progress', 'Resolved', 'Closed']
                        .map((st) => DropdownMenuItem(value: st, child: Text('Update Status: $st')))
                        .toList(),
                    onChanged: (newStatus) {
                      if (newStatus != null) {
                        firestoreService.updateComplaintStatus(c.id, newStatus, 'NBCC Maintenance Staff', 'Inspected & Resolved');
                      }
                    },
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
