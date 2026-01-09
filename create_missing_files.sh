#!/bin/bash

echo "🚀 Creating missing folders..."

mkdir -p lib/screens/hotel
mkdir -p lib/screens/car
mkdir -p lib/screens/train
mkdir -p lib/services
mkdir -p lib/models

echo "📄 Creating screen files..."

touch lib/screens/hotel/hotel_countries_screen.dart
touch lib/screens/hotel/hotel_list_screen.dart
touch lib/screens/car/car_rental_screen.dart
touch lib/screens/train/train_routes_screen.dart

echo "📄 Creating service files..."

touch lib/services/favorites_service.dart

echo "📄 Creating model files..."

touch lib/models/hotel.dart
touch lib/models/car.dart
touch lib/models/train_route.dart

echo "✅ All missing files & folders created successfully!"
