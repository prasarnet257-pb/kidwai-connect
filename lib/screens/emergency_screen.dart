import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../services/location_service.dart';
import '../configuration/constants.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);
    final emergencyList = firestoreService.emergencyContacts;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppConstants.accentRed,
        title: const Text('24x7 Emergency Helplines'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFFEBEE),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppConstants.accentRed, width: 1.2),
              ),
              child: Row(
                children: const [
                  Icon(Icons.warning_amber_rounded, color: AppConstants.accentRed, size: 32),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Tap any helpline button below for immediate 1-tap call dialing.',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFB71C1C),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: emergencyList.length,
              itemBuilder: (context, index) {
                final item = emergencyList[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: AppConstants.cardBorderColor),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: const BoxDecoration(
                            color: Color(0xFFFFEBEE),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(_getIcon(item.category), color: AppConstants.accentRed, size: 26),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: AppConstants.textDark,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                item.phoneNumber,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppConstants.accentRed,
                                ),
                              ),
                              if (item.description.isNotEmpty) ...[
                                const SizedBox(height: 2),
                                Text(
                                  item.description,
                                  style: const TextStyle(fontSize: 12, color: AppConstants.textMuted),
                                ),
                              ],
                            ],
                          ),
                        ),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppConstants.accentRed,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          ),
                          icon: const Icon(Icons.call, size: 18),
                          label: const Text('CALL'),
                          onPressed: () => LocationService.makePhoneCall(item.phoneNumber),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIcon(String category) {
    switch (category.toLowerCase()) {
      case 'police':
        return Icons.local_police;
      case 'fire services':
        return Icons.local_fire_department;
      case 'ambulance':
      case 'nearest hospital':
        return Icons.local_hospital;
      case 'security office':
        return Icons.security;
      case 'electricity':
        return Icons.flash_on;
      case 'lift emergency':
        return Icons.elevator;
      default:
        return Icons.phone_in_talk;
    }
  }
}
