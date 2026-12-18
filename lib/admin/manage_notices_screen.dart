import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../models/notice_model.dart';

class ManageNoticesScreen extends StatelessWidget {
  const ManageNoticesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);
    final notices = firestoreService.notices;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Official Notices'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: notices.length,
        itemBuilder: (context, index) {
          final notice = notices[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(notice.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${notice.category} • Published: ${notice.datePublished}'),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.campaign),
        label: const Text('PUBLISH NOTICE'),
        onPressed: () => _showPublishDialog(context, firestoreService),
      ),
    );
  }

  void _showPublishDialog(BuildContext context, FirestoreService service) {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final catCtrl = TextEditingController(text: 'Water Supply');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Publish RWA Notice'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'Notice Title')),
            const SizedBox(height: 8),
            TextField(controller: catCtrl, decoration: const InputDecoration(labelText: 'Category')),
            const SizedBox(height: 8),
            TextField(controller: descCtrl, maxLines: 3, decoration: const InputDecoration(labelText: 'Notice Content')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('CANCEL')),
          ElevatedButton(
            child: const Text('PUBLISH'),
            onPressed: () {
              if (titleCtrl.text.isNotEmpty) {
                final newNotice = NoticeModel(
                  id: 'notice_${DateTime.now().millisecondsSinceEpoch}',
                  title: titleCtrl.text.trim(),
                  description: descCtrl.text.trim(),
                  category: catCtrl.text.trim(),
                  datePublished: DateTime.now().toString().split(' ')[0],
                  publishedBy: 'RWA President Office',
                  isImportant: true,
                );
                service.addNotice(newNotice);
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
    );
  }
}
