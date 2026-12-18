import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../services/location_service.dart';
import '../configuration/constants.dart';
import '../widgets/empty_state_widget.dart';

class DocumentsScreen extends StatelessWidget {
  const DocumentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);
    final docs = firestoreService.documents;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Important Society Documents'),
      ),
      body: docs.isEmpty
          ? const EmptyStateWidget(
              title: 'No Documents Available',
              message: 'RWA circulars, bye-laws, and guidelines will be published here.',
              icon: Icons.folder_off,
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: docs.length,
              itemBuilder: (context, index) {
                final doc = docs[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.picture_as_pdf, color: Colors.red),
                    ),
                    title: Text(
                      doc.title,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    subtitle: Text('${doc.category} • ${doc.uploadDate} • ${doc.fileSize}'),
                    trailing: const Icon(Icons.download_rounded, color: AppConstants.primaryGreen),
                    onTap: () {
                      LocationService.openUrl(doc.fileUrl);
                    },
                  ),
                );
              },
            ),
    );
  }
}
