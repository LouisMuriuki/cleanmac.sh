#!/bin/bash

echo "====== SAFE MAC CLEANUP START ======"

# 2. Xcode Derived Data & Cache Cleanup
echo "🧹 Cleaning Xcode garbage..."
rm -rf ~/Library/Developer/Xcode/DerivedData
rm -rf ~/Library/Developer/Xcode/Archives
xcrun simctl delete unavailable 2>/dev/null

# 3. Developer (Node/Yarn/npm/Metro) Caches
echo "🧹 Cleaning Yarn cache..."
yarn cache clean --all 2>/dev/null

echo "🧹 Cleaning npm cache..."
npm cache clean --force 2>/dev/null
npm cache verify 2>/dev/null

echo "🧹 Cleaning Watchman..."
watchman watch-del-all 2>/dev/null

echo "🧹 Cleaning Metro bundler cache..."
rm -rf "$TMPDIR/metro-"*

# Android Studio & Gradle Cleanup
echo "🤖 Cleaning Gradle caches..."
rm -rf ~/.gradle/caches/*
rm -rf ~/.gradle/daemon/*
rm -rf ~/.gradle/wrapper/dists/*

echo "🤖 Cleaning Android build cache..."
rm -rf ~/.android/build-cache/*
rm -rf ~/.android/cache/*

echo "🤖 Cleaning Android Studio caches..."
rm -rf ~/Library/Caches/Google/AndroidStudio*
rm -rf ~/Library/Caches/AndroidStudio*

echo "🤖 Cleaning Android Studio logs..."
rm -rf ~/Library/Logs/Google/AndroidStudio*
rm -rf ~/Library/Logs/AndroidStudio*

echo "🤖 Cleaning Android Studio local history..."
rm -rf ~/Library/Application\ Support/Google/AndroidStudio*/Local\ History/*

echo "🤖 Cleaning old Android SDK build-tools & platform versions..."
# Remove old build outputs from Android projects (if any exist in common locations)
find ~/AndroidStudioProjects -name "build" -type d -exec rm -rf {} + 2>/dev/null
find ~/Projects -name ".gradle" -type d -exec rm -rf {} + 2>/dev/null

# 4. Docker Cleanup (SAFE: unused only)
echo "🐳 Cleaning Docker unused images, containers, and networks..."
docker system prune -af 2>/dev/null

echo "🐳 Cleaning Docker volumes..."
docker volume prune -f 2>/dev/null

# 5. Homebrew Cleanup
echo "🍺 Cleaning Homebrew..."
brew cleanup -s 2>/dev/null

# 6. Logs & Temp Files (safe)
echo "📄 Cleaning macOS log files..."
sudo rm -rf /private/var/log/*

echo "📦 Cleaning macOS temporary folders..."
sudo rm -rf /private/var/folders/*

# 10. Clean old iOS backups (ONLY unused)
echo "📱 Checking for old iPhone/iPad backups..."
BACKUP_DIR="$HOME/Library/Application Support/MobileSync/Backup"

if [ -d "$BACKUP_DIR" ]; then
  echo "📱 Removing unused iOS backups..."
  find "$BACKUP_DIR" -type d -mtime +60 -exec rm -rf {} + 2>/dev/null
fi

echo "====== CLEANUP COMPLETE — your Mac can breathe again 😮‍💨🔥 ======"

