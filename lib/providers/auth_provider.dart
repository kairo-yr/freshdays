import 'package:flutter/material.dart';
import '../services/user_service.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  String? _phoneNumber;

  bool get isLoggedIn => _isLoggedIn;
  String? get phoneNumber => _phoneNumber;

  // Mock send OTP
  Future<void> sendOtp(String phone) async {
    _phoneNumber = phone;
    await Future.delayed(const Duration(seconds: 1)); // simulate API call
  }

final UserService _userService = UserService();

  // Mock verify OTP
  bool verifyOtp(String otp) {
  if (otp == '123456') {
    _isLoggedIn = true;

    if (_phoneNumber != null) {
      _userService.createOrUpdateUser(_phoneNumber!);
    }

    notifyListeners();
    return true;
  }
  return false;
}

  void logout() {
    _isLoggedIn = false;
    _phoneNumber = null;
    notifyListeners();
  }
}
