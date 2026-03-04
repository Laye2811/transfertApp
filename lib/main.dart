import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/transaction_provider.dart';
import 'services/auth_service.dart';
import 'services/transaction_service.dart';
import 'models/user.dart';
import 'screens/splash_screen.dart';

void main() {
  // Ajouter des utilisateurs de démonstration
  final transactionService = TransactionService();
  
  // Créer des comptes de démonstration
  transactionService.addMockUser(User(
    id: '100001',
    name: 'Jean Dupont',
    email: 'jean.dupont@example.com',
    phone: '600000001',
    pin: '1234',
    balance: 1500.0,
    createdAt: DateTime.now().toIso8601String(),
  ));
  
  transactionService.addMockUser(User(
    id: '100002',
    name: 'Marie Martin',
    email: 'marie.martin@example.com',
    phone: '600000002',
    pin: '5678',
    balance: 2500.0,
    createdAt: DateTime.now().toIso8601String(),
  ));
  
  transactionService.addMockUser(User(
    id: '100003',
    name: 'Pierre Bernard',
    email: 'pierre.bernard@example.com',
    phone: '600000003',
    pin: '9012',
    balance: 800.0,
    createdAt: DateTime.now().toIso8601String(),
  ));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => TransactionProvider()),
      ],
      child: MaterialApp(
        title: 'TransfertApp',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            centerTitle: true,
            elevation: 0,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
        home: const SplashScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
