import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/auth_service.dart';
import '../services/pin_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  final PinService _pinService = PinService();
  
  User? _user;
  bool _isLoading = false;
  String? _error;
  String? _generatedPin;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get generatedPin => _generatedPin;
  bool get isAuthenticated => _user != null;

  Future<void> register(String name, String email, String phone, String password) async {
    _setLoading(true);
    _clearError();

    try {
      _user = await _authService.register(name, email, phone, password);
      
      // Générer et afficher le PIN pour la démo
      final plainPin = _pinService.generatePin();
      _generatedPin = plainPin;
      
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loginWithPin(String phone, String pin) async {
    _setLoading(true);
    _clearError();

    try {
      _user = await _authService.loginWithPin(phone, pin);
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<void> login(String email, String password) async {
    _setLoading(true);
    _clearError();

    try {
      _user = await _authService.login(email, password);
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout() async {
    _setLoading(true);
    _clearError();

    try {
      await _authService.logout();
      _user = null;
      _generatedPin = null;
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateProfile(String name, String phone) async {
    _setLoading(true);
    _clearError();

    try {
      _user = await _authService.updateProfile(name, phone);
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }

  void clearError() {
    _clearError();
  }

  void clearGeneratedPin() {
    _generatedPin = null;
    notifyListeners();
  }
}
