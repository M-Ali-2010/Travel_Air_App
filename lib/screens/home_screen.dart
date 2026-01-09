import 'dart:ui';

import 'package:flutter/material.dart';
import 'book_flight_screen.dart';
import 'boarding_pass_screen.dart';
import 'profile_screen.dart';
import 'package:skyline/models/flight_data.dart';
import 'package:flutter/services.dart';
import 'select_flight_screen.dart';

class MockData {
  static const Map<String, List<Hotel>> hotelsByCountry = {
    'France': [
      Hotel('Le Royal Monceau', 'assets/hotels/france_1.jpg', 4.8, 450),
      Hotel('Shangri-La Paris', 'assets/hotels/france_2.jpg', 4.9, 520),
      Hotel('Hotel Plaza Athénée', 'assets/hotels/france_3.jpg', 4.7, 480),
      Hotel('Le Bristol Paris', 'assets/hotels/france_4.jpg', 4.8, 510),
      Hotel('Four Seasons George V', 'assets/hotels/france_5.jpg', 4.9, 550),
    ],
    'Indonesia': [
      Hotel('Four Seasons Bali', 'assets/hotels/indonesia_1.jpg', 4.8, 320),
      Hotel('COMO Uma Ubud', 'assets/hotels/indonesia_2.jpg', 4.7, 280),
      Hotel('The St. Regis Bali', 'assets/hotels/indonesia_3.jpg', 4.9, 380),
      Hotel('Bulgari Resort Bali', 'assets/hotels/indonesia_4.jpg', 4.8, 410),
      Hotel('Mandapa Ritz-Carlton', 'assets/hotels/indonesia_5.jpg', 4.9, 450),
    ],
    'Italy': [
      Hotel('Hotel Danieli Venice', 'assets/hotels/italy_1.jpg', 4.7, 390),
      Hotel('Villa d\'Este Como', 'assets/hotels/italy_2.jpg', 4.8, 420),
      Hotel('Belmond Hotel Caruso', 'assets/hotels/italy_3.jpg', 4.9, 460),
      Hotel('Grand Hotel Tremezzo', 'assets/hotels/italy_4.jpg', 4.7, 350),
      Hotel('San Clemente Palace', 'assets/hotels/italy_5.jpg', 4.8, 380),
    ],
    'Spain': [
      Hotel('Hotel Arts Barcelona', 'assets/hotels/spain_1.jpg', 4.8, 380),
      Hotel('Gran Hotel La Florida', 'assets/hotels/spain_2.jpg', 4.7, 340),
      Hotel('Mandarin Oriental', 'assets/hotels/spain_3.jpg', 4.9, 420),
      Hotel('Hotel Palace Barcelona', 'assets/hotels/spain_4.jpg', 4.6, 310),
      Hotel('W Barcelona', 'assets/hotels/spain_5.jpg', 4.8, 390),
    ],
    'Thailand': [
      Hotel('Mandarin Oriental Bangkok', 'assets/hotels/thailand_1.jpg', 4.9, 350),
      Hotel('The Peninsula Bangkok', 'assets/hotels/thailand_2.jpg', 4.8, 320),
      Hotel('Anantara Siam', 'assets/hotels/thailand_3.jpg', 4.7, 290),
      Hotel('Banyan Tree Bangkok', 'assets/hotels/thailand_4.jpg', 4.8, 340),
      Hotel('The Sukhothai', 'assets/hotels/thailand_5.jpg', 4.9, 380),
    ],
    'Japan': [
      Hotel('Park Hyatt Tokyo', 'assets/hotels/japan_1.jpg', 4.9, 520),
      Hotel('Aman Tokyo', 'assets/hotels/japan_2.jpg', 4.9, 650),
      Hotel('The Ritz-Carlton Tokyo', 'assets/hotels/japan_3.jpg', 4.8, 480),
      Hotel('Mandarin Oriental Tokyo', 'assets/hotels/japan_4.jpg', 4.8, 500),
      Hotel('Four Seasons Kyoto', 'assets/hotels/japan_5.jpg', 4.9, 580),
    ],
    'UAE': [
      Hotel('Burj Al Arab', 'assets/hotels/uae_1.jpg', 4.9, 1200),
      Hotel('Atlantis The Palm', 'assets/hotels/uae_2.jpg', 4.7, 450),
      Hotel('Armani Hotel Dubai', 'assets/hotels/uae_3.jpg', 4.8, 520),
      Hotel('Jumeirah Beach Hotel', 'assets/hotels/uae_4.jpg', 4.7, 380),
      Hotel('One&Only The Palm', 'assets/hotels/uae_5.jpg', 4.9, 680),
    ],
    'USA': [
      Hotel('The Plaza New York', 'assets/hotels/usa_1.jpg', 4.7, 580),
      Hotel('Beverly Hills Hotel', 'assets/hotels/usa_2.jpg', 4.8, 620),
      Hotel('Four Seasons Miami', 'assets/hotels/usa_3.jpg', 4.7, 450),
      Hotel('The Venetian Las Vegas', 'assets/hotels/usa_4.jpg', 4.6, 280),
      Hotel('Hotel del Coronado', 'assets/hotels/usa_5.jpg', 4.8, 420),
    ],
    'Greece': [
      Hotel('Katikies Santorini', 'assets/hotels/greece_1.jpg', 4.9, 520),
      Hotel('Mykonos Grand Hotel', 'assets/hotels/greece_2.jpg', 4.8, 480),
      Hotel('Blue Palace Crete', 'assets/hotels/greece_3.jpg', 4.7, 390),
      Hotel('Canaves Oia', 'assets/hotels/greece_4.jpg', 4.9, 550),
      Hotel('Santa Marina Mykonos', 'assets/hotels/greece_5.jpg', 4.8, 460),
    ],
    'Maldives': [
      Hotel('Soneva Jani', 'assets/hotels/maldives_1.jpg', 4.9, 1100),
      Hotel('St. Regis Maldives', 'assets/hotels/maldives_2.jpg', 4.9, 980),
      Hotel('Four Seasons Landaa', 'assets/hotels/maldives_3.jpg', 4.8, 850),
      Hotel('Conrad Maldives', 'assets/hotels/maldives_4.jpg', 4.8, 720),
      Hotel('Waldorf Astoria', 'assets/hotels/maldives_5.jpg', 4.9, 920),
    ],
    'Switzerland': [
      Hotel('Badrutt\'s Palace', 'assets/hotels/swiss_1.jpg', 4.8, 680),
      Hotel('The Dolder Grand', 'assets/hotels/swiss_2.jpg', 4.9, 620),
      Hotel('Baur au Lac', 'assets/hotels/swiss_3.jpg', 4.8, 590),
      Hotel('Grand Hotel Zermatterhof', 'assets/hotels/swiss_4.jpg', 4.7, 480),
      Hotel('Victoria-Jungfrau', 'assets/hotels/swiss_5.jpg', 4.8, 520),
    ],
    'UK': [
      Hotel('The Savoy London', 'assets/hotels/uk_1.jpg', 4.8, 580),
      Hotel('Claridge\'s', 'assets/hotels/uk_2.jpg', 4.9, 620),
      Hotel('The Ritz London', 'assets/hotels/uk_3.jpg', 4.8, 650),
      Hotel('Shangri-La The Shard', 'assets/hotels/uk_4.jpg', 4.7, 490),
      Hotel('The Langham', 'assets/hotels/uk_5.jpg', 4.8, 520),
    ],
    'Australia': [
      Hotel('Park Hyatt Sydney', 'assets/hotels/australia_1.jpg', 4.8, 520),
      Hotel('Crown Towers Melbourne', 'assets/hotels/australia_2.jpg', 4.7, 380),
      Hotel('The Langham Sydney', 'assets/hotels/australia_3.jpg', 4.8, 450),
      Hotel('Qualia Hamilton Island', 'assets/hotels/australia_4.jpg', 4.9, 680),
      Hotel('COMO The Treasury', 'assets/hotels/australia_5.jpg', 4.7, 420),
    ],
    'Turkey': [
      Hotel('Çırağan Palace', 'assets/hotels/turkey_1.jpg', 4.9, 480),
      Hotel('Four Seasons Sultanahmet', 'assets/hotels/turkey_2.jpg', 4.8, 420),
      Hotel('Raffles Istanbul', 'assets/hotels/turkey_3.jpg', 4.8, 390),
      Hotel('The Ritz-Carlton Istanbul', 'assets/hotels/turkey_4.jpg', 4.7, 360),
      Hotel('Mandarin Oriental Bodrum', 'assets/hotels/turkey_5.jpg', 4.9, 520),
    ],
    'Singapore': [
      Hotel('Marina Bay Sands', 'assets/hotels/singapore_1.jpg', 4.7, 380),
      Hotel('Raffles Singapore', 'assets/hotels/singapore_2.jpg', 4.9, 620),
      Hotel('The Fullerton Hotel', 'assets/hotels/singapore_3.jpg', 4.8, 420),
      Hotel('Capella Singapore', 'assets/hotels/singapore_4.jpg', 4.9, 580),
      Hotel('Shangri-La Singapore', 'assets/hotels/singapore_5.jpg', 4.8, 390),
    ],
  };

  static const Map<String, String> countryFlags = {
    'France': '🇫🇷',
    'Indonesia': '🇮🇩',
    'Italy': '🇮🇹',
    'Spain': '🇪🇸',
    'Thailand': '🇹🇭',
    'Japan': '🇯🇵',
    'UAE': '🇦🇪',
    'USA': '🇺🇸',
    'Greece': '🇬🇷',
    'Maldives': '🇲🇻',
    'Switzerland': '🇨🇭',
    'UK': '🇬🇧',
    'Australia': '🇦🇺',
    'Turkey': '🇹🇷',
    'Singapore': '🇸🇬',
  };

  static const Map<String, String> countryCities = {
    'France': 'Paris',
    'Indonesia': 'Bali',
    'Italy': 'Rome',
    'Spain': 'Barcelona',
    'Thailand': 'Bangkok',
    'Japan': 'Tokyo',
    'UAE': 'Dubai',
    'USA': 'New York',
    'Greece': 'Athens',
    'Maldives': 'Male',
    'Switzerland': 'Zurich',
    'UK': 'London',
    'Australia': 'Sydney',
    'Turkey': 'Istanbul',
    'Singapore': 'Singapore',
  };

  static const List<Car> cars = [
    Car('Tesla Model S', 'Electric', 'assets/cars/tesla_s.jpg', 120),
    Car('BMW 7 Series', 'Luxury', 'assets/cars/bmw_7.jpg', 150),
    Car('Mercedes S-Class', 'Luxury', 'assets/cars/merc_s.jpg', 160),
    Car('Audi A8', 'Luxury', 'assets/cars/audi_a8.jpg', 140),
    Car('Porsche Taycan', 'Electric', 'assets/cars/porsche_taycan.jpg', 180),
    Car('Range Rover', 'SUV', 'assets/cars/range_rover.jpg', 170),
    Car('Lexus LS', 'Luxury', 'assets/cars/lexus_ls.jpg', 130),
    Car('Jaguar XJ', 'Luxury', 'assets/cars/jaguar_xj.jpg', 145),
    Car('Maserati Quattroporte', 'Luxury', 'assets/cars/maserati.jpg', 175),
    Car('Bentley Flying Spur', 'Luxury', 'assets/cars/bentley.jpg', 250),
  ];

  static const List<TrainRoute> trains = [
    TrainRoute('New York', 'Washington DC', '08:30', '11:45', 95),
    TrainRoute('Paris', 'Lyon', '09:00', '11:30', 85),
    TrainRoute('London', 'Edinburgh', '10:15', '15:00', 120),
    TrainRoute('Berlin', 'Munich', '07:45', '12:15', 110),
    TrainRoute('Tokyo', 'Osaka', '08:00', '10:30', 140),
    TrainRoute('Madrid', 'Barcelona', '09:30', '12:30', 95),
    TrainRoute('Rome', 'Milan', '08:15', '11:00', 80),
    TrainRoute('Amsterdam', 'Brussels', '10:00', '12:00', 45),
  ];

  static final List<Booking> myBookings = [];
}

class Hotel {
  final String name;
  final String imagePath;
  final double rating;
  final int pricePerNight;

  const Hotel(this.name, this.imagePath, this.rating, this.pricePerNight);
}

class Car {
  final String model;
  final String type;
  final String imagePath;
  final int pricePerDay;

  const Car(this.model, this.type, this.imagePath, this.pricePerDay);
}

class TrainRoute {
  final String from;
  final String to;
  final String departureTime;
  final String arrivalTime;
  final int price;

  const TrainRoute(this.from, this.to, this.departureTime, this.arrivalTime, this.price);
}

class Booking {
  final String type;
  final String title;
  final String details;
  final String date;
  final int price;

  const Booking({
    required this.type,
    required this.title,
    required this.details,
    required this.date,
    required this.price,
  });
}

const Color appBarGlassColor = Color(0xFFF2F2F7);
double appBarGlassOpacity(double t) => 0.04 + 0.04 * t;
double appBarGlassSigma(double t) => 12 + 4 * t;

const Color bottomGlassColor = Color(0xFFE0C3FC);
double bottomGlassOpacity(double t) => 0.04 + 0.02 * t;
double bottomGlassSigma(double t) => 10 + 2 * t;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {

  int _currentTab = 0; // ✅ ОБЯЗАТЕЛЬНО

  final Set<String> _favorites = {};
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollOffset = ValueNotifier(0.0);
  late AnimationController _fabController;
  late Animation<double> _fabAnimation;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      _scrollOffset.value = _scrollController.offset;
    });

    _fabController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _fabAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fabController, curve: Curves.easeInOut),
    );

    _fabController.forward();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _scrollOffset.dispose();
    _fabController.dispose();
    super.dispose();
  }

  void _toggleFavorite(String city) {
    setState(() {
      if (_favorites.contains(city)) {
        _favorites.remove(city);
      } else {
        _favorites.add(city);
      }
    });
  }

  void _showStyledNotification(String message, {bool isSuccess = true}) {
    final overlay = Overlay.of(context);
    final overlayEntry = OverlayEntry(
      builder: (context) =>
          _PremiumNotification(
            message: message,
            isSuccess: isSuccess,
          ),
    );
    overlay.insert(overlayEntry);
    Future.delayed(const Duration(milliseconds: 2500), () {
      overlayEntry.remove();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBody: true,
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              controller: _scrollController,
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  _buildUserHeader(context),
                  const SizedBox(height: 24),
                  _buildHeroCard(),
                  const SizedBox(height: 28),
                  _buildCategoryButtons(),
                  const SizedBox(height: 32),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      'Explore Destinations',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF1A1A1A),
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildDestinationsList(),
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
          _buildGlassAppBar(),
        ],
      ),
      floatingActionButton: ScaleTransition(
        scale: _fabAnimation,
        child: Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [Color(0xFF5B9FFF), Color(0xFF4A7FE8)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF5B9FFF).withOpacity(0.4),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                    const BookYourFlightScreen(),
                    transitionsBuilder: (context, animation, secondaryAnimation,
                        child) {
                      return FadeTransition(opacity: animation, child: child);
                    },
                  ),
                );
              },
              child: const Icon(
                Icons.search_rounded,
                color: Colors.white,
                size: 30,
              ),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildUserHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.55),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: Colors.white.withOpacity(0.35),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.12),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/avatar.png',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) {
                        return Container(
                          color: const Color(0xFF5B9FFF),
                          child: const Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 26,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ProfileScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      'Hi, Catherine !',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF1A1A1A),
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeroCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Container(
          height: 170,
          width: double.infinity,
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  'assets/home_hero.png',
                  fit: BoxFit.cover,
                ),
              ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.0),
                        Colors.black.withOpacity(0.1),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 20,
                top: 20,
                right: 60,
                child: Text(
                  "Let's Discover\nA New Adventure !",
                  maxLines: 2,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: const Color(0xFF1A1A2E),
                    height: 1.25,
                    letterSpacing: 0.2,
                    shadows: [
                      Shadow(
                        color: Colors.white.withOpacity(0.3),
                        blurRadius: 4,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: _CategoryButton(
              icon: Icons.flight_takeoff_rounded,
              label: 'Flight',
              gradient: const LinearGradient(
                colors: [Color(0xFF5B9FFF), Color(0xFF4A7FE8)],
              ),
              onTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                    const BookYourFlightScreen(),
                    transitionsBuilder: (context, animation, secondaryAnimation,
                        child) {
                      return SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(1, 0),
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      );
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _CategoryButton(
              icon: Icons.hotel_rounded,
              label: 'Hotel',
              gradient: const LinearGradient(
                colors: [Color(0xFF5B9FFF), Color(0xFF4A7FE8)],
              ),
              onTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                    const CountryListScreen(),
                    transitionsBuilder: (context, animation, secondaryAnimation,
                        child) {
                      return SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(1, 0),
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      );
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _CategoryButton(
              icon: Icons.directions_car_rounded,
              label: 'Car',
              gradient: const LinearGradient(
                colors: [Color(0xFF5B9FFF), Color(0xFF4A7FE8)],
              ),
              onTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                    const CarRentalScreen(),
                    transitionsBuilder: (context, animation, secondaryAnimation,
                        child) {
                      return SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(1, 0),
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      );
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _CategoryButton(
              icon: Icons.train_rounded,
              label: 'Train',
              gradient: const LinearGradient(
                colors: [Color(0xFF5B9FFF), Color(0xFF4A7FE8)],
              ),
              onTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                    const TrainRoutesScreen(),
                    transitionsBuilder: (context, animation, secondaryAnimation,
                        child) {
                      return SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(1, 0),
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDestinationsList() {
    return SizedBox(
      height: 240,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: 2,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (context, index) {
          if (index == 0) {
            return _DestinationCard(
              imagePath: 'assets/destination_paris.png',
              cityName: 'Paris',
              countryName: 'France',
              rating: 4.5,
              isFavorite: _favorites.contains('Paris'),
              onFavoriteTap: () => _toggleFavorite('Paris'),
              onCardTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                    const HotelListScreen(
                      country: 'France',
                      city: 'Paris',
                    ),
                    transitionsBuilder: (context, animation, secondaryAnimation,
                        child) {
                      return FadeTransition(opacity: animation, child: child);
                    },
                  ),
                );
              },
            );
          } else {
            return _DestinationCard(
              imagePath: 'assets/destination_bali.png',
              cityName: 'Bali',
              countryName: 'Indonesia',
              rating: 4.5,
              isFavorite: _favorites.contains('Bali'),
              onFavoriteTap: () => _toggleFavorite('Bali'),
              onCardTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                    const HotelListScreen(
                      country: 'Indonesia',
                      city: 'Bali',
                    ),
                    transitionsBuilder: (context, animation, secondaryAnimation,
                        child) {
                      return FadeTransition(opacity: animation, child: child);
                    },
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }

  Widget _buildGlassAppBar() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: ValueListenableBuilder<double>(
        valueListenable: _scrollOffset,
        builder: (context, value, _) {
          final t = (value / 100).clamp(0.0, 1.0);
          if (t <= 0) return const SizedBox.shrink();
          return ClipRect(
            child: BackdropFilter(filter: ImageFilter.blur(
              sigmaX: appBarGlassSigma(t),
              sigmaY: appBarGlassSigma(t),
            ),
              child: Container(
                height: MediaQuery
                    .of(context)
                    .padding
                    .top + 56,
                decoration: BoxDecoration(
                  color: appBarGlassColor.withOpacity(appBarGlassOpacity(t)),
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.black.withOpacity(0.05 * t),
                      width: 1,
                    ),
                  ),
                ),
                child: SafeArea(
                  child: Center(
                    child: Opacity(
                      opacity: t,
                      child: const Text(
                        'Home',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A1A1A),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomNav() {
    return ValueListenableBuilder<double>(
      valueListenable: _scrollOffset,
      builder: (context, value, _) {
        final t = (value / 120).clamp(0.0, 1.0);

        final dummyFlightData = FlightData(
          airlineName: 'Air Canada',
          flightDate: 'December 16th, 2022',
          departureTime: '07h05',
          departureAirport: 'YUL',
          arrivalTime: '20h05',
          arrivalAirport: 'NRT',
          flightDuration: '13h00',
          flightClass: 'Economy',
          gate: '8',
          terminal: '3',
          flightNumber: 'AC006',
          passengerName: 'Catherine Dion',
          passengerAge: 24,
          passengerGender: 'Female',
          seatNumber: '29A',
        );

        final iconColor = t > 0.3 ? Colors.white : const Color(0xFF5B9FFF);
        final inactiveIconColor = t > 0.3 ? Colors.white.withOpacity(0.6) : Colors.grey.shade400;
        final isGlassVisible = bottomGlassOpacity(t) > 0.25;

        return ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: bottomGlassSigma(t),
              sigmaY: bottomGlassSigma(t),
            ),
            child: BottomAppBar(
              shape: const CircularNotchedRectangle(),
              notchMargin: 10,
              elevation: 0,
              color: bottomGlassColor.withOpacity(bottomGlassOpacity(t)),
              child: SizedBox(
                height: 60,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _NavItem(
                      icon: Icons.flight_takeoff_rounded,
                      label: 'Flights',
                      isActive: _currentTab == 0,
                      activeColor: iconColor,
                      inactiveColor: inactiveIconColor,
                      onTap: () {
                        setState(() => _currentTab = 0);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const BookYourFlightScreen(),
                          ),
                        );
                      },
                    ),
                    _NavItem(
                      icon: Icons.confirmation_number_rounded,
                      label: 'Bookings',
                      isActive: _currentTab == 1,
                      activeColor: iconColor,
                      inactiveColor: inactiveIconColor,
                      onTap: () {
                        setState(() => _currentTab = 1);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SelectFlightScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 64),
                    _NavItem(
                      icon: Icons.notifications_rounded,
                      label: 'Alerts',
                      isActive: _currentTab == 2,
                      activeColor: iconColor,
                      inactiveColor: inactiveIconColor,
                      onTap: () {
                        setState(() => _currentTab = 2);
                        _showStyledNotification('No new notifications');
                      },
                    ),
                    _NavItem(
                      icon: Icons.person_rounded,
                      label: 'Pass',
                      isActive: _currentTab == 3,
                      activeColor: iconColor,
                      inactiveColor: inactiveIconColor,
                      onTap: () {
                        setState(() => _currentTab = 3);
                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            pageBuilder: (_, animation, __) => FadeTransition(
                              opacity: animation,
                              child: BoardingPassScreen(
                                flightData: dummyFlightData,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
  }
class _PremiumNotification extends StatefulWidget {
  final String message;
  final bool isSuccess;

  const _PremiumNotification({
    required this.message,
    required this.isSuccess,
  });

  @override
  State<_PremiumNotification> createState() => _PremiumNotificationState();
}

class _PremiumNotificationState extends State<_PremiumNotification>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -1.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 16,
      left: 20,
      right: 20,
      child: SlideTransition(
        position: _slideAnimation,
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: widget.isSuccess
                        ? [const Color(0xFF10B981), const Color(0xFF059669)]
                        : [const Color(0xFFEF4444), const Color(0xFFDC2626)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: (widget.isSuccess
                          ? const Color(0xFF10B981)
                          : const Color(0xFFEF4444))
                          .withOpacity(0.4),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.25),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        widget.isSuccess
                            ? Icons.check_circle_outline
                            : Icons.info_outline,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        widget.message,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class HotelListScreen extends StatefulWidget {
  final String country;
  final String city;

  const HotelListScreen({super.key, required this.country, required this.city});

  @override
  State<HotelListScreen> createState() => _HotelListScreenState();
}

class _HotelListScreenState extends State<HotelListScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollOffset = ValueNotifier(0.0);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      _scrollOffset.value = _scrollController.offset;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _scrollOffset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hotels = MockData.hotelsByCountry[widget.country] ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 56),
              child: ListView.separated(
                controller: _scrollController,
                padding: const EdgeInsets.all(20),
                itemCount: hotels.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final hotel = hotels[index];
                  return _HotelCard(
                    hotel: hotel,
                    onTap: () {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          pageBuilder: (context, animation,
                              secondaryAnimation) =>
                              HotelDetailScreen(hotel: hotel),
                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) {
                            return FadeTransition(
                                opacity: animation, child: child);
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
          _buildAppBar(),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: ValueListenableBuilder<double>(
        valueListenable: _scrollOffset,
        builder: (context, value, _) {
          final t = (value / 100).clamp(0.0, 1.0);
          final topInset = MediaQuery
              .of(context)
              .padding
              .top;

          return ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: appBarGlassSigma(t),
                sigmaY: appBarGlassSigma(t),
              ),
              child: Container(
                height: topInset + 56,
                padding: EdgeInsets.only(
                  top: topInset,
                  left: 16,
                  right: 16,
                ),
                color: appBarGlassColor.withOpacity(
                  appBarGlassOpacity(t),
                ),
                child: Row(
                  children: [
                    InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.8),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: Color(0xFF1A1A1A),
                          size: 20,
                        ),
                      ),
                    ),

                    Expanded(
                      child: Center(
                        child: Text(
                          'Hotels in ${widget.city}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A1A1A),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 40),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _HotelCard extends StatelessWidget {
  final Hotel hotel;
  final VoidCallback onTap;

  const _HotelCard({
    required this.hotel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                  child: Image.asset(
                    hotel.imagePath,
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: double.infinity,
                        height: 200,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFFE0E7FF), Color(0xFFC7D2FE)],
                          ),
                        ),
                        child: const Icon(Icons.hotel, size: 60, color: Colors.white),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.star, color: Color(0xFFFBBF24), size: 16),
                        const SizedBox(width: 4),
                        Text(
                          hotel.rating.toString(),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hotel.name,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1A1A1A),
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFF5B9FFF).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              size: 14,
                              color: Color(0xFF5B9FFF),
                            ),
                            SizedBox(width: 4),
                            Text(
                              'City Center',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF5B9FFF),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '\$${hotel.pricePerNight}',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF5B9FFF),
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        '/ night',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF718096),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CarRentalScreen extends StatefulWidget {
  const CarRentalScreen({super.key});

  @override
  State<CarRentalScreen> createState() => _CarRentalScreenState();
}

class _CarRentalScreenState extends State<CarRentalScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollOffset = ValueNotifier(0.0);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      _scrollOffset.value = _scrollController.offset;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _scrollOffset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cars = MockData.cars;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 56),
              child: ListView.separated(
                controller: _scrollController,
                padding: const EdgeInsets.all(20),
                itemCount: cars.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final car = cars[index];
                  return _CarCard(
                    car: car,
                    onTap: () {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          pageBuilder: (context, animation, secondaryAnimation) =>
                              CarDetailScreen(car: car),
                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) {
                            return FadeTransition(opacity: animation, child: child);
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
          _buildAppBar(),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: ValueListenableBuilder<double>(
        valueListenable: _scrollOffset,
        builder: (context, value, _) {
          final t = (value / 100).clamp(0.0, 1.0);
          return ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: appBarGlassSigma(t),
                sigmaY: appBarGlassSigma(t),
              ),
              child: Container(
                height: MediaQuery.of(context).padding.top + 56,
                decoration: BoxDecoration(
                  color: appBarGlassColor.withOpacity(appBarGlassOpacity(t)),
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.black.withOpacity(0.05 * t),
                      width: 1,
                    ),
                  ),
                ),
                child: SafeArea(
                  child: Row(
                    children: [
                      InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.arrow_back,
                            color: Color(0xFF1A1A1A),
                            size: 20,
                          ),
                        ),
                      ),
                      const Expanded(
                        child: Center(
                          child: Text(
                            'Rent a Car',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 56),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CarCard extends StatelessWidget {
  final Car car;
  final VoidCallback onTap;

  const _CarCard({
    required this.car,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 110,
              height: 90,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFE0E7FF), Color(0xFFC7D2FE)],
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.asset(
                  car.imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.directions_car,
                      size: 50,
                      color: Color(0xFF5B9FFF),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    car.model,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1A1A1A),
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF5B9FFF), Color(0xFF4A7FE8)],
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      car.type,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        '\$${car.pricePerDay}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF5B9FFF),
                        ),
                      ),
                      const Text(
                        ' / day',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF718096),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF5B9FFF).withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.arrow_forward_ios,
                color: Color(0xFF5B9FFF),
                size: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CarDetailScreen extends StatefulWidget {
  final Car car;

  const CarDetailScreen({super.key, required this.car});

  @override
  State<CarDetailScreen> createState() => _CarDetailScreenState();
}

class _CarDetailScreenState extends State<CarDetailScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollOffset = ValueNotifier(0.0);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      _scrollOffset.value = _scrollController.offset;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _scrollOffset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 56),
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Hero(
                      tag: 'car_${widget.car.model}',
                      child: Container(
                        width: double.infinity,
                        height: 280,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFE0E7FF), Color(0xFFC7D2FE)],
                          ),
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF5B9FFF).withOpacity(0.2),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: Image.asset(
                            widget.car.imagePath,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(
                                Icons.directions_car,
                                size: 120,
                                color: Color(0xFF5B9FFF),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    Text(
                      widget.car.model,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF1A1A1A),
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF5B9FFF), Color(0xFF4A7FE8)],
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        widget.car.type,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    const Text(
                      'Specifications',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildSpecCard(),
                    const SizedBox(height: 28),
                    _buildFeaturesCard(),
                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ),
          ),
          _buildAppBar(),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildSpecCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _SpecRow(icon: Icons.event_seat, label: 'Seats', value: '5 passengers'),
          SizedBox(height: 14),
          _SpecRow(icon: Icons.speed, label: 'Transmission', value: 'Automatic'),
          SizedBox(height: 14),
          _SpecRow(icon: Icons.ac_unit, label: 'Climate Control', value: 'Yes'),
          SizedBox(height: 14),
          _SpecRow(icon: Icons.luggage, label: 'Luggage', value: '3 large bags'),
        ],
      ),
    );
  }

  Widget _buildFeaturesCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF667eea), Color(0xFF764ba2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Premium Features',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          _buildFeatureItem(Icons.bluetooth, 'Bluetooth Connection'),
          _buildFeatureItem(Icons.gps_fixed, 'GPS Navigation'),
          _buildFeatureItem(Icons.usb, 'USB Charging'),
          _buildFeatureItem(Icons.radio, 'Premium Sound System'),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 20),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: ValueListenableBuilder<double>(
        valueListenable: _scrollOffset,
        builder: (context, value, _) {
          final t = (value / 100).clamp(0.0, 1.0);
          return ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: appBarGlassSigma(t),
                sigmaY: appBarGlassSigma(t),
              ),
              child: Container(
                height: MediaQuery.of(context).padding.top + 56,
                decoration: BoxDecoration(
                  color: appBarGlassColor.withOpacity(appBarGlassOpacity(t)),
                ),
                child: SafeArea(
                  child: Row(
                    children: [
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.8),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.arrow_back,
                              color: Color(0xFF1A1A1A),
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            widget.car.model,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1A1A1A),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      const SizedBox(width: 56),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Price per day',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF718096),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '\$${widget.car.pricePerDay}',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF5B9FFF),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 24),
            Expanded(
              child: _AnimatedGradientButton(
                text: 'Rent Now',
                onPressed: () {
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          CarBookingScreen(car: widget.car),
                      transitionsBuilder: (context, animation, secondaryAnimation, child) {
                        return FadeTransition(opacity: animation, child: child);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CarBookingScreen extends StatefulWidget {
  final Car car;

  const CarBookingScreen({super.key, required this.car});

  @override
  State<CarBookingScreen> createState() => _CarBookingScreenState();
}

class _CarBookingScreenState extends State<CarBookingScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollOffset = ValueNotifier(0.0);
  String selectedGender = 'Female';
  DateTime startDate = DateTime.now();
  DateTime endDate = DateTime.now().add(const Duration(days: 3));

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      _scrollOffset.value = _scrollController.offset;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _scrollOffset.dispose();
    super.dispose();
  }

  int get numberOfDays => endDate.difference(startDate).inDays;
  int get totalPrice => widget.car.pricePerDay * numberOfDays;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      extendBodyBehindAppBar: true,
      body: MediaQuery.removePadding(
        context: context,
        removeTop: true, // 🔥 УБИРАЕТ ЭТУ ЛИНИЮ
        child: Stack(
          children: [
            // ФОН ПОД STATUS BAR (обязательно)
            Container(
              height: MediaQuery.of(context).padding.top,
              color: const Color(0xFFF8F9FA),
            ),

            // КОНТЕНТ
            Padding(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 56,
              ),
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSelectedCarCard(),
                    const SizedBox(height: 16),
                    _buildRenterInfoCard(),
                    const SizedBox(height: 16),
                    _buildRentalPeriodCard(),
                    const SizedBox(height: 16),
                    _buildTotalPriceCard(),
                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ),

            // APP BAR
            _buildAppBar(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildSelectedCarCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Selected Car',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Container(
                width: 90,
                height: 70,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFE0E7FF), Color(0xFFC7D2FE)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.directions_car, color: Color(0xFF5B9FFF), size: 40),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.car.model,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.car.type,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF718096),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRenterInfoCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Renter Information',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 16),
          const _InfoRow(icon: Icons.person, label: 'Name', value: 'Catherine Dion'),
          const _InfoRow(icon: Icons.cake, label: 'Age', value: '24 years'),
          const SizedBox(height: 14),
          const Text(
            'Gender',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF4A5568),
            ),
          ),
          const SizedBox(height: 10),
          _GenderSelector(
            selected: selectedGender,
            onChanged: (value) {
              setState(() {
                selectedGender = value;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildRentalPeriodCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Rental Period',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 16),
          _InfoRow(
            icon: Icons.calendar_today,
            label: 'Start Date',
            value: '${startDate.day}/${startDate.month}/${startDate.year}',
          ),
          _InfoRow(
            icon: Icons.calendar_today,
            label: 'End Date',
            value: '${endDate.day}/${endDate.month}/${endDate.year}',
          ),
          _InfoRow(
            icon: Icons.date_range,
            label: 'Duration',
            value: '$numberOfDays days',
          ),
        ],
      ),
    );
  }

  Widget _buildTotalPriceCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF5B9FFF), Color(0xFF4A7FE8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5B9FFF).withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total Price',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.white70,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'All inclusive',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white60,
                ),
              ),
            ],
          ),
          Text(
            '\$$totalPrice',
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: ValueListenableBuilder<double>(
        valueListenable: _scrollOffset,
        builder: (context, value, _) {
          final t = (value / 100).clamp(0.0, 1.0);
          return ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: appBarGlassSigma(t),
                sigmaY: appBarGlassSigma(t),
              ),
              child: Container(
                height: MediaQuery.of(context).padding.top + 56,
                decoration: BoxDecoration(
                  color: appBarGlassColor.withOpacity(appBarGlassOpacity(t)),
                ),
                child: SafeArea(
                  child: Row(
                    children: [
                      IconButton(
                        icon: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.arrow_back,
                            color: Color(0xFF1A1A1A),
                            size: 20,
                          ),
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Expanded(
                        child: Center(
                          child: Text(
                            'Book Car',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 56),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: _AnimatedGradientButton(
          text: 'Confirm Booking',
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    const Icon(Icons.check_circle, color: Colors.white),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '${widget.car.model} booked for $numberOfDays days!',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
                backgroundColor: const Color(0xFF10B981),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                margin: const EdgeInsets.all(20),
              ),
            );
          },
        ),
      ),
    );
  }
}
class _SpecRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _SpecRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFF5B9FFF).withOpacity(0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: const Color(0xFF5B9FFF),
            size: 22,
          ),
        ),
        const SizedBox(width: 14),
        Text(
          '$label:',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF718096),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A1A),
            ),
          ),
        ),
      ],
    );
  }
}
class HotelDetailScreen extends StatefulWidget {
  final Hotel hotel;

  const HotelDetailScreen({super.key, required this.hotel});

  @override
  State<HotelDetailScreen> createState() => _HotelDetailScreenState();
}

class _HotelDetailScreenState extends State<HotelDetailScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollOffset = ValueNotifier(0.0);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      _scrollOffset.value = _scrollController.offset;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _scrollOffset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  _buildHeroImage(),
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.hotel.name,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF1A1A1A),
                            letterSpacing: 0.3,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFBBF24).withOpacity(0.15),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    color: Color(0xFFFBBF24),
                                    size: 20,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    widget.hotel.rating.toString(),
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF1A1A1A),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              '(1,234 reviews)',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF718096),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 28),
                        const Text(
                          'About',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1A1A1A),
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Experience luxury and comfort at its finest. This hotel offers world-class amenities, stunning views, and exceptional service. Perfect for both business and leisure travelers seeking an unforgettable stay.',
                          style: TextStyle(
                            fontSize: 15,
                            color: Color(0xFF4A5568),
                            height: 1.7,
                            letterSpacing: 0.2,
                          ),
                        ),
                        const SizedBox(height: 28),
                        const Text(
                          'Amenities',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1A1A1A),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: const [
                            _AmenityChip(icon: Icons.wifi, label: 'Free WiFi'),
                            _AmenityChip(icon: Icons.pool, label: 'Pool'),
                            _AmenityChip(icon: Icons.restaurant, label: 'Restaurant'),
                            _AmenityChip(icon: Icons.fitness_center, label: 'Fitness'),
                            _AmenityChip(icon: Icons.spa, label: 'Spa'),
                            _AmenityChip(icon: Icons.local_parking, label: 'Parking'),
                            _AmenityChip(icon: Icons.room_service, label: 'Room Service'),
                            _AmenityChip(icon: Icons.local_bar, label: 'Bar'),
                          ],
                        ),
                        const SizedBox(height: 120),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          _buildAppBar(),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildHeroImage() {
    return Stack(
      children: [
        Hero(
          tag: 'hotel_${widget.hotel.name}',
          child: Image.asset(
            widget.hotel.imagePath,
            width: double.infinity,
            height: 350,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 350,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                  ),
                ),
                child: const Icon(Icons.hotel, size: 100, color: Colors.white),
              );
            },
          ),
        ),
        Container(
          height: 350,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.black.withOpacity(0.5),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAppBar() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: ValueListenableBuilder<double>(
        valueListenable: _scrollOffset,
        builder: (context, value, _) {
          final t = (value / 200).clamp(0.0, 1.0);
          return ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: appBarGlassSigma(t),
                sigmaY: appBarGlassSigma(t),
              ),
              child: Container(
                height: MediaQuery.of(context).padding.top + 56,
                decoration: BoxDecoration(
                  color: appBarGlassColor.withOpacity(appBarGlassOpacity(t)),
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.black.withOpacity(0.05 * t),
                      width: 1,
                    ),
                  ),
                ),
                child: SafeArea(
                  child: Row(
                    children: [
                      IconButton(
                        icon: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(t > 0.3 ? 0.8 : 0.3),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.arrow_back,
                            color: Color(0xFF1A1A1A),
                            size: 20,
                          ),
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      Expanded(
                        child: Center(
                          child: Opacity(
                            opacity: t,
                            child: Text(
                              widget.hotel.name,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1A1A1A),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 56),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Price per night',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF718096),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '\$${widget.hotel.pricePerNight}',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF5B9FFF),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 24),
            Expanded(
              child: _AnimatedGradientButton(
                text: 'Book Now',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Row(
                        children: [
                          const Icon(Icons.check_circle, color: Colors.white),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Booked ${widget.hotel.name}!',
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                      backgroundColor: const Color(0xFF10B981),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      margin: const EdgeInsets.all(20),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedGradientButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;

  const _AnimatedGradientButton({
    required this.text,
    required this.onPressed,
  });

  @override
  State<_AnimatedGradientButton> createState() => _AnimatedGradientButtonState();
}

class _AnimatedGradientButtonState extends State<_AnimatedGradientButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return AnimatedScale(
          scale: _isPressed ? 0.95 : 1.0,
          duration: const Duration(milliseconds: 100),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: const [
                  Color(0xFF667eea),
                  Color(0xFF764ba2),
                  Color(0xFF667eea),
                ],stops: [
                0.0,
                _controller.value,
                1.0,
              ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF667eea).withOpacity(0.4),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  _isPressed = true;
                });
                Future.delayed(const Duration(milliseconds: 100), () {
                  setState(() {
                    _isPressed = false;
                  });
                  widget.onPressed();
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                foregroundColor: Colors.white,
                shadowColor: Colors.transparent,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: Text(
                widget.text,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _AmenityChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _AmenityChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF5B9FFF).withOpacity(0.15),
            const Color(0xFF4A7FE8).withOpacity(0.15),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF5B9FFF).withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 18,
            color: const Color(0xFF5B9FFF),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A1A),
            ),
          ),
        ],
      ),
    );
  }
}

class TrainRoutesScreen extends StatefulWidget {
  const TrainRoutesScreen({super.key});

  @override
  State<TrainRoutesScreen> createState() => _TrainRoutesScreenState();
}

class _TrainRoutesScreenState extends State<TrainRoutesScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollOffset = ValueNotifier(0.0);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      _scrollOffset.value = _scrollController.offset;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _scrollOffset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final trains = MockData.trains;
    final topPadding = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Positioned.fill(
            child: ListView.separated(
              controller: _scrollController,
              padding: EdgeInsets.only(
                top: topPadding + 72,
                left: 20,
                right: 20,
                bottom: 20,
              ),
              itemCount: trains.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final train = trains[index];
                return _TrainCard(
                  route: train,
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            TrainDetailScreen(route: train),
                        transitionsBuilder:
                            (context, animation, secondaryAnimation, child) {
                          return FadeTransition(opacity: animation, child: child);
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
          _buildAppBar(),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return ValueListenableBuilder<double>(
      valueListenable: _scrollOffset,
      builder: (context, value, _) {
        final t = (value / 100).clamp(0.0, 1.0);
        final topInset = MediaQuery.of(context).padding.top;

        return Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: appBarGlassSigma(t),
                sigmaY: appBarGlassSigma(t),
              ),
              child: Container(
                height: topInset + 56,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      appBarGlassColor.withOpacity(appBarGlassOpacity(t)),
                      appBarGlassColor.withOpacity(appBarGlassOpacity(t) * 0.95),
                    ],
                  ),
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.black.withOpacity(0.06 * t),
                      width: 0.5,
                    ),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.only(
                    top: topInset,
                    left: 8,
                    right: 8,
                  ),
                  child: Row(
                    children: [
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            margin: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.85),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.04),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.arrow_back_ios_new,
                              color: Color(0xFF1A1A1A),
                              size: 18,
                            ),
                          ),
                        ),
                      ),
                      const Expanded(
                        child: Center(
                          child: Text(
                            'Train Routes',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1A1A1A),
                              letterSpacing: -0.3,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 56),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _TrainCard extends StatelessWidget {
  final TrainRoute route;
  final VoidCallback onTap;

  const _TrainCard({
    required this.route,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    flex: 5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          route.from,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1A1A1A),
                            letterSpacing: -0.5,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          route.departureTime,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF718096),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF5B9FFF), Color(0xFF4A7FE8)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF5B9FFF).withOpacity(0.25),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          route.to,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1A1A1A),
                            letterSpacing: -0.5,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.right,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          route.arrivalTime,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF718096),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F9FA),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: const Color(0xFFE2E8F0),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF5B9FFF).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Icon(
                            Icons.flash_on,
                            size: 18,
                            color: Color(0xFF5B9FFF),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'High Speed',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF5B9FFF),
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 1,
                      height: 18,
                      color: const Color(0xFFE2E8F0),
                    ),
                    Text(
                      '\$${route.price}',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF5B9FFF),
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TrainDetailScreen extends StatefulWidget {
  final TrainRoute route;

  const TrainDetailScreen({super.key, required this.route});

  @override
  State<TrainDetailScreen> createState() => _TrainDetailScreenState();
}

class _TrainDetailScreenState extends State<TrainDetailScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollOffset = ValueNotifier(0.0);
  String selectedGender = 'Female';

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      _scrollOffset.value = _scrollController.offset;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _scrollOffset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        extendBodyBehindAppBar: true,
        body: Stack(
          children: [
            Positioned.fill(
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: EdgeInsets.only(
                  top: topPadding + 72,
                  left: 20,
                  right: 20,
                  bottom: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildRouteCard(),
                    const SizedBox(height: 20),
                    _buildPassengerInfoCard(),
                    const SizedBox(height: 20),
                    _buildTotalPriceCard(),
                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ),
            _buildAppBar(),
          ],
        ),
        bottomNavigationBar: _buildBottomBar(),
      ),
    );
  }

  Widget _buildRouteCard() {
    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF667eea), Color(0xFF764ba2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF667eea).withOpacity(0.35),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: const Color(0xFF764ba2).withOpacity(0.2),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.route.from,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.route.departureTime,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.22),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.arrow_forward,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      widget.route.to,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.right,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.route.arrivalTime,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.flash_on, color: Colors.white, size: 22),
                SizedBox(width: 10),
                Text(
                  'High Speed Train',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: -0.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPassengerInfoCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Passenger Information',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1A1A1A),
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 22),
          const _InfoRow(
            icon: Icons.person_outline,
            label: 'Name',
            value: 'Catherine Dion',
          ),
          const SizedBox(height: 4),
          const _InfoRow(
            icon: Icons.cake_outlined,
            label: 'Age',
            value: '24 years',
          ),
          const SizedBox(height: 24),
          const Text(
            'Gender',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF4A5568),
            ),
          ),
          const SizedBox(height: 14),
          _GenderSelector(
            selected: selectedGender,
            onChanged: (value) {
              setState(() {
                selectedGender = value;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTotalPriceCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF5B9FFF), Color(0xFF4A7FE8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5B9FFF).withOpacity(0.35),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total Price',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white70,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'One-way ticket',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Colors.white60,
                ),
              ),
            ],
          ),
          Text(
            '\$${widget.route.price}',
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: -1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return ValueListenableBuilder<double>(
      valueListenable: _scrollOffset,
      builder: (context, value, _) {
        final t = (value / 100).clamp(0.0, 1.0);
        final topInset = MediaQuery.of(context).padding.top;

        return Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: appBarGlassSigma(t),
                sigmaY: appBarGlassSigma(t),
              ),
              child: Container(
                height: topInset + 56,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      appBarGlassColor.withOpacity(appBarGlassOpacity(t)),
                      appBarGlassColor.withOpacity(appBarGlassOpacity(t) * 0.95),
                    ],
                  ),
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.black.withOpacity(0.06 * t),
                      width: 0.5,
                    ),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.only(
                    top: topInset,
                    left: 8,
                    right: 8,
                  ),
                  child: Row(
                    children: [
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            margin: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.85),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.04),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.arrow_back_ios_new,
                              color: Color(0xFF1A1A1A),
                              size: 18,
                            ),
                          ),
                        ),
                      ),
                      const Expanded(
                        child: Center(
                          child: Text(
                            'Book Train',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1A1A1A),
                              letterSpacing: -0.3,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 56),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: _AnimatedGradientButton(
          text: 'Confirm Booking',
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    const Icon(Icons.check_circle, color: Colors.white),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Train booked from ${widget.route.from} to ${widget.route.to}!',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
                backgroundColor: const Color(0xFF10B981),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                margin: const EdgeInsets.all(20),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _GenderSelector extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;

  const _GenderSelector({
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _GenderOption(
            icon: Icons.male,
            label: 'Male',
            isSelected: selected == 'Male',
            onTap: () => onChanged('Male'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _GenderOption(
            icon: Icons.female,
            label: 'Female',
            isSelected: selected == 'Female',
            onTap: () => onChanged('Female'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _GenderOption(
            icon: Icons.people,
            label: 'Other',
            isSelected: selected == 'Other',
            onTap: () => onChanged('Other'),
          ),
        ),
      ],
    );
  }
}

class _GenderOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _GenderOption({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            gradient: isSelected
                ? const LinearGradient(
              colors: [Color(0xFF5B9FFF), Color(0xFF4A7FE8)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )
                : null,
            color: isSelected ? null : const Color(0xFFF8F9FA),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected
                  ? Colors.transparent
                  : const Color(0xFFE2E8F0),
              width: 1.5,
            ),
            boxShadow: isSelected
                ? [
              BoxShadow(
                color: const Color(0xFF5B9FFF).withOpacity(0.3),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ]
                : null,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: isSelected
                    ? Colors.white
                    : const Color(0xFF718096),
                size: 32,
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: isSelected
                      ? Colors.white
                      : const Color(0xFF718096),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF5B9FFF).withOpacity(0.12),
                  const Color(0xFF4A7FE8).withOpacity(0.12),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF5B9FFF),
              size: 22,
            ),
          ),
          const SizedBox(width: 16),
          Text(
            '$label:',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF718096),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({super.key});

  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollOffset = ValueNotifier(0.0);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      _scrollOffset.value = _scrollController.offset;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _scrollOffset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bookings = MockData.myBookings;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 56),
              child: bookings.isEmpty
                  ? _buildEmptyState()
                  : ListView.separated(
                controller: _scrollController,
                padding: const EdgeInsets.all(20),
                itemCount: bookings.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  return _BookingCard(booking: bookings[index]);
                },
              ),
            ),
          ),
          _buildAppBar(),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF5B9FFF).withOpacity(0.15),
                  const Color(0xFF4A7FE8).withOpacity(0.15),
                ],
              ),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.card_travel,
              size: 70,
              color: Color(0xFF5B9FFF),
            ),
          ),
          const SizedBox(height: 28),
          const Text(
            'No bookings yet',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 12),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              'Start exploring and make your first booking to see them here!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: Color(0xFF718096),
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: ValueListenableBuilder<double>(
        valueListenable: _scrollOffset,
        builder: (context, value, _) {
          final t = (value / 100).clamp(0.0, 1.0);
          return ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: appBarGlassSigma(t),
                sigmaY: appBarGlassSigma(t),
              ),
              child: Container(
                height: MediaQuery.of(context).padding.top + 56,
                decoration: BoxDecoration(
                  color: appBarGlassColor.withOpacity(appBarGlassOpacity(t)),
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.black.withOpacity(0.05 * t),
                      width: 1,
                    ),
                  ),
                ),
                child: SafeArea(
                  top: true,      // ✅ нужен (статусбар / Dynamic Island)
                  bottom: false,  // ❌ не нужен
                  child: Row(
                    children: [
                      IconButton(
                        icon: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.arrow_back,
                            color: Color(0xFF1A1A1A),
                            size: 20,
                          ),
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Expanded(
                        child: Center(
                          child: Text(
                            'My Bookings',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 56),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  final Booking booking;

  const _BookingCard({required this.booking});

  IconData _getIcon() {
    switch (booking.type) {
      case 'flight':
        return Icons.flight_takeoff;
      case 'hotel':
        return Icons.hotel;
      case 'car':
        return Icons.directions_car;
      case 'train':
        return Icons.train;
      default:
        return Icons.card_travel;
    }
  }

  LinearGradient _getGradient() {
    switch (booking.type) {
      case 'flight':
        return const LinearGradient(
          colors: [Color(0xFF667eea), Color(0xFF764ba2)],
        );
      case 'hotel':
        return const LinearGradient(
          colors: [Color(0xFFf093fb), Color(0xFFf5576c)],
        );
      case 'car':
        return const LinearGradient(
          colors: [Color(0xFF4facfe), Color(0xFF00f2fe)],
        );
      case 'train':
        return const LinearGradient(
          colors: [Color(0xFFfa709a), Color(0xFFfee140)],
        );
      default:
        return const LinearGradient(
          colors: [Color(0xFF5B9FFF), Color(0xFF4A7FE8)],
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              gradient: _getGradient(),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              _getIcon(),
              color: Colors.white,
              size: 30,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  booking.title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  booking.details,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF718096),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.calendar_today, size: 14, color: Color(0xFF5B9FFF)),
                    const SizedBox(width: 6),
                    Text(
                      booking.date,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF718096),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Text(
            '\$${booking.price}',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: Color(0xFF5B9FFF),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Gradient gradient;
  final VoidCallback? onTap;

  const _CategoryButton({
    required this.icon,
    required this.label,
    required this.gradient,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              gradient: gradient,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: gradient.colors.first.withOpacity(0.3),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 32,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Color(0xFF2D3748),
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _DestinationCard extends StatelessWidget {
  final String imagePath;
  final String cityName;
  final String countryName;
  final double rating;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback onCardTap;

  const _DestinationCard({
    required this.imagePath,
    required this.cityName,
    required this.countryName,
    required this.rating,
    required this.isFavorite,
    required this.onFavoriteTap,
    required this.onCardTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onCardTap,
      child: Container(
        width: 200,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                  child: Image.asset(
                    imagePath,
                    width: 160,
                    height: 120,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 200,
                        height: 140,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFFE0E7FF), Color(0xFFC7D2FE)],
                          ),
                        ),
                        child: const Icon(
                          Icons.image_not_supported,
                          color: Colors.white,
                          size: 50,
                        ),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: 14,
                  right: 14,
                  child: GestureDetector(
                    onTap: onFavoriteTap,
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.red : const Color(0xFF5B9FFF),
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF5B9FFF), Color(0xFF4A7FE8)],
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.location_on,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          cityName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1A1A1A),
                            letterSpacing: 0.2,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    countryName,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF718096),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Color(0xFFFBBF24), size: 18),
                      const SizedBox(width: 6),
                      Text(
                        rating.toString(),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A1A1A),
                        ),
                      ),
                      const Text(
                        ' / 5.0',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF718096),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final Color activeColor;
  final Color inactiveColor;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.activeColor,
    required this.inactiveColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive ? activeColor : inactiveColor;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 56,
        height: 64,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 24,
              color: color,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.clip,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                height: 1.0,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
  class CountryListScreen extends StatefulWidget {
  const CountryListScreen({super.key});

  @override
  State<CountryListScreen> createState() => _CountryListScreenState();
  }

  class _CountryListScreenState extends State<CountryListScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollOffset = ValueNotifier(0.0);

  @override
  void initState() {
  super.initState();
  _scrollController.addListener(() {
  _scrollOffset.value = _scrollController.offset;
  });
  }

  @override
  void dispose() {
  _scrollController.dispose();
  _scrollOffset.dispose();
  super.dispose();
  }

  @override
  Widget build(BuildContext context) {
  final countries = MockData.hotelsByCountry.keys.toList();

  return Scaffold(
  backgroundColor: const Color(0xFFF8F9FA),
  extendBodyBehindAppBar: true,
  body: Stack(
  children: [
  SafeArea(
  child: Padding(
  padding: const EdgeInsets.only(top: 56),
  child: ListView.separated(
  controller: _scrollController,
  padding: const EdgeInsets.all(20),
  itemCount: countries.length,
  separatorBuilder: (_, __) => const SizedBox(height: 14),
  itemBuilder: (context, index) {
  final country = countries[index];
  final flag = MockData.countryFlags[country] ?? '🌍';
  final city = MockData.countryCities[country] ?? country;

  return _CountryCard(
  country: country,
  city: city,
  flag: flag,
  onTap: () {
  Navigator.push(
  context,
  PageRouteBuilder(
  pageBuilder: (context, animation, secondaryAnimation) =>
  HotelListScreen(
  country: country,
  city: city,
  ),
  transitionsBuilder:
  (context, animation, secondaryAnimation, child) {
  return FadeTransition(opacity: animation, child: child);
  },
  ),
  );
  },
  );
  },
  ),
  ),
  ),
  _buildAppBar(),
  ],
  ),
  );
  }

  Widget _buildAppBar() {
  return Positioned(
  top: 0,
  left: 0,
  right: 0,
  child: ValueListenableBuilder<double>(
  valueListenable: _scrollOffset,
  builder: (context, value, _) {
  final t = (value / 100).clamp(0.0, 1.0);
  return ClipRect(
  child: BackdropFilter(
  filter: ImageFilter.blur(
  sigmaX: appBarGlassSigma(t),
  sigmaY: appBarGlassSigma(t),
  ),
  child: Container(
  height: MediaQuery.of(context).padding.top + 56,
  decoration: BoxDecoration(
  color: appBarGlassColor.withOpacity(appBarGlassOpacity(t)),
  border: Border(
  bottom: BorderSide(
  color: Colors.black.withOpacity(0.05 * t),
  width: 1,
  ),
  ),
  ),
  child: SafeArea(
  child: Row(
  children: [
    Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => Navigator.pop(context),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.8),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.arrow_back,
            color: Color(0xFF1A1A1A),
            size: 20,
          ),
        ),
      ),
    ),
  const Expanded(
  child: Center(
  child: Text(
  'Select Country',
  style: TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.w700,
  color: Color(0xFF1A1A1A),
  ),
  ),
  ),
  ),
  const SizedBox(width: 56),
  ],
  ),
  ),
  ),
  ),
  );
  },
  ),
  );
  }
  }

  class _CountryCard extends StatelessWidget {
  final String country;
  final String city;
  final String flag;
  final VoidCallback onTap;

  const _CountryCard({
  required this.country,
  required this.city,
  required this.flag,
  required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
  return InkWell(
  onTap: onTap,
  borderRadius: BorderRadius.circular(18),
  child: Container(
  padding: const EdgeInsets.all(18),
  decoration: BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(18),
  boxShadow: [
  BoxShadow(
  color: Colors.black.withOpacity(0.06),
  blurRadius: 12,
  offset: const Offset(0, 4),
  ),
  ],
  ),
  child: Row(
  children: [
  Container(
  width: 56,
  height: 56,
  decoration: BoxDecoration(
  gradient: LinearGradient(
  colors: [
  const Color(0xFF5B9FFF).withOpacity(0.15),
  const Color(0xFF4A7FE8).withOpacity(0.15),
  ],
  ),
  borderRadius: BorderRadius.circular(14),
  ),
  child: Center(
  child: Text(
  flag,
  style: const TextStyle(fontSize: 32),
  ),
  ),
  ),
  const SizedBox(width: 16),
  Expanded(
  child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
  Text(
  country,
  style: const TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.w800,
  color: Color(0xFF1A1A1A),
  letterSpacing: 0.2,
  ),
  ),
  const SizedBox(height: 4),
  Text(
  city,
  style: const TextStyle(
  fontSize: 14,
  fontWeight: FontWeight.w600,
  color: Color(0xFF718096),
  ),
  ),
  ],
  ),
  ),
  Container(
  padding: const EdgeInsets.all(10),
  decoration: BoxDecoration(
  color: const Color(0xFF5B9FFF).withOpacity(0.1),
  borderRadius: BorderRadius.circular(12),
  ),
  child: const Icon(
  Icons.arrow_forward_ios,
  color: Color(0xFF5B9FFF),
  size: 18,
  ),
  ),
  ],
  ),
  ),
  );
  }
  }
