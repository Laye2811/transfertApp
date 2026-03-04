# TransfertApp

Application Flutter de transfert d'argent avec authentification, vérification OTP, gestion des transactions et base de données JSON.

## Fonctionnalités

### 🔐 Authentification avec OTP
- **Inscription** : Création de compte avec validation des champs et vérification OTP
- **Connexion** : Authentification sécurisée avec vérification OTP par SMS
- **Déconnexion** : Session sécurisée
- **Vérification OTP** : Code à 6 chiffres avec expiration de 5 minutes

### 💸 Transfert d'argent
- **Saisie numéro destinataire** : Validation du format du numéro
- **Saisie montant** : Interdiction des montants négatifs
- **Vérification solde** : Vérification automatique du solde suffisant
- **Confirmation** : Validation avant envoi
- **Mise à jour des soldes** : Mise à jour automatique des soldes expéditeur/destinataire

### 📜 Historique
- **Liste des transactions** : Affichage chronologique des transactions
- **Détail transaction** : Informations complètes de chaque transaction

### 👤 Profil
- **Voir informations** : Affichage des données utilisateur
- **Modifier informations** : Mise à jour du profil

### 💾 Base de données JSON
- **Persistance des données** : Stockage dans des fichiers JSON locaux
- **Utilisateurs** : Sauvegarde automatique des comptes utilisateurs
- **Transactions** : Historique persistant des transferts
- **Initialisation automatique** : Création de données de démonstration

## Architecture

### Gestion d'état
- **Provider** : State management principal
- **setState** : Pour les états locaux simples
- **GetX** : Disponible pour fonctionnalités avancées

### Structure du projet
```
lib/
├── main.dart                 # Point d'entrée avec initialisation DB
├── models/                   # Modèles de données
│   ├── user.dart            # Modèle utilisateur avec PIN
│   └── transaction.dart     # Modèle transaction
├── providers/                # State management
│   ├── auth_provider.dart   # Provider authentification
│   └── transaction_provider.dart # Provider transactions
├── services/                 # Logique métier
│   ├── auth_service.dart    # Service authentification avec JSON
│   ├── transaction_service.dart # Service transactions avec JSON
│   ├── otp_service.dart     # Service OTP
│   ├── pin_service.dart     # Service gestion PIN
│   ├── storage_service.dart # Service stockage JSON
│   └── database_initializer.dart # Initialisation base de données
└── screens/                  # Écrans de l'application
    ├── splash_screen.dart   # Écran de démarrage
    ├── login_screen.dart    # Connexion avec PIN
    ├── register_screen.dart # Inscription avec PIN
    ├── otp_verification_screen.dart # Vérification OTP
    ├── dashboard_screen.dart # Tableau de bord
    ├── send_money_screen.dart # Envoi d'argent
    ├── history_screen.dart  # Historique
    └── profile_screen.dart  # Profil utilisateur
```

## Base de données

### Fichiers JSON
- **users.json** : Stockage des utilisateurs avec PIN
- **transactions.json** : Historique complet des transactions
- **Localisation** : Documents de l'application via path_provider

### Structure des données
```json
{
  "users": [
    {
      "id": "100001",
      "name": "Jean Dupont",
      "email": "jean.dupont@example.com",
      "phone": "600000001",
      "pin": "1234",
      "balance": 1500.0,
      "createdAt": "2024-02-26T12:00:00.000Z"
    }
  ],
  "transactions": [
    {
      "id": "200001",
      "senderId": "100001",
      "receiverId": "100002",
      "receiverPhone": "600000002",
      "amount": 100.0,
      "type": "send",
      "description": "Transfert test",
      "createdAt": "2024-02-26T12:30:00.000Z",
      "status": "completed"
    }
  ]
}
```

## Sécurité

### Validations implémentées
- ✅ Validation des champs obligatoires
- ✅ Interdiction montant négatif
- ✅ Vérification solde suffisant
- ✅ Format email valide
- ✅ Format numéro de téléphone valide
- ✅ Longueur minimale mot de passe
- ✅ Confirmation mot de passe
- ✅ **Vérification OTP à 6 chiffres**
- ✅ **Expiration OTP (5 minutes)**
- ✅ **Limite de tentatives (3 essais)**
- ✅ **Code PIN à 4 chiffres**
- ✅ **Hashage sécurisé du PIN**

### Mesures de sécurité OTP
- Validation côté client
- Messages d'erreur clairs
- Protection contre les transferts vers soi-même
- Vérification de l'unicité des emails et numéros
- **Codes OTP uniques et temporaires**
- **Protection contre le bruteforce**
- **Timer d'expiration automatique**

## Fonctionnalités OTP

### Processus d'inscription
1. Remplissage du formulaire d'inscription
2. Génération automatique d'un code PIN à 4 chiffres
3. Affichage du PIN dans une boîte de dialogue
4. Saisie du code à 6 chiffres (OTP)
5. Vérification et création du compte

### Processus de connexion
1. Saisie du numéro de téléphone et code PIN
2. Génération automatique d'un code OTP
3. Affichage du code (pour démo) et envoi par SMS (en production)
4. Saisie du code à 6 chiffres
5. Vérification et connexion

### Caractéristiques OTP
- **Code à 6 chiffres** généré aléatoirement
- **Validité de 5 minutes** par code
- **Maximum 3 tentatives** par code
- **Renvoi possible** après expiration
- **Interface intuitive** avec champs séparés
- **Timer visuel** pour le temps restant

## Installation

1. Clonez le projet
2. Installez les dépendances :
```bash
flutter pub get
```

3. Lancez l'application :
```bash
flutter run
```

## Dépendances principales

- `provider: ^6.1.2` - State management
- `get: ^4.6.6` - State management alternatif
- `cupertino_icons: ^1.0.8` - Icônes iOS
- `path_provider: ^2.1.3` - Accès au stockage local

## Utilisation

1. **Première utilisation** : L'application initialise automatiquement 3 comptes de démonstration
2. **Connexion** : Utilisez les comptes démo ou créez-en un nouveau avec PIN
3. **Tableau de bord** : Accédez aux fonctionnalités principales
4. **Envoi d'argent** : Saisissez le numéro du destinataire et le montant
5. **Historique** : Consultez toutes vos transactions persistées
6. **Profil** : Gérez vos informations personnelles

## Comptes de démonstration

| Nom | Téléphone | PIN | Solde |
|------|------------|------|--------|
| Jean Dupont | 600000001 | 1234 | 1500.00€ |
| Marie Martin | 600000002 | 5678 | 2500.00€ |
| Pierre Bernard | 600000003 | 9012 | 800.00€ |

## Fonctionnalités techniques

- Architecture MVVM avec Provider
- Navigation par bottom navigation
- Design Material 3
- Responsive design
- Gestion des erreurs
- Loading states
- Animations et transitions
- **Système OTP complet et sécurisé**
- **Base de données JSON persistante**
- **Initialisation automatique des données de démonstration**

## Notes de développement

- Les codes OTP sont affichés dans une boîte de dialogue pour la démo
- En production, les codes seraient envoyés par SMS via un service tiers
- L'authentification accepte maintenant l'email ou le numéro de téléphone
- La connexion utilise principalement le numéro de téléphone avec PIN
- **Les données sont persistées dans des fichiers JSON locaux**
- **L'application crée automatiquement des comptes de démonstration au premier lancement**
