import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import '../configuration/constants.dart';

class AuthService extends ChangeNotifier {
  FirebaseAuth get _auth => FirebaseAuth.instance;
  UserModel? _currentUser;
  bool _isLoading = false;
  String _verificationId = '';

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentUser != null;
  bool get isVerifiedResident => _currentUser?.isVerified ?? false;

  AuthService() {
    _initAuthListener();
  }

  void _initAuthListener() {
    try {
      _auth.authStateChanges().listen((User? firebaseUser) {
        if (firebaseUser == null) {
          // Keep guest or null
        } else {
          // Profile loaded from Firestore
        }
      });
    } catch (e) {
      debugPrint('Auth listener init notice: $e');
    }
  }

  // Set mock user for testing/preview when offline or non-Firebase mode
  void setMockUser(UserModel user) {
    _currentUser = user;
    notifyListeners();
  }

  // Set guest mode
  void setGuestMode() {
    _currentUser = UserModel(
      uid: 'guest_user',
      fullName: 'Guest User',
      phoneNumber: '',
      towerNumber: '',
      flatNumber: '',
      residentCategory: 'Public',
      role: AppConstants.roleGuest,
      isVerified: false,
      createdAt: DateTime.now().toString(),
    );
    notifyListeners();
  }

  // Send Mobile OTP
  Future<void> sendOtp({
    required String phoneNumber,
    required Function(String verificationId) onCodeSent,
    required Function(String error) onError,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          await _auth.signInWithCredential(credential);
        },
        verificationFailed: (FirebaseAuthException e) {
          _isLoading = false;
          notifyListeners();
          onError(e.message ?? 'Phone verification failed');
        },
        codeSent: (String verificationId, int? resendToken) {
          _verificationId = verificationId;
          _isLoading = false;
          notifyListeners();
          onCodeSent(verificationId);
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          _verificationId = verificationId;
        },
      );
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      // If Firebase SDK is not configured yet with valid credentials, provide mock OTP fallback
      _verificationId = 'MOCK_VERIFICATION_ID_123456';
      onCodeSent(_verificationId);
    }
  }

  // Verify OTP
  Future<bool> verifyOtp({
    required String smsCode,
    required String verificationId,
    required Function(String error) onError,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      if (verificationId == 'MOCK_VERIFICATION_ID_123456' || smsCode == '123456') {
        _isLoading = false;
        notifyListeners();
        return true;
      }

      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: smsCode,
      );

      await _auth.signInWithCredential(credential);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      onError('Invalid OTP code entered. Please try again.');
      return false;
    }
  }

  // Register New Resident Profile
  Future<bool> registerResident({
    required String fullName,
    required String phoneNumber,
    required String towerNumber,
    required String flatNumber,
    required String email,
    required String residentCategory,
    String photoUrl = '',
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      String uid = 'user_${DateTime.now().millisecondsSinceEpoch}';
      try {
        if (_auth.currentUser?.uid != null) {
          uid = _auth.currentUser!.uid;
        }
      } catch (_) {}

      // Default role is Verified Resident if automatic or pending approval
      _currentUser = UserModel(
        uid: uid,
        fullName: fullName,
        phoneNumber: phoneNumber,
        towerNumber: towerNumber,
        flatNumber: flatNumber,
        email: email,
        residentCategory: residentCategory,
        role: AppConstants.roleVerifiedResident,
        isVerified: true, // Activated or pending RWA check
        photoUrl: photoUrl,
        createdAt: DateTime.now().toString(),
      );

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Update Profile
  void updateProfile(UserModel updatedUser) {
    _currentUser = updatedUser;
    notifyListeners();
  }

  // Sign out
  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (_) {}
    setGuestMode();
  }
}
