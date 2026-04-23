# Structure des fichiers essentiels - AMPDefend Flutter App

## 📁 Fichiers ESSENTIELS conservés dans Git

### 🎯 Code source Dart
```
lib/                          # Code source principal
├── main.dart                # Point d'entrée
├── theme/                   # Configuration thème
├── models/                  # Modèles de données
├── services/               # Logique métier et routing
├── widgets/                # Composants réutilisables
├── pages/                  # Pages de l'application
└── utils/                  # Utilitaires et constantes
```

### 🌐 Configuration Web essentielle
```
web/
├── index.html              # ✅ Template HTML (ESSENTIEL)
├── manifest.json           # ✅ Configuration PWA (ESSENTIEL)
└── icons/
    └── .gitkeep           # ✅ Maintient la structure (ESSENTIEL)
```

### 📦 Configuration projet
```
pubspec.yaml                # ✅ Dépendances et métadonnées
analysis_options.yaml       # ✅ Configuration linting
.gitignore                  # ✅ Exclusions Git
README.md                   # ✅ Documentation
DEVELOPMENT.md              # ✅ Guide développement
TROUBLESHOOTING.md          # ✅ Guide dépannage
```

### 📱 Configuration plateformes
```
android/                    # ✅ Configuration Android native
├── app/build.gradle
├── app/src/main/AndroidManifest.xml
└── app/src/main/kotlin/

ios/                        # ✅ Configuration iOS native
└── Runner/
    ├── Info.plist
    └── AppDelegate.swift
```

## 🚫 Fichiers EXCLUS du Git (générés automatiquement)

### 🌐 Fichiers web générés
- `web/main.dart.js` - Code compilé Flutter
- `web/flutter_service_worker.js` - Service worker généré
- `web/version.json` - Version générée
- `web/flutter.js` - Runtime Flutter
- `web/meta.json` - Métadonnées générées
- `web/favicon.png` - Favicon généré
- `web/assets/` - Assets compilés
- `web/canvaskit/` - Librairies rendering
- `web/icons/*.png` - Icônes générées

### 🔧 Artefacts de build
- `build/` - Builds compilés
- `.dart_tool/` - Cache Dart
- `**/*.js.map` - Source maps
- `**/*.dill` - Bytecode Dart
- `**/*.deps` - Fichiers dépendances

## 🎯 Avantages de cette structure

✅ **Repository léger** - Seulement le code source essentiel
✅ **Pas de conflits** - Fichiers générés exclus
✅ **Build reproductible** - Chaque développeur génère ses propres artifacts
✅ **Focus développement** - Concentration sur le code métier
✅ **CI/CD propre** - Builds automatisés sans fichiers obsolètes

## 🚀 Workflow développement

1. **Clone** : `git clone` récupère seulement les fichiers essentiels
2. **Setup** : `flutter pub get` installe les dépendances
3. **Build** : `flutter run -d web-server` génère les fichiers web
4. **Dev** : Modification du code source dans `lib/`
5. **Commit** : Seulement les changements de code source

Les fichiers web seront automatiquement régénérés à chaque `flutter run` ou `flutter build web`.