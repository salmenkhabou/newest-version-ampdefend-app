# Script pour lancer l'app en mode développement
#!/bin/bash

echo "🚀 Lancement de l'app AMPDefend en mode développement..."

# Vérifier si Flutter est installé
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter n'est pas installé. Installation automatique..."
    
    # Installer Flutter si nécessaire
    if [ ! -d "/opt/flutter" ]; then
        echo "📦 Téléchargement de Flutter..."
        cd /tmp
        wget -q https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.24.3-stable.tar.xz
        tar xf flutter_linux_3.24.3-stable.tar.xz
        sudo mv flutter /opt/flutter
        echo 'export PATH="/opt/flutter/bin:$PATH"' >> ~/.bashrc
    fi
    
    export PATH="/opt/flutter/bin:$PATH"
    flutter config --enable-web
fi

# Aller dans le répertoire du projet
cd "$(dirname "$0")/.."

# Installer les dépendances
echo "📦 Installation des dépendances..."
flutter pub get

# Lancer l'application
echo "🌐 Lancement sur le serveur web..."
echo "👉 L'application sera accessible sur http://localhost:8080"
echo ""
echo "Commandes disponibles pendant l'exécution:"
echo "  - 'r' ou 'R': Hot reload"
echo "  - 'h': Aide"
echo "  - 'q': Quitter"
echo ""
echo "Pour stopper l'app, utilisez Ctrl+C ou tapez 'q'"
echo ""

# Essayer différents ports
PORTS=(8080 3000 4000 5000 8000)

for PORT in "${PORTS[@]}"; do
    echo "🔌 Tentative de lancement sur le port $PORT..."
    if flutter run -d web-server --web-hostname=0.0.0.0 --web-port=$PORT; then
        break
    else
        echo "⚠️  Port $PORT occupé, essai du port suivant..."
    fi
done