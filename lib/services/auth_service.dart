import 'dart:async';
import 'dart:math';
import '../models/user.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  User? _currentUser;
  final List<User> _users = [];

  User? get currentUser => _currentUser;

  Future<User> register(String name, String email, String phone, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    if (_users.any((u) => u.email == email)) {
      throw Exception('Email déjà utilisé');
    }

    if (_users.any((u) => u.phone == phone)) {
      throw Exception('Numéro de téléphone déjà utilisé');
    }

    final user = User(
      id: _generateId(),
      name: name,
      email: email,
      phone: phone,
      balance: 1000.0,
      createdAt: DateTime.now().toIso8601String(),
    );

    _users.add(user);
    _currentUser = user;
    
    return user;
  }

  Future<User> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    final user = _users.firstWhere(
      (u) => u.email == email,
      orElse: () => throw Exception('Email ou mot de passe incorrect'),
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
}
