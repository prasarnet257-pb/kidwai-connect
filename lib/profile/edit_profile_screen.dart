import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../configuration/constants.dart';
import '../models/user_model.dart';
import '../widgets/disclaimer_banner.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late bool _consentShare;

  @override
  void initState() {
    super.initState();
    final user = Provider.of<AuthService>(context, listen: false).currentUser;
    _nameController = TextEditingController(text: user?.fullName ?? '');
    _emailController = TextEditingController(text: user?.email ?? '');
    _consentShare = user?.consentShareContact ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    final user = authService.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Full Name *'),
                validator: (v) => v == null || v.trim().isEmpty ? 'Name cannot be empty' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email Address'),
              ),
              const SizedBox(height: 20),

              const DisclaimerBanner(
                message: AppConstants.consentNotice,
              ),
              const SizedBox(height: 8),

              SwitchListTile(
                activeColor: AppConstants.primaryGreen,
                title: const Text('Allow Fellow Residents to Contact Me'),
                subtitle: const Text('When enabled, your phone number will be visible in the Residents Directory for direct calling & WhatsApp.'),
                value: _consentShare,
                onChanged: (val) {
                  setState(() => _consentShare = val);
                },
              ),

              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate() && user != null) {
                    final updatedUser = UserModel(
                      uid: user.uid,
                      fullName: _nameController.text.trim(),
                      phoneNumber: user.phoneNumber,
                      towerNumber: user.towerNumber,
                      flatNumber: user.flatNumber,
                      email: _emailController.text.trim(),
                      residentCategory: user.residentCategory,
                      role: user.role,
                      isVerified: user.isVerified,
                      photoUrl: user.photoUrl,
                      createdAt: user.createdAt,
                      consentShareContact: _consentShare,
                    );

                    authService.updateProfile(updatedUser);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Profile updated successfully!')),
                    );
                    Navigator.pop(context);
                  }
                },
                child: const Text('SAVE CHANGES'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
