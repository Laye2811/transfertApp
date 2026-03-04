import 'dart:async';
import 'dart:math';

class OtpService {
  static final OtpService _instance = OtpService._internal();
  factory OtpService() => _instance;
  OtpService._internal();

  final Map<String, String> _otpCodes = {};
  final Map<String, DateTime> _otpExpiry = {};
  final Map<String, int> _otpAttempts = {};
  static const int _otpExpiryMinutes = 5;
  static const int _maxAttempts = 3;

  String generateOtp(String phoneNumber) {
    final otp = _generate6DigitCode();
    _otpCodes[phoneNumber] = otp;
    _otpExpiry[phoneNumber] = DateTime.now().add(Duration(minutes: _otpExpiryMinutes));
    _otpAttempts[phoneNumber] = 0;
    
    print('OTP pour $phoneNumber: $otp (expire à ${_otpExpiry[phoneNumber]}');
    
    return otp;
  }

  Future<bool> verifyOtp(String phoneNumber, String enteredOtp) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final storedOtp = _otpCodes[phoneNumber];
    final expiry = _otpExpiry[phoneNumber];
    final attempts = _otpAttempts[phoneNumber] ?? 0;

    if (storedOtp == null || expiry == null) {
      throw Exception('Aucun code OTP généré pour ce numéro');
    }

    if (DateTime.now().isAfter(expiry)) {
      _otpCodes.remove(phoneNumber);
      _otpExpiry.remove(phoneNumber);
      _otpAttempts.remove(phoneNumber);
      throw Exception('Code OTP expiré');
    }

    if (attempts >= _maxAttempts) {
      _otpCodes.remove(phoneNumber);
      _otpExpiry.remove(phoneNumber);
      _otpAttempts.remove(phoneNumber);
      throw Exception('Nombre maximum de tentatives atteint');
    }

    _otpAttempts[phoneNumber] = attempts + 1;

    if (enteredOtp == storedOtp) {
      _otpCodes.remove(phoneNumber);
      _otpExpiry.remove(phoneNumber);
      _otpAttempts.remove(phoneNumber);
      return true;
    }

    final remainingAttempts = _maxAttempts - (attempts + 1);
    throw Exception('Code OTP incorrect. $remainingAttempts tentative(s) restante(s)');
  }

  bool hasValidOtp(String phoneNumber) {
    final expiry = _otpExpiry[phoneNumber];
    return expiry != null && DateTime.now().isBefore(expiry);
  }

  int getRemainingTime(String phoneNumber) {
    final expiry = _otpExpiry[phoneNumber];
    if (expiry == null) return 0;
    
    final remaining = expiry.difference(DateTime.now()).inSeconds;
    return remaining > 0 ? remaining : 0;
  }

  int getRemainingAttempts(String phoneNumber) {
    final attempts = _otpAttempts[phoneNumber] ?? 0;
    return _maxAttempts - attempts;
  }

  void clearOtp(String phoneNumber) {
    _otpCodes.remove(phoneNumber);
    _otpExpiry.remove(phoneNumber);
    _otpAttempts.remove(phoneNumber);
  }

  String _generate6DigitCode() {
    final random = Random();
    return (100000 + random.nextInt(900000)).toString();
  }

  Future<bool> resendOtp(String phoneNumber) async {
    await Future.delayed(const Duration(seconds: 1));
    
    if (hasValidOtp(phoneNumber)) {
      throw Exception('Un code OTP est déjà valide. Veuillez attendre son expiration.');
    }
    
    generateOtp(phoneNumber);
    return true;
  }
}
