import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../services/auth_service.dart';
import '../configuration/constants.dart';
import '../widgets/status_badge.dart';
import '../widgets/empty_state_widget.dart';
import 'add_complaint_screen.dart';
import 'complaint_detail_screen.dart';

class ComplaintsScreen extends StatelessWidget {
  const ComplaintsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);
    final authService = Provider.of<AuthService>(context);

    final complaints = firestoreService.complaints.where((c) {
      return c.residentUid == (authService.currentUser?.uid ?? '') ||
          authService.currentUser?.isAdmin == true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Complaints & Suggestions'),
      ),
      body: complaints.isEmpty
          ? const EmptyStateWidget(
              title: 'No Registered Complaints',
              message: 'Tap the "+" button below to register a maintenance, security, or lift complaint.',
              icon: Icons.checklist_outlined,
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: complaints.length,
              itemBuilder: (context, index) {
                final complaint = complaints[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(14),
                    title: Row(
                      children: [
                        Expanded(
                          child: Text(
                            complaint.title,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                        ),
                        StatusBadge(status: complaint.status),
                      ],
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 6),
                        Text('Category: ${complaint.category} • Date: ${complaint.complaintDate}'),
                        Text('Flat: ${complaint.towerNumber} - ${complaint.flatNumber}', style: const TextStyle(fontSize: 12, color: AppConstants.textMuted)),
                      ],
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ComplaintDetailScreen(complaint: complaint),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text('NEW COMPLAINT'),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddComplaintScreen()),
          );
        },
      ),
    );
  }
}
