#!/bin/bash
set -e

echo "🚨 ULTRA CLEAN macOS STARTED"
echo "----------------------------------"

# Ask for admin once
sudo -v

####################################
# SYSTEM CACHES
####################################
echo "🧹 Cleaning system caches..."
sudo rm -rf /Library/Caches/*
rm -rf ~/Library/Caches/*

####################################
# LOGS
####################################
echo "🧹 Cleaning logs..."
sudo rm -rf /private/var/log/*
rm -rf ~/Library/Logs/*

####################################
# XCODE (🔥 HUGE SPACE)
####################################
echo "🧹 Cleaning Xcode..."
rm -rf ~/Library/Developer/Xcode/DerivedData
rm -rf ~/Library/Developer/Xcode/Archives
rm -rf ~/Library/Developer/Xcode/iOS\ DeviceSupport
rm -rf ~/Library/Developer/Xcode/CoreSimulator

####################################
# IOS SIMULATORS (🔥🔥🔥)
####################################
echo "🧹 Removing all iOS simulators..."
xcrun simctl shutdown all || true
xcrun simctl erase all || true
rm -rf ~/Library/Developer/CoreSimulator

####################################
# FLUTTER (🔥)
####################################
echo "🧹 Cleaning Flutter..."
flutter clean || true
rm -rf ~/.pub-cache
rm -rf ~/Library/Developer/flutter
rm -rf ~/.dartServer
rm -rf ~/.dart

####################################
# HOMEBREW (🔥🔥)
####################################
echo "🧹 Cleaning Homebrew..."
brew cleanup -s || true
brew autoremove || true
rm -rf ~/Library/Caches/Homebrew

####################################
# COCOAPODS
####################################
echo "🧹 Cleaning CocoaPods..."
rm -rf ~/.cocoapods
rm -rf ~/Library/Caches/CocoaPods

####################################
# TEMP FILES
####################################
echo "🧹 Cleaning temp files..."
sudo rm -rf /private/var/tmp/*
rm -rf /tmp/*

####################################
# QUICKLOOK CACHE
####################################
echo "🧹 Resetting QuickLook..."
qlmanage -r cache

####################################
# MAIL & SAFARI CACHE (SAFE)
####################################
rm -rf ~/Library/Containers/com.apple.mail/Data/Library/Caches
rm -rf ~/Library/Safari/Cache.db

####################################
# TRASH
####################################
echo "🧹 Emptying Trash..."
rm -rf ~/.Trash/*

####################################
# MEMORY
####################################
echo "🧠 Purging inactive memory..."
sudo purge || true

####################################
# DONE
####################################
echo "----------------------------------"
echo "✅ ULTRA CLEAN FINISHED"
echo "🚀 REBOOT RECOMMENDED"
