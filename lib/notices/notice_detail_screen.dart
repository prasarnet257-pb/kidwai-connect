import 'package:flutter/material.dart';
import '../models/notice_model.dart';
import '../configuration/constants.dart';
import '../services/location_service.dart';

class NoticeDetailScreen extends StatelessWidget {
  final NoticeModel notice;

  const NoticeDetailScreen({super.key, required this.notice});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Official Announcement'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: notice.isImportant ? const Color(0xFFFFEBEE) : AppConstants.lightGreenBg,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    notice.category.toUpperCase(),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: notice.isImportant ? AppConstants.accentRed : AppConstants.primaryGreen,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  notice.datePublished,
                  style: const TextStyle(fontSize: 13, color: AppConstants.textMuted),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              notice.title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppConstants.textDark),
            ),
            const SizedBox(height: 6),
            Text(
              'Published by: ${notice.publishedBy}',
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppConstants.primaryGreen),
            ),
            const Divider(height: 30),
            Text(
              notice.description,
              style: const TextStyle(fontSize: 15, color: AppConstants.textDark, height: 1.5),
            ),
            const SizedBox(height: 24),
            if (notice.attachmentPdfUrl.isNotEmpty) ...[
              ElevatedButton.icon(
                icon: const Icon(Icons.picture_as_pdf),
                label: const Text('VIEW OFFICIAL PDF ATTACHMENT'),
                onPressed: () => LocationService.openUrl(notice.attachmentPdfUrl),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
