import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'select_flight_screen.dart';

class BookYourFlightScreen extends StatefulWidget {
  const BookYourFlightScreen({super.key});

  @override
  State<BookYourFlightScreen> createState() => _BookYourFlightScreenState();
}

class _BookYourFlightScreenState extends State<BookYourFlightScreen> {
  String tripType = 'Round Trip';
  int passengers = 1;

  DateTime departureDate = DateTime(2022, 12, 16);
  DateTime returnDate = DateTime(2023, 1, 6);

  final locationController = TextEditingController(text: 'Montreal, Canada');
  final destinationController = TextEditingController(text: 'Tokyo, Japan');

  Future<void> _pickDate(bool isDeparture) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isDeparture ? departureDate : returnDate,
      firstDate: DateTime(2022),
      lastDate: DateTime(2026),
    );
    if (picked != null) {
      setState(() {
        isDeparture ? departureDate = picked : returnDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/book_flight_bg_full.png',
              fit: BoxFit.cover,
            ),
          ),
          Column(
            children: [
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Spacer(),
                      const Text(
                        'Book Your Flight',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.95),
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _tripButton('Round Trip', Icons.sync),
                        const SizedBox(width: 8),
                        _tripButton('Multi City', Icons.multiple_stop),
                        const SizedBox(width: 8),
                        _tripButton('One way', Icons.arrow_forward),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _label('Location'),
                    const SizedBox(height: 8),
                    _field(locationController),
                    const SizedBox(height: 16),
                    _label('Destination'),
                    const SizedBox(height: 8),
                    _field(destinationController),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _label('Departure'),
                              const SizedBox(height: 8),
                              _dateField(
                                DateFormat('MMM d, yyyy').format(departureDate).replaceAll(' ', ' ').replaceFirst(',', 'th,'),
                                    () => _pickDate(true),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _label('Return'),
                              const SizedBox(height: 8),
                              _dateField(
                                DateFormat('MMM d, yyyy').format(returnDate).replaceAll(' ', ' ').replaceFirst(',', 'th,'),
                                    () => _pickDate(false),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _label('Passenger'),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        color: const Color(0xFFCFDEF3),
                      ),
                      child: Row(
                        children: [
                          // MINUS
                          GestureDetector(
                            onTap: passengers > 1
                                ? () => setState(() => passengers--)
                                : null,
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: passengers > 1
                                    ? const Color(0xFF5BA8F5)
                                    : Colors.grey.shade400,
                              ),
                              child: const Icon(
                                Icons.remove,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),

                          const Spacer(),

                          // COUNT
                          Text(
                            '$passengers passenger${passengers > 1 ? 's' : ''}',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF4A5568),
                            ),
                          ),

                          const Spacer(),

                          // PLUS
                          GestureDetector(
                            onTap: () => setState(() => passengers++),
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFF5BA8F5),
                              ),
                              child: const Icon(
                                Icons.add,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const SelectFlightScreen()),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 14),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF6DB5F5), Color(0xFF4A9FED)],
                            ),
                            borderRadius: BorderRadius.circular(28),
                          ),
                          child: const Text(
                            'SEARCH FLIGHTS',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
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

  Widget _tripButton(String title, IconData icon) {
    final active = tripType == title;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => tripType = title),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          decoration: BoxDecoration(
            color: active ? const Color(0xFF5BA8F5) : Colors.transparent,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: const Color(0xFF5BA8F5),
              width: 1.5,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: active ? Colors.white : const Color(0xFF5BA8F5),
                ),
                child: Icon(
                  icon,
                  size: 14,
                  color: active ? const Color(0xFF5BA8F5) : Colors.white,
                ),
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  title,
                  style: TextStyle(
                    color: active ? Colors.white : const Color(0xFF5BA8F5),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.visible,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String text) => Text(
    text,
    style: const TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 14,
    ),
  );

  Widget _field(TextEditingController controller) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(18),
      color: const Color(0xFFCFDEF3),
    ),
    child: TextField(
      controller: controller,
      style: const TextStyle(fontSize: 14, color: Color(0xFF4A5568)),
      decoration: const InputDecoration(
        border: InputBorder.none,
        contentPadding: EdgeInsets.symmetric(vertical: 10),
      ),
    ),
  );

  Widget _dateField(String text, VoidCallback? onTap) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: const Color(0xFFCFDEF3),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 14, color: Color(0xFF4A5568)),
      ),
    ),
  );
}