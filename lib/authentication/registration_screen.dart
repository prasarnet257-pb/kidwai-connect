import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../services/auth_service.dart';
import '../services/storage_service.dart';
import '../configuration/constants.dart';
import 'verification_pending_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _flatController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  String _selectedTower = AppConstants.towers.first;
  String _selectedCategory = AppConstants.residentCategories.first;
  XFile? _pickedImage;
  bool _isUploading = false;

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    final storageService = Provider.of<StorageService>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resident Registration'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'RWA Flat Registration',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppConstants.primaryGreen,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Please fill in your exact flat details for RWA verification.',
                  style: TextStyle(fontSize: 13, color: AppConstants.textMuted),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 46,
                        backgroundColor: AppConstants.lightGreenBg,
                        child: const Icon(Icons.person, size: 48, color: AppConstants.primaryGreen),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: CircleAvatar(
                          radius: 16,
                          backgroundColor: AppConstants.primaryGreen,
                          child: IconButton(
                            icon: const Icon(Icons.camera_alt, size: 16, color: Colors.white),
                            onPressed: () async {
                              final img = await storageService.pickImageFromGallery();
                              if (img != null) {
                                setState(() {
                                  _pickedImage = img;
                                });
                              }
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Full Name *',
                    prefixIcon: Icon(Icons.person_outline, color: AppConstants.primaryGreen),
                  ),
                  validator: (v) => v == null || v.trim().isEmpty ? 'Full name is required' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Mobile Number *',
                    prefixText: '+91 ',
                    prefixIcon: Icon(Icons.phone_android, color: AppConstants.primaryGreen),
                  ),
                  validator: (v) => v == null || v.trim().length < 10 ? 'Valid mobile number required' : null,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: _selectedTower,
                  decoration: const InputDecoration(
                    labelText: 'Select Tower *',
                    prefixIcon: Icon(Icons.domain, color: AppConstants.primaryGreen),
                  ),
                  items: AppConstants.towers.map((tower) {
                    return DropdownMenuItem(value: tower, child: Text(tower));
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _selectedTower = val);
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _flatController,
                  decoration: const InputDecoration(
                    labelText: 'Flat Number (e.g. 601, 102) *',
                    prefixIcon: Icon(Icons.door_front_door_outlined, color: AppConstants.primaryGreen),
                  ),
                  validator: (v) => v == null || v.trim().isEmpty ? 'Flat number is required' : null,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: _selectedCategory,
                  decoration: const InputDecoration(
                    labelText: 'Resident Category *',
                    prefixIcon: Icon(Icons.badge_outlined, color: AppConstants.primaryGreen),
                  ),
                  items: AppConstants.residentCategories.map((cat) {
                    return DropdownMenuItem(value: cat, child: Text(cat));
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _selectedCategory = val);
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email Address (Optional)',
                    prefixIcon: Icon(Icons.email_outlined, color: AppConstants.primaryGreen),
                  ),
                ),
                const SizedBox(height: 28),
                ElevatedButton(
                  onPressed: (_isUploading || authService.isLoading)
                      ? null
                      : () async {
                          if (_formKey.currentState!.validate()) {
                            setState(() => _isUploading = true);
                            String photoUrl = '';
                            if (_pickedImage != null) {
                              photoUrl = await storageService.uploadImage(
                                file: _pickedImage!,
                                pathFolder: 'resident_photos',
                              );
                            }

                            bool success = await authService.registerResident(
                              fullName: _nameController.text.trim(),
                              phoneNumber: '+91${_phoneController.text.trim()}',
                              towerNumber: _selectedTower,
                              flatNumber: '${_selectedTower.replaceAll('Tower ', '')}-${_flatController.text.trim()}',
                              email: _emailController.text.trim(),
                              residentCategory: _selectedCategory,
                              photoUrl: photoUrl,
                            );

                            setState(() => _isUploading = false);

                            if (success && mounted) {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const VerificationPendingScreen(),
                                ),
                                (route) => false,
                              );
                            }
                          }
                        },
                  child: (_isUploading || authService.isLoading)
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                        )
                      : const Text('SUBMIT FOR RWA VERIFICATION'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
