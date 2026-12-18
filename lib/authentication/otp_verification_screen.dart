import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../configuration/constants.dart';
import '../screens/main_screen.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String phoneNumber;
  final String verificationId;

  const OtpVerificationScreen({
    super.key,
    required this.phoneNumber,
    required this.verificationId,
  });

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final TextEditingController _otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('OTP Verification'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              const Icon(
                Icons.mark_email_read_outlined,
                size: 72,
                color: AppConstants.primaryGreen,
              ),
              const SizedBox(height: 24),
              const Text(
                'Verify Phone Number',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.textDark,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Enter the 6-digit verification code sent to\n${widget.phoneNumber}',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14, color: AppConstants.textMuted),
              ),
              const SizedBox(height: 32),
              TextField(
                controller: _otpController,
                keyboardType: TextInputType.number,
                maxLength: 6,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 24, letterSpacing: 8, fontWeight: FontWeight.bold),
                decoration: const InputDecoration(
                  hintText: '123456',
                  counterText: '',
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: authService.isLoading
                    ? null
                    : () async {
                        final code = _otpController.text.trim();
                        if (code.length < 6) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Please enter full 6-digit OTP code.')),
                          );
                          return;
                        }

                        bool success = await authService.verifyOtp(
                          smsCode: code,
                          verificationId: widget.verificationId,
                          onError: (err) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(err),
                                backgroundColor: AppConstants.accentRed,
                              ),
                            );
                          },
                        );

                        if (success && mounted) {
                          authService.registerResident(
                            fullName: 'Resident (${widget.phoneNumber.substring(widget.phoneNumber.length - 4)})',
                            phoneNumber: widget.phoneNumber,
                            towerNumber: 'Tower T1',
                            flatNumber: 'T1-101',
                            email: '',
                            residentCategory: 'Owner',
                          );

                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (context) => const MainScreen()),
                            (route) => false,
                          );
                        }
                      },
                child: authService.isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      )
                    : const Text('VERIFY & LOGIN'),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  authService.sendOtp(
                    phoneNumber: widget.phoneNumber,
                    onCodeSent: (_) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('OTP code resent successfully!')),
                      );
                    },
                    onError: (err) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(err)),
                      );
                    },
                  );
                },
                child: const Text('Resend Code via SMS'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
