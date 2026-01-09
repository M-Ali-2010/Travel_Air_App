import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'passenger_info_screen.dart';

class Flight {
  final String departureTime;
  final String arrivalTime;
  final String duration;
  final String airline;
  final double basePrice;
  final String? layover;

  Flight({
    required this.departureTime,
    required this.arrivalTime,
    required this.duration,
    required this.airline,
    required this.basePrice,
    this.layover,
  });
}

class SelectFlightScreen extends StatefulWidget {
  const SelectFlightScreen({super.key});

  @override
  State<SelectFlightScreen> createState() => _SelectFlightScreenState();
}

class _SelectFlightScreenState extends State<SelectFlightScreen> {
  DateTime selectedDate = DateTime(2022, 12, 16);
  int passengers = 1;
  String selectedClass = 'Economy';
  int? selectedFlightIndex;

  final List<Flight> flights = [
    Flight(
      departureTime: '7:05 AM',
      arrivalTime: '8:05 PM',
      duration: '13h 00m',
      airline: 'Air Canada',
      basePrice: 1400,
    ),
    Flight(
      departureTime: '9:05 AM',
      arrivalTime: '4:55 PM',
      duration: '18h 55m',
      airline: 'Scoot',
      basePrice: 1300,
      layover: '1 layover · YYZ (3h 55m)',
    ),
    Flight(
      departureTime: '10:00 AM',
      arrivalTime: '11:00 PM',
      duration: '13h 00m',
      airline: 'Air Canada',
      basePrice: 1400,
    ),
  ];

  double calculatePrice(double basePrice) {
    double multiplier = 1.0;
    if (selectedClass == 'Business') multiplier = 1.5;
    if (selectedClass == 'First') multiplier = 2.0;
    return basePrice * multiplier * passengers;
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2022),
      lastDate: DateTime(2026),
    );
    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  /// ✅ FIXED PASSENGERS SHEET (NO JUMP)
  void _pickPassengers() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: false,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return MediaQuery.removePadding(
          context: context,
          removeBottom: true,
          child: Container(
            height: 260,
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              children: [
                const Text(
                  'Passengers',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline, size: 32),
                      onPressed: passengers > 1
                          ? () => setState(() => passengers--)
                          : null,
                    ),
                    const SizedBox(width: 24),
                    Text(
                      '$passengers',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 24),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline, size: 32),
                      onPressed: () => setState(() => passengers++),
                    ),
                  ],
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5BA3F5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text('Done'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// ✅ FIXED CLASS SHEET (NO JUMP, NO BLUR SHIFT)
  void _pickClass() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: false,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return MediaQuery.removePadding(
          context: context,
          removeBottom: true,
          child: Container(
            height: 220,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              children: ['Economy', 'Business', 'First'].map((c) {
                return ListTile(
                  title: Text(c),
                  trailing: selectedClass == c
                      ? const Icon(Icons.check, color: Color(0xFF5BA3F5))
                      : null,
                  onTap: () {
                    setState(() => selectedClass = c);
                    Navigator.pop(context);
                  },
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/select_flight_bg_full.png',
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Spacer(),
                      const Text(
                        'Select Your Flight',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                      ),
                      const Spacer(),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),
                const SizedBox(height: 160),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: _pill(
                              Icons.calendar_today_outlined,
                              DateFormat('MMM d, yyyy').format(selectedDate),
                              _pickDate,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _pill(
                              Icons.person_outline,
                              '$passengers passenger${passengers > 1 ? 's' : ''}',
                              _pickPassengers,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      GestureDetector(
                        onTap: _pickClass,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF81C6ED), Color(0xFF346AD2)],
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Center(
                            child: Text(
                              selectedClass,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: flights.length,
                    itemBuilder: (_, i) {
                      final f = flights[i];
                      final selected = selectedFlightIndex == i;

                      return GestureDetector(
                        onTap: () {
                          setState(() => selectedFlightIndex = i);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const PassengerInfoScreen(),
                            ),
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.95),
                            borderRadius: BorderRadius.circular(20),
                            border: selected
                                ? Border.all(color: const Color(0xFF5BA3F5), width: 2)
                                : null,
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      f.departureTime,
                                      style: const TextStyle(
                                          fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  const Icon(Icons.flight, size: 20),
                                  Expanded(
                                    child: Text(
                                      f.arrivalTime,
                                      textAlign: TextAlign.end,
                                      style: const TextStyle(
                                          fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              ),
                              if (f.layover != null) ...[
                                const SizedBox(height: 6),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    f.layover!,
                                    style: const TextStyle(fontSize: 11, color: Colors.black54),
                                  ),
                                ),
                              ],
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(f.airline,
                                      style: const TextStyle(fontWeight: FontWeight.w600)),
                                  Text(
                                    '\$${calculatePrice(f.basePrice).toStringAsFixed(0)}',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold, fontSize: 16),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _pill(IconData icon, String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                text,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }
}