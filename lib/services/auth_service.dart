import 'dart:async';
import 'dart:math';
import '../models/user.dart';
import '../services/pin_service.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  User? _currentUser;
  final List<User> _users = [];
  final PinService _pinService = PinService();

  User? get currentUser => _currentUser;

  Future<User> register(String name, String email, String phone, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    if (_users.any((u) => u.email == email)) {
      throw Exception('Email déjà utilisé');
    }

    if (_users.any((u) => u.phone == phone)) {
      throw Exception('Numéro de téléphone déjà utilisé');
    }

    final pin = _pinService.generatePin();

    final user = User(
      id: _generateId(),
      name: name,
      email: email,
      phone: phone,
      pin: _pinService.hashPin(pin),
      balance: 1000.0,
      createdAt: DateTime.now().toIso8601String(),
    );

    _users.add(user);
    _currentUser = user;
    
    return user;
  }

  Future<User> loginWithPin(String phone, String pin) async {
    await Future.delayed(const Duration(seconds: 1));

    // Chercher un utilisateur avec ce PIN (peu importe le téléphone)
    final user = _users.firstWhere(
      (u) => _pinService.verifyPin(pin, u.pin),
      orElse: () => throw Exception('Code PIN incorrect'),
    );

    _currentUser = user;
    return user;
  }

  Future<User> login(String identifier, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    final user = _users.firstWhere(
      (u) => u.email == identifier || u.phone == identifier,
      orElse: () => throw Exception('Identifiant ou mot de passe incorrect'),
    );

    _currentUser = user;
    return user;
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = null;
  }

  Future<User> updateProfile(String name, String phone) async {
    await Future.delayed(const Duration(milliseconds: 500));

    if (_currentUser == null) {
      throw Exception('Utilisateur non connecté');
    }

    if (_users.any((u) => u.phone == phone && u.id != _currentUser!.id)) {
      throw Exception('Numéro de téléphone déjà utilisé');
    }

    final updatedUser = _currentUser!.copyWith(
      name: name,
      phone: phone,
    );

    final index = _users.indexWhere((u) => u.id == _currentUser!.id);
    _users[index] = updatedUser;
    _currentUser = updatedUser;

    return updatedUser;
  }

  String _generateId() {
    return Random().nextInt(1000000).toString();
  }

  // Méthode publique pour permettre à TransactionService de mettre à jour le solde
  void updateUserBalance(String userId, User updatedUser) {
    final index = _users.indexWhere((u) => u.id == userId);
    if (index != -1) {
      _users[index] = updatedUser;
      // Mettre à jour aussi l'utilisateur courant si c'est lui
      if (_currentUser?.id == userId) {
        _currentUser = updatedUser;
      }
    }
  }
}
