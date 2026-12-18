import 'package:flutter/material.dart';
import '../models/complaint_model.dart';
import '../configuration/constants.dart';
import '../widgets/status_badge.dart';

class ComplaintDetailScreen extends StatelessWidget {
  final ComplaintModel complaint;

  const ComplaintDetailScreen({super.key, required this.complaint});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Complaint Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                StatusBadge(status: complaint.status),
                const Spacer(),
                Text(complaint.complaintDate, style: const TextStyle(color: AppConstants.textMuted)),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              complaint.title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppConstants.textDark),
            ),
            const SizedBox(height: 4),
            Text(
              'Category: ${complaint.category} • Flat: ${complaint.towerNumber} - ${complaint.flatNumber}',
              style: const TextStyle(fontSize: 13, color: AppConstants.primaryGreen, fontWeight: FontWeight.w600),
            ),
            const Divider(height: 30),
            const Text('Description', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 6),
            Text(complaint.description, style: const TextStyle(fontSize: 14, height: 1.4)),
            const SizedBox(height: 20),
            if (complaint.photoUrl.isNotEmpty) ...[
              const Text('Attached Image', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(complaint.photoUrl, height: 200, width: double.infinity, fit: BoxFit.cover),
              ),
              const SizedBox(height: 20),
            ],
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppConstants.cardBorderColor),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('RWA Resolution & Action Log', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  const SizedBox(height: 8),
                  Text('Assigned Staff: ${complaint.assignedStaffName}', style: const TextStyle(fontSize: 13)),
                  const SizedBox(height: 4),
                  Text('Admin Remarks: ${complaint.adminRemarks.isNotEmpty ? complaint.adminRemarks : 'No updates yet.'}',
                      style: const TextStyle(fontSize: 13, color: AppConstants.textMuted)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
