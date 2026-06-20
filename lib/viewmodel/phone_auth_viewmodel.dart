import 'package:flutter/material.dart';

import '../services/phone_auth_service.dart';
import '../services/local_storage_service.dart';

class PhoneAuthViewModel extends ChangeNotifier {
  final PhoneAuthService _service = PhoneAuthService();

  final LocalStorageService _storage = LocalStorageService();

  bool loading = false;

  String verificationId = "";

  void setLoading(bool value) {
    loading = value;
    notifyListeners();
  }

  Future<bool> sendOTP(String phoneNumber) async {
    try {
      setLoading(true);

      await _service.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        codeSent: (id) {
          verificationId = id;
        },
        onError: (error) {
          throw Exception(error);
        },
      );

      return true;
    } catch (e) {
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> verifyOTP(String otp) async {
    try {
      setLoading(true);

      await _service.verifyOTP(verificationId: verificationId, otp: otp);

      await _storage.saveLoginStatus(true);

      return true;
    } catch (e) {
      return false;
    } finally {
      setLoading(false);
    }
  }
}
