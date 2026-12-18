import 'package:flutter/material.dart';
import '../configuration/constants.dart';

class AdminLogsScreen extends StatelessWidget {
  const AdminLogsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mockLogs = [
      {'action': 'Approved Resident Registration', 'user': 'Shri Rajesh Kumar Sharma (President)', 'target': 'T1-102 (Pooja Agarwal)', 'time': '17 Dec 2026, 04:30 PM'},
      {'action': 'Updated Executive Member', 'user': 'Shri Manoj Chawla (Secretary)', 'target': 'Dr. Anita Verma (VP)', 'time': '16 Dec 2026, 11:15 AM'},
      {'action': 'Published Official Notice', 'user': 'RWA Office', 'target': 'Water Supply Interruption', 'time': '15 Dec 2026, 09:00 AM'},
      {'action': 'Resolved Complaint #comp_101', 'user': 'NBCC Maintenance Staff', 'target': 'Lift Servicing T6', 'time': '14 Dec 2026, 02:45 PM'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Administrative Security Audit Logs'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mockLogs.length,
        itemBuilder: (context, index) {
          final log = mockLogs[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: const Icon(Icons.history_toggle_off, color: AppConstants.primaryGreen),
              title: Text(log['action']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              subtitle: Text('By: ${log['user']}\nTarget: ${log['target']}'),
              trailing: Text(log['time']!, style: const TextStyle(fontSize: 10, color: AppConstants.textMuted)),
            ),
          );
        },
      ),
    );
  }
}
