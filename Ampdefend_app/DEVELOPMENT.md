# Guide de développement - AMPDefend Flutter App

## 🔧 Environnement de développement

### Configuration recommandée
- **IDE** : VS Code avec extensions Flutter/Dart
- **Flutter** : Version stable (≥ 3.16.0)
- **Dart** : Version stable (≥ 3.2.0)

### Extensions VS Code recommandées
- Flutter (Dart-Code.flutter)
- Dart (Dart-Code.dart-code)
- Riverpod Snippets (robert-brunhage.flutter-riverpod-snippets)
- Flutter Intl (localizely.flutter-intl)

## 🎨 Guide de style et conventions

### Architecture
- **Pattern** : MVVM avec Riverpod
- **State Management** : Riverpod (StateProvider, FutureProvider)
- **Routing** : go_router avec navigation déclarative
- **Structure** : Feature-based organization

### Conventions de nommage
- **Fichiers** : snake_case (ex: `home_page.dart`)
- **Classes** : PascalCase (ex: `HomePage`)
- **Variables/fonctions** : camelCase (ex: `getCurrentUser`)
- **Constantes** : SCREAMING_SNAKE_CASE (ex: `APP_NAME`)

### Structure des widgets
```dart
class CustomWidget extends ConsumerWidget {
  const CustomWidget({
    super.key,
    required this.title,
    this.subtitle,
  });

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    
    return Container(
      // Widget implementation
    );
  }
}
```

## 🚀 Processus de développement

### 1. Nouvelle fonctionnalité
1. Créer une branche : `git checkout -b feature/nom-fonctionnalite`
2. Développer avec tests unitaires
3. Tester sur tous les appareils cibles
4. Documenter les changements
5. Créer une pull request

### 2. Structure des tests
```
test/
├── unit/                 # Tests unitaires
│   ├── models/
│   ├── services/
│   └── utils/
├── widget/              # Tests de widgets
│   ├── pages/
│   └── widgets/
└── integration/         # Tests d'intégration
    └── app_test.dart
```

### 3. Performance
- Utiliser `const` constructors quand possible
- Éviter les rebuilds inutiles avec `Consumer` ciblé
- Optimiser les images (format WebP)
- Lazy loading pour les listes longues

## 📱 Déploiement

### Android
```bash
# Debug
flutter build apk --debug

# Release
flutter build appbundle --release
keytool -genkey -v -keystore upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

### iOS
```bash
# Prérequis: Xcode et certificats Apple
flutter build ios --release
```

### Web
```bash
# PWA optimisée
flutter build web --release --web-renderer html
```

## 🐛 Debugging

### Outils utiles
- **Flutter Inspector** : Analyser la hiérarchie des widgets
- **Performance Overlay** : `flutter run --profile`
- **Memory profiling** : DevTools
- **Hot reload** : `r` dans le terminal

### Logs et monitoring
```dart
// Utiliser les logs appropriés
debugPrint('Debug info: $variable');
log('Error occurred', error: error, stackTrace: stackTrace);
```

## 🔒 Sécurité

### Bonnes pratiques
- Ne jamais commiter d'API keys
- Utiliser des variables d'environnement
- Valider toutes les entrées utilisateur
- Implémenter le certificate pinning
- Chiffrer les données sensibles

### Configuration API
```dart
// Utiliser flutter_dotenv pour les secrets
const String apiBaseUrl = String.fromEnvironment('API_BASE_URL');
const String apiKey = String.fromEnvironment('API_KEY');
```

## 📊 Métriques et analytics

### Performance metrics
- Time to first frame
- App size (APK/IPA)
- Memory usage
- Battery consumption

### User analytics
- Écrans les plus visités
- Taux de conversion des CTA
- Erreurs utilisateur
- Temps de session

---

**Note** : Ce guide évoluera avec le projet. Consultez régulièrement les mises à jour.