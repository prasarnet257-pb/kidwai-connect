import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../configuration/constants.dart';
import 'otp_verification_screen.dart';
import 'registration_screen.dart';
import '../screens/main_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);

    return Scaffold(
      backgroundColor: AppConstants.backgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40),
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
                const SizedBox(height: 20),
                const Text(
                  AppConstants.societyFullName,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppConstants.primaryGreen,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  AppConstants.societySubTitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    color: AppConstants.textMuted,
                  ),
                ),
                const SizedBox(height: 40),
                const Text(
                  'Resident Mobile Login',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppConstants.textDark,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Enter your registered 10-digit mobile number to receive a 6-digit OTP code.',
                  style: TextStyle(fontSize: 14, color: AppConstants.textMuted),
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Mobile Number',
                    prefixText: '+91 ',
                    prefixIcon: Icon(Icons.phone_android, color: AppConstants.primaryGreen),
                    hintText: '98100XXXXX',
                  ),
                  validator: (val) {
                    if (val == null || val.trim().length < 10) {
                      return 'Please enter a valid 10-digit mobile number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: authService.isLoading
                      ? null
                      : () {
                          if (_formKey.currentState!.validate()) {
                            final fullPhone = '+91${_phoneController.text.trim()}';
                            authService.sendOtp(
                              phoneNumber: fullPhone,
                              onCodeSent: (verId) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => OtpVerificationScreen(
                                      phoneNumber: fullPhone,
                                      verificationId: verId,
                                    ),
                                  ),
                                );
                              },
                              onError: (err) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(err),
                                    backgroundColor: AppConstants.accentRed,
                                  ),
                                );
                              },
                            );
                          }
                        },
                  child: authService.isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                        )
                      : const Text('GET OTP CODE'),
                ),
                const SizedBox(height: 16),
                OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RegistrationScreen(),
                      ),
                    );
                  },
                  child: const Text('New Resident? Register Flat'),
                ),
                const SizedBox(height: 30),
                const Divider(),
                const SizedBox(height: 16),
                TextButton.icon(
                  onPressed: () {
                    authService.setGuestMode();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MainScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.explore_outlined, color: AppConstants.primaryGreen),
                  label: const Text(
                    'Continue as Guest (Public Information Only)',
                    style: TextStyle(
                      color: AppConstants.primaryGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
