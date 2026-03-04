import 'dart:math';

class PinService {
  static final PinService _instance = PinService._internal();
  factory PinService() => _instance;
  PinService._internal();

  String generatePin() {
    final random = Random();
    return (1000 + random.nextInt(9000)).toString();
  }

  bool validatePinFormat(String pin) {
    return RegExp(r'^[0-9]{4}$').hasMatch(pin);
  }

  bool isValidPin(String pin, String storedPin) {
    return pin == storedPin;
  }

  String hashPin(String pin) {
    // En production, utiliser un vrai hashage
    return pin;
  }

  bool verifyPin(String enteredPin, String hashedPin) {
    return hashPin(enteredPin) == hashedPin;
  }
}
