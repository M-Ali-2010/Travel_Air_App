#!/bin/bash

echo "🚀 FIXING SKYLINE PROJECT..."

# 1. Удаляем несуществующий файл, если где-то остался
echo "🧹 Removing bottom_nav.dart if exists..."
rm -f lib/widgets/bottom_nav.dart

# 2. Убираем импорт bottom_nav.dart из home_screen.dart
echo "✂️ Removing bottom_nav import..."
sed -i '' "/bottom_nav.dart/d" lib/screens/home_screen.dart

# 3. Убираем FloatingSearchButton
echo "✂️ Removing FloatingSearchButton..."
sed -i '' "/FloatingSearchButton/d" lib/screens/home_screen.dart

# 4. Убираем BottomNav
echo "✂️ Removing BottomNav..."
sed -i '' "/BottomNav/d" lib/screens/home_screen.dart

# 5. Убираем возможный второй HomeScreen (в book_flight_screen.dart)
if grep -q "class HomeScreen" lib/screens/book_flight_screen.dart 2>/dev/null; then
  echo "⚠️ Renaming duplicate HomeScreen in book_flight_screen.dart"
  sed -i '' "s/class HomeScreen/class BookFlightHomeScreen/g" lib/screens/book_flight_screen.dart
fi

# 6. Flutter clean
echo "🧼 Running flutter clean..."
flutter clean

# 7. Get packages
echo "📦 Getting packages..."
flutter pub get

echo "✅ DONE! Project should compile now."

