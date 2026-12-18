import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../services/storage_service.dart';
import '../configuration/constants.dart';
import '../models/complaint_model.dart';

class AddComplaintScreen extends StatefulWidget {
  const AddComplaintScreen({super.key});

  @override
  State<AddComplaintScreen> createState() => _AddComplaintScreenState();
}

class _AddComplaintScreenState extends State<AddComplaintScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

  String _selectedCategory = AppConstants.complaintCategories.first;
  XFile? _pickedImage;
  bool _isSubmitting = false;

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    final firestoreService = Provider.of<FirestoreService>(context);
    final storageService = Provider.of<StorageService>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Register Complaint'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'Complaint Category *',
                  prefixIcon: Icon(Icons.category_outlined, color: AppConstants.primaryGreen),
                ),
                items: AppConstants.complaintCategories.map((cat) {
                  return DropdownMenuItem(value: cat, child: Text(cat));
                }).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _selectedCategory = val);
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Complaint Title *',
                  hintText: 'e.g. Lift #1 abnormal vibration in T4',
                  prefixIcon: Icon(Icons.title, color: AppConstants.primaryGreen),
                ),
                validator: (v) => v == null || v.trim().isEmpty ? 'Title is required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Detailed Description *',
                  hintText: 'Describe the exact issue, floor location, and timing...',
                ),
                validator: (v) => v == null || v.trim().isEmpty ? 'Description is required' : null,
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                icon: const Icon(Icons.camera_alt_outlined),
                label: Text(_pickedImage == null ? 'Attach Photo (Optional)' : 'Photo Attached ✓'),
                onPressed: () async {
                  final img = await storageService.pickImageFromCamera();
                  if (img != null) {
                    setState(() => _pickedImage = img);
                  }
                },
              ),
              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: _isSubmitting
                    ? null
                    : () async {
                        if (_formKey.currentState!.validate()) {
                          setState(() => _isSubmitting = true);

                          String photoUrl = '';
                          if (_pickedImage != null) {
                            photoUrl = await storageService.uploadImage(
                              file: _pickedImage!,
                              pathFolder: 'complaint_photos',
                            );
                          }

                          final newComplaint = ComplaintModel(
                            id: 'comp_${DateTime.now().millisecondsSinceEpoch}',
                            residentUid: authService.currentUser?.uid ?? 'res_1',
                            residentName: authService.currentUser?.fullName ?? 'Sanjeev Malhotra',
                            residentPhone: authService.currentUser?.phoneNumber ?? '+91 98101 11111',
                            towerNumber: authService.currentUser?.towerNumber ?? 'Tower T1',
                            flatNumber: authService.currentUser?.flatNumber ?? 'T1-101',
                            category: _selectedCategory,
                            title: _titleController.text.trim(),
                            description: _descController.text.trim(),
                            photoUrl: photoUrl,
                            complaintDate: DateTime.now().toString().split(' ')[0],
                            status: 'Submitted',
                          );

                          firestoreService.submitComplaint(newComplaint);

                          setState(() => _isSubmitting = false);

                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Complaint registered successfully!')),
                            );
                            Navigator.pop(context);
                          }
                        }
                      },
                child: _isSubmitting
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                    : const Text('SUBMIT COMPLAINT'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
