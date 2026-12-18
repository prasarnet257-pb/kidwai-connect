import 'package:flutter/material.dart';
import '../configuration/constants.dart';
import '../services/location_service.dart';

class RwaInfoScreen extends StatelessWidget {
  const RwaInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RWA Profile & Society Info'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: AppConstants.lightGreenBg,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.apartment_rounded,
                  size: 64,
                  color: AppConstants.primaryGreen,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Center(
              child: Text(
                AppConstants.societyFullName,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.primaryGreen,
                ),
              ),
            ),
            const Center(
              child: Text(
                AppConstants.societySubTitle,
                style: TextStyle(fontSize: 13, color: AppConstants.textMuted),
              ),
            ),
            const SizedBox(height: 24),
            _buildInfoCard(
              title: 'Society Overview',
              icon: Icons.info_outline,
              content:
                  'Type 5 East Kidwai Nagar is a premier redeveloped Central Government General Pool Residential Accommodation (GPRA) complex situated in New Delhi. '
                  'The RWA executive committee is dedicated to promoting resident welfare, environmental sustainability, high-level security, clean sanitation, and seamless maintenance.',
            ),
            const SizedBox(height: 16),
            _buildInfoCard(
              title: 'RWA Central Office',
              icon: Icons.business_outlined,
              content:
                  'Location: Community Centre Building, Ground Floor, Central Park, Type 5 East Kidwai Nagar, New Delhi - 110023.\n\n'
                  'Office Timings:\n'
                  'Monday to Saturday: 10:00 AM - 01:30 PM & 03:00 PM - 06:00 PM\n'
                  'Sunday: Closed (Emergency Support Active)',
            ),
            const SizedBox(height: 16),
            _buildInfoCard(
              title: 'Official Communication Channels',
              icon: Icons.contact_phone_outlined,
              content:
                  'Phone: +91 11 2467 8900\n'
                  'Email: rwa.type5.kidwai@gov.in / helpdesk@kidwairwa.in\n'
                  'WhatsApp Helpdesk: +91 98100 12345',
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.map_outlined),
              label: const Text('OPEN SOCIETY ON GOOGLE MAPS'),
              onPressed: () => LocationService.openGoogleMapsLocation(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required IconData icon,
    required String content,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppConstants.cardBorderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppConstants.primaryGreen, size: 22),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.textDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            content,
            style: const TextStyle(fontSize: 14, color: AppConstants.textDark, height: 1.4),
          ),
        ],
      ),
    );
  }
}
