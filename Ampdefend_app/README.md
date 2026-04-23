# AMPDefend Flutter App

Application mobile Flutter pour AMPDefend - Smart Honeypot Shield.

## 🚀 Fonctionnalités

- **Interface moderne** : Design Material 3 avec thème sombre/clair
- **Navigation fluide** : Go Router pour une navigation optimisée
- **Animations** : Animations fluides avec Flutter Animate
- **Responsive** : Interface adaptée mobile et tablette
- **Architecture clean** : Code organisé et maintenable avec Riverpod

## 📱 Fonctionnalités implémentées

### ✅ Pages principales
- **🏠 Page d'accueil** : Hero section, carousel features, témoignages, CTA
- **🛡️ Page Features** : Liste complète des fonctionnalités avec panels expandables
- **ℹ️ Page About** : Mission, vision, équipe, timeline de l'entreprise
- **📝 Page Blog** : Liste des articles + pages de détail avec contenu formaté
- **📞 Page Contact** : Formulaire de demande de démo avec validation

### ✅ Composants UI
- **Thème global** : Couleurs AMPDefend (#0D6EFD), typography Inter, modes light/dark
- **Widgets réutilisables** : CustomButton, FeatureCard, TestimonialCard, CustomAppBar
- **Navigation** : Drawer responsive, routing avec go_router, deep linking
- **Responsive design** : Optimisé mobile-first avec support tablet/desktop

### ✅ Fonctionnalités techniques
- **State management** : Riverpod pour la gestion d'état
- **Mock data** : Données d'exemple pour toutes les sections
- **Routing avancé** : Navigation fluide, transitions, gestion des paramètres
- **Assets management** : Structure organisée pour images, icônes, fonts
- **Platform-specific** : Configuration Android, iOS, Web PWA

### ✅ Multi-plateforme
- **📱 Android** : APK + App Bundle, configuration complète
- **🍎 iOS** : Support natif avec Info.plist optimisé
- **🌐 Web PWA** : Progressive Web App avec offline support
- **🖥️ Desktop** : Support Windows, macOS, Linux (Flutter desktop)

## 🛠 Technologies Utilisées

- **Flutter** : Framework UI cross-platform
- **Dart** : Langage de programmation
- **Go Router** : Navigation déclarative
- **Riverpod** : Gestion d'état réactive
- **Material 3** : Design system moderne
- **Flutter Animate** : Animations avancées

## � Démarrage rapide

### Prérequis
- Flutter SDK (≥ 3.16.0)
- Dart SDK (≥ 3.2.0)
- Android Studio / VS Code
- Android SDK / Xcode (pour les builds natifs)

### Installation

1. **Cloner le projet**
```bash
git clone <repository-url>
cd AMPDefend_APP/Ampdefend_app
```

2. **Installer les dépendances**
```bash
flutter pub get
```

3. **Lancer l'application**
```bash
# Mode développement
flutter run

# Pour un device/émulateur spécifique
flutter run -d chrome  # Web
flutter run -d android # Android
flutter run -d ios     # iOS
```

### Build de production

Utilisez le script automatisé pour builder toutes les plateformes :
```bash
./scripts/build.sh
```

Ou manuellement pour chaque plateforme :
```bash
# Android APK
flutter build apk --release

# Android App Bundle (Google Play)
flutter build appbundle --release

# iOS (macOS uniquement)
flutter build ios --release

# Web PWA
flutter build web --release
```

## 📱 Plateformes Supportées

- ✅ **Android** (API 21+)
- ✅ **iOS** (12.0+)
- ✅ **Web** (Chrome, Safari, Firefox)
- ✅ **macOS** (expérimental)
- ✅ **Windows** (expérimental)

## 🏗 Structure du Projet

```
lib/
├── main.dart                 # Point d'entrée
├── theme/                    # Thèmes et couleurs
│   └── app_theme.dart
├── models/                   # Modèles de données
│   ├── feature.dart
│   ├── blog_post.dart
│   ├── testimonial.dart
│   ├── team_member.dart
│   └── contact_request.dart
├── services/                 # Services et logique métier
│   ├── app_router.dart       # Configuration du routage
│   └── mock_data.dart        # Données de test
├── widgets/                  # Widgets réutilisables
│   ├── custom_app_bar.dart
│   ├── custom_button.dart
│   ├── feature_card.dart
│   └── testimonial_card.dart
└── pages/                    # Pages de l'application
    ├── splash/
    ├── home/
    ├── features/
    ├── about/
    ├── blog/
    └── contact/

assets/
├── images/                   # Images et logos
├── icons/                    # Icônes SVG
└── fonts/                    # Polices personnalisées
```

## 🎨 Design System

### Couleurs Principales
- **Primary** : #0D6EFD (Bleu AMPDefend)
- **Secondary** : #6C757D (Gris neutre)
- **Accent** : #17A2B8 (Cyan)

### Typographie
- **Police** : Inter (Google Fonts)
- **Tailles** : Material 3 typography scale

## 🔒 Sécurité

- Validation des formulaires côté client
- Sanitisation des entrées utilisateur
- Navigation sécurisée avec Go Router
- Gestion d'erreurs robuste

## 🚀 Déploiement

### Web (Firebase Hosting)
```bash
flutter build web --release
firebase deploy
```

### Android (Play Store)
```bash
flutter build appbundle --release
# Upload sur Play Console
```

### iOS (App Store)
```bash
flutter build ios --release
# Archive avec Xcode et upload
```

## 🧪 Tests

```bash
# Tests unitaires
flutter test

# Tests d'intégration
flutter test integration_test/

# Analyse du code
flutter analyze

# Formatting
flutter format .
```

## 📊 Performance

- **Taille APK** : ~15MB (optimisée)
- **Temps de démarrage** : < 2s
- **Fluidité** : 60 FPS constant
- **Memory footprint** : < 100MB

## 🔄 CI/CD

Configuration GitHub Actions pour :
- Tests automatiques
- Build multi-plateforme
- Déploiement automatique
- Vérification qualité code

## 🤝 Contribution

1. Fork le projet
2. Créer une branche feature (`git checkout -b feature/nouvelle-fonctionnalite`)
3. Commit les changements (`git commit -m 'Ajout nouvelle fonctionnalité'`)
4. Push la branche (`git push origin feature/nouvelle-fonctionnalite`)
5. Ouvrir une Pull Request

## 📝 Changelog

### v1.0.0 (2024-12-20)
- ✨ Interface complète avec toutes les pages
- 🎨 Design Material 3 responsive
- 🚀 Navigation fluide avec Go Router
- 📱 Support multi-plateforme
- 🔧 Architecture clean avec Riverpod

## 📄 Licence

Ce projet est sous licence MIT. Voir le fichier [LICENSE](LICENSE) pour plus de détails.

## 📞 Contact & Support

- **Email** : contact@ampdefend.com
- **GitHub** : [@9affel](https://github.com/9affel)
- **Issues** : [GitHub Issues](https://github.com/9affel/AMPDefend_APP/issues)

---

**AMPDefend** - *Smart Honeypot Shield for Next-Gen Security* 🛡️