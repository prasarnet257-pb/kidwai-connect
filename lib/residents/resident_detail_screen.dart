import 'package:flutter/material.dart';
import '../models/resident_model.dart';
import '../configuration/constants.dart';
import '../services/location_service.dart';
import '../widgets/status_badge.dart';

class ResidentDetailScreen extends StatelessWidget {
  final ResidentModel resident;

  const ResidentDetailScreen({super.key, required this.resident});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resident Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Center(
              child: CircleAvatar(
                radius: 54,
                backgroundColor: AppConstants.lightGreenBg,
                backgroundImage:
                    resident.photoUrl.isNotEmpty ? NetworkImage(resident.photoUrl) : null,
                child: resident.photoUrl.isEmpty
                    ? const Icon(Icons.person, size: 54, color: AppConstants.primaryGreen)
                    : null,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              resident.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppConstants.textDark),
            ),
            const SizedBox(height: 6),
            StatusBadge(status: resident.isVerified ? 'Verified Resident' : 'Unverified'),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppConstants.cardBorderColor),
              ),
              child: Column(
                children: [
                  _buildDetailRow(Icons.domain, 'Tower Number', resident.towerNumber),
                  const Divider(),
                  _buildDetailRow(Icons.door_front_door_outlined, 'Flat Number', resident.flatNumber),
                  const Divider(),
                  _buildDetailRow(Icons.layers, 'Floor', resident.floorNumber),
                  const Divider(),
                  _buildDetailRow(Icons.badge_outlined, 'Resident Category', resident.residentCategory),
                ],
              ),
            ),
            const SizedBox(height: 20),
            if (resident.hasConsentedToContact && resident.publicPhone.isNotEmpty) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppConstants.lightGreenBg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppConstants.primaryGreen),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Contact Authorized by Resident',
                      style: TextStyle(fontWeight: FontWeight.bold, color: AppConstants.primaryGreen),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton.icon(
                          icon: const Icon(Icons.call),
                          label: const Text('CALL'),
                          onPressed: () => LocationService.makePhoneCall(resident.publicPhone),
                        ),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF25D366)),
                          icon: const Icon(Icons.chat),
                          label: const Text('WHATSAPP'),
                          onPressed: () => LocationService.launchWhatsApp(
                            phoneNumber: resident.publicPhone,
                            message: 'Hello ${resident.name}, I am a fellow resident from Type 5 East Kidwai Nagar.',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ] else ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.lock_outline, color: Colors.grey),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Direct contact details are hidden to protect privacy per society guidelines.',
                        style: TextStyle(fontSize: 12, color: AppConstants.textMuted),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: AppConstants.primaryGreen, size: 20),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(fontSize: 14, color: AppConstants.textMuted)),
          const Spacer(),
          Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppConstants.textDark)),
        ],
      ),
    );
  }
}
