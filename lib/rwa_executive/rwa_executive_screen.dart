import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../services/location_service.dart';
import '../configuration/constants.dart';
import '../models/rwa_executive_model.dart';
import '../widgets/empty_state_widget.dart';

class RwaExecutiveScreen extends StatelessWidget {
  const RwaExecutiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);
    final executives = firestoreService.executiveMembers;

    return Scaffold(
      appBar: AppBar(
        title: const Text('RWA Executive Committee'),
      ),
      body: executives.isEmpty
          ? const EmptyStateWidget(
              title: 'No Executive Members Listed',
              message: 'Executive committee list will be loaded shortly.',
              icon: Icons.groups_outlined,
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: executives.length,
              itemBuilder: (context, index) {
                final member = executives[index];
                return _buildExecutiveCard(member);
              },
            ),
    );
  }

  Widget _buildExecutiveCard(RwaExecutiveModel member) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AppConstants.cardBorderColor),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 36,
              backgroundColor: AppConstants.lightGreenBg,
              backgroundImage: member.photoUrl.isNotEmpty ? NetworkImage(member.photoUrl) : null,
              child: member.photoUrl.isEmpty
                  ? const Icon(Icons.person, size: 36, color: AppConstants.primaryGreen)
                  : null,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppConstants.lightGreenBg,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      member.designation.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: AppConstants.primaryGreen,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    member.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppConstants.textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.domain, size: 15, color: AppConstants.textMuted),
                      const SizedBox(width: 4),
                      Text(
                        member.towerOrArea,
                        style: const TextStyle(fontSize: 13, color: AppConstants.textMuted),
                      ),
                    ],
                  ),
                  if (member.isAuthorizedToDisplayContact && member.publicPhoneNumber.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          icon: const Icon(Icons.call, size: 14),
                          label: const Text('CALL', style: TextStyle(fontSize: 12)),
                          onPressed: () => LocationService.makePhoneCall(member.publicPhoneNumber),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF25D366),
                            side: const BorderSide(color: Color(0xFF25D366)),
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          icon: const Icon(Icons.chat_bubble_outline, size: 14),
                          label: const Text('WHATSAPP', style: TextStyle(fontSize: 12)),
                          onPressed: () => LocationService.launchWhatsApp(
                            phoneNumber: member.publicPhoneNumber,
                            message: 'Hello ${member.name} (${member.designation}), I am a resident of Type 5 East Kidwai Nagar.',
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
