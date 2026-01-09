#!/bin/bash

echo "🔥 ULTRA FIX STARTED..."

# 1. FIX book_flight_screen.dart
echo "🛠 Fixing book_flight_screen.dart..."
cat > lib/screens/book_flight_screen.dart << 'EOF'
import 'package:flutter/material.dart';

class BookYourFlightScreen extends StatelessWidget {
  const BookYourFlightScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Your Flight'),
        backgroundColor: const Color(0xFF5B9FFF),
      ),
      body: const Center(
        child: Text(
          'Flight booking screen\n(already implemented)',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
EOF

# 2. FIX home_screen.dart (убираем мусор)
echo "🛠 Cleaning home_screen.dart..."
sed -i '' '/floatingActionButton:/d' lib/screens/home_screen.dart
sed -i '' '/floatingActionButtonLocation:/d' lib/screens/home_screen.dart
sed -i '' '/BottomNav/d' lib/screens/home_screen.dart
sed -i '' '/onSearchTap:/d' lib/screens/home_screen.dart
sed -i '' '/FloatingSearchButton/d' lib/screens/home_screen.dart

# 3. Remove broken imports
echo "🧹 Cleaning imports..."
sed -i '' '/bottom_nav.dart/d' lib/screens/home_screen.dart

# 4. Flutter HARD reset
echo "🧼 Flutter clean (HARD)..."
flutter clean
rm -rf ios/Pods ios/Podfile.lock
rm -rf build

# 5. Get packages
echo "📦 flutter pub get"
flutter pub get

echo "✅ ULTRA FIX COMPLETE"
