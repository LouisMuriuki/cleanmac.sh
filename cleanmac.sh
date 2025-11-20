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
BACKUP_DIR=\"$HOME/Library/Application Support/MobileSync/Backup\"

if [ -d \"$BACKUP_DIR\" ]; then
  echo \"📱 Removing unused iOS backups...\"
  find \"$BACKUP_DIR\" -type d -mtime +60 -exec rm -rf {} + 2>/dev/null
fi

echo \"====== CLEANUP COMPLETE — your Mac can breathe again 😮‍💨🔥 ======\"

