import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class AuthProvider with ChangeNotifier {
  String? phoneNumber;
  String? _verificationId;

  Future<void> sendOtp(String phone) async {
  phoneNumber = phone;

  debugPrint('📞 Sending OTP to +91$phone');

  await FirebaseAuth.instance.verifyPhoneNumber(
    phoneNumber: '+91$phone',

    verificationCompleted: (PhoneAuthCredential credential) async {
      debugPrint('✅ AUTO VERIFIED');
      await FirebaseAuth.instance.signInWithCredential(credential);
      notifyListeners();
    },

    verificationFailed: (FirebaseAuthException e) {
      debugPrint('❌ VERIFICATION FAILED');
      debugPrint('Code: ${e.code}');
      debugPrint('Message: ${e.message}');
      throw Exception(e.message);
    },

    codeSent: (String verificationId, int? resendToken) {
      debugPrint('📩 OTP SENT');
      _verificationId = verificationId;
    },

    codeAutoRetrievalTimeout: (String verificationId) {
      debugPrint('⏱ AUTO RETRIEVAL TIMEOUT');
      _verificationId = verificationId;
    },
  );
}


  /// Verify OTP
  Future<bool> verifyOtp(String otp) async {
    try {
      if (_verificationId == null) return false;

      final credential = PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: otp,
      );

      await FirebaseAuth.instance.signInWithCredential(credential);
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('OTP verification failed: $e');
      return false;
    }
  }

  User? get currentUser => FirebaseAuth.instance.currentUser;

  bool get isLoggedIn => currentUser != null;

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
    notifyListeners();
  }
}
