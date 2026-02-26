# TransfertApp

Application Flutter de transfert d'argent avec authentification et gestion des transactions.

## Fonctionnalités

### Authentification
- **Inscription** : Création de compte avec validation des champs
- **Connexion** : Authentification sécurisée
- **Déconnexion** : Session sécurisée

### Transfert d'argent
- **Saisie numéro destinataire** : Validation du format du numéro
- **Saisie montant** : Interdiction des montants négatifs
- **Vérification solde** : Vérification automatique du solde suffisant
- **Confirmation** : Validation avant envoi
- **Mise à jour des soldes** : Mise à jour automatique des soldes expéditeur/destinataire

### Historique
- **Liste des transactions** : Affichage chronologique des transactions
- **Détail transaction** : Informations complètes de chaque transaction

### Profil
- **Voir informations** : Affichage des données utilisateur
- **Modifier informations** : Mise à jour du profil

## Architecture

### Gestion d'état
- **Provider** : State management principal
- **setState** : Pour les états locaux simples
- **GetX** : Disponible pour fonctionnalités avancées

### Structure du projet
```
lib/
├── main.dart                 # Point d'entrée
├── models/                   # Modèles de données
│   ├── user.dart            # Modèle utilisateur
│   └── transaction.dart     # Modèle transaction
├── providers/                # State management
│   ├── auth_provider.dart   # Provider authentification
│   └── transaction_provider.dart # Provider transactions
├── services/                 # Logique métier
│   ├── auth_service.dart    # Service authentification
│   └── transaction_service.dart # Service transactions
└── screens/                  # Écrans de l'application
    ├── splash_screen.dart   # Écran de démarrage
    ├── login_screen.dart    # Connexion
    ├── register_screen.dart # Inscription
    ├── dashboard_screen.dart # Tableau de bord
    ├── send_money_screen.dart # Envoi d'argent
    ├── history_screen.dart  # Historique
    └── profile_screen.dart  # Profil utilisateur
```

## Sécurité

### Validations implémentées
- Validation des champs obligatoires
- Interdiction montant négatif
- Vérification solde suffisant
- Format email valide
- Format numéro de téléphone valide
- Longueur minimale mot de passe
- Confirmation mot de passe

### Mesures de sécurité
- Validation côté client
- Messages d'erreur clairs
- Protection contre les transferts vers soi-même
- Vérification de l'unicité des emails et numéros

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

## Utilisation

1. **Première utilisation** : Créez un compte via l'écran d'inscription
2. **Connexion** : Utilisez vos identifiants pour vous connecter
3. **Tableau de bord** : Accédez aux fonctionnalités principales
4. **Envoi d'argent** : Saisissez le numéro du destinataire et le montant
5. **Historique** : Consultez toutes vos transactions
6. **Profil** : Gérez vos informations personnelles

## Fonctionnalités techniques

- Architecture MVVM avec Provider
- Navigation par bottom navigation
- Design Material 3
- Responsive design
- Gestion des erreurs
- Loading states
- Animations et transitions
