import 'package:flutter/material.dart';
import '../models/service_provider_model.dart';
import '../configuration/constants.dart';
import '../services/location_service.dart';
import '../widgets/disclaimer_banner.dart';

class ServiceProviderDetailScreen extends StatelessWidget {
  final ServiceProviderModel provider;

  const ServiceProviderDetailScreen({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Service Provider Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: AppConstants.lightGreenBg,
                backgroundImage: provider.photoUrl.isNotEmpty ? NetworkImage(provider.photoUrl) : null,
                child: provider.photoUrl.isEmpty
                    ? const Icon(Icons.person, size: 50, color: AppConstants.primaryGreen)
                    : null,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  provider.name,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppConstants.textDark),
                ),
                if (provider.isRwaVerified) ...[
                  const SizedBox(width: 6),
                  const Icon(Icons.verified, color: AppConstants.primaryGreen, size: 22),
                ],
              ],
            ),
            const SizedBox(height: 4),
            Text(
              provider.category,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppConstants.primaryGreen),
            ),
            const SizedBox(height: 16),

            const DisclaimerBanner(
              message: AppConstants.serviceDisclaimer,
            ),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppConstants.cardBorderColor),
              ),
              child: Column(
                children: [
                  _buildDetailRow(Icons.work_history_outlined, 'Experience', provider.experienceYears),
                  const Divider(),
                  _buildDetailRow(Icons.access_time, 'Availability', provider.availability),
                  const Divider(),
                  _buildDetailRow(Icons.domain, 'Towers Served', provider.towersServed.join(', ')),
                  if (provider.description.isNotEmpty) ...[
                    const Divider(),
                    _buildDetailRow(Icons.description_outlined, 'Description', provider.description),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.call),
                    label: const Text('CALL NOW'),
                    onPressed: () => LocationService.makePhoneCall(provider.phoneNumber),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF25D366)),
                    icon: const Icon(Icons.chat),
                    label: const Text('WHATSAPP'),
                    onPressed: () => LocationService.launchWhatsApp(
                      phoneNumber: provider.phoneNumber,
                      message: 'Hello ${provider.name}, I found your ${provider.category} profile on Type 5 Kidwai Connect app.',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppConstants.primaryGreen, size: 20),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(fontSize: 14, color: AppConstants.textMuted)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppConstants.textDark),
            ),
          ),
        ],
      ),
    );
  }
}
