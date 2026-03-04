import 'dart:async';
import 'dart:math';
import '../models/transaction.dart';
import '../models/user.dart';
import '../services/auth_service.dart';

class TransactionService {
  static final TransactionService _instance = TransactionService._internal();
  factory TransactionService() => _instance;
  TransactionService._internal();

  final List<Transaction> _transactions = [];
  final List<User> _users = [];

  List<Transaction> get transactions => List.unmodifiable(_transactions);

  Future<Transaction> sendMoney(String receiverPhone, double amount, String description) async {
    await Future.delayed(const Duration(seconds: 1));

    final currentUser = AuthService().currentUser;
    if (currentUser == null) {
      throw Exception('Utilisateur non connecté');
    }

    if (amount <= 0) {
      throw Exception('Le montant doit être positif');
    }

    if (currentUser.balance < amount) {
      throw Exception('Solde insuffisant');
    }

    final receiver = _findUserByPhone(receiverPhone);
    if (receiver == null) {
      throw Exception('Destinataire non trouvé');
    }

    if (receiver.id == currentUser.id) {
      throw Exception('Impossible de vous envoyer de l\'argent à vous-même');
    }

    // Créer la transaction
    final transaction = Transaction(
      id: _generateId(),
      senderId: currentUser.id,
      receiverId: receiver.id,
      receiverPhone: receiverPhone,
      amount: amount,
      type: TransactionType.send,
      description: description,
      createdAt: DateTime.now(),
      status: 'completed',
    );

    _transactions.add(transaction);

    // Mettre à jour les soldes dans AuthService ET TransactionService
    final authService = AuthService();
    
    // Mettre à jour le solde de l'expéditeur
    final updatedSender = currentUser.copyWith(balance: currentUser.balance - amount);
    authService.updateUserBalance(currentUser.id, updatedSender);
    _updateUserBalance(currentUser.id, updatedSender.balance);
    
    // Mettre à jour le solde du destinataire
    final updatedReceiver = receiver.copyWith(balance: receiver.balance + amount);
    authService.updateUserBalance(receiver.id, updatedReceiver);
    _updateUserBalance(receiver.id, updatedReceiver.balance);

    print('Solde expéditeur mis à jour: ${updatedSender.balance}');
    print('Solde destinataire mis à jour: ${updatedReceiver.balance}');

    return transaction;
  }

  Future<List<Transaction>> getUserTransactions() async {
    await Future.delayed(const Duration(milliseconds: 500));

    final currentUser = AuthService().currentUser;
    if (currentUser == null) {
      throw Exception('Utilisateur non connecté');
    }

    final userTransactions = _transactions
        .where((t) => t.senderId == currentUser.id || t.receiverId == currentUser.id)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return userTransactions;
  }

  Future<Transaction?> getTransactionById(String transactionId) async {
    await Future.delayed(const Duration(milliseconds: 300));

    try {
      return _transactions.firstWhere((t) => t.id == transactionId);
    } catch (e) {
      return null;
    }
  }

  User? _findUserByPhone(String phone) {
    return _users.firstWhere(
      (u) => u.phone == phone,
      orElse: () => User(
        id: _generateId(),
        name: 'Utilisateur',
        email: 'user@example.com',
        phone: phone,
        pin: '',
        balance: 0.0,
        createdAt: DateTime.now().toIso8601String(),
      ),
    );
  }

  void _updateUserBalance(String userId, double newBalance) {
    final index = _users.indexWhere((u) => u.id == userId);
    if (index != -1) {
      _users[index] = _users[index].copyWith(balance: newBalance);
    }
  }

  String _generateId() {
    return Random().nextInt(1000000).toString();
  }

  void addMockUser(User user) {
    _users.add(user);
  }
}
