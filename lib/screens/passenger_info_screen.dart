// screens/passenger_info_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import '../models/flight_data.dart';
import 'boarding_pass_screen.dart';

class PassengerInfoScreen extends StatefulWidget {
  const PassengerInfoScreen({Key? key}) : super(key: key);

  @override
  State<PassengerInfoScreen> createState() => _PassengerInfoScreenState();
}

class _PassengerInfoScreenState extends State<PassengerInfoScreen> with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final TextEditingController _airlineController = TextEditingController();
  final TextEditingController _flightDateController = TextEditingController();
  final TextEditingController _departureTimeController = TextEditingController();
  final TextEditingController _departureAirportController = TextEditingController();
  final TextEditingController _arrivalTimeController = TextEditingController();
  final TextEditingController _arrivalAirportController = TextEditingController();
  final TextEditingController _flightDurationController = TextEditingController();
  final TextEditingController _gateController = TextEditingController();
  final TextEditingController _terminalController = TextEditingController();
  final TextEditingController _flightNumberController = TextEditingController();
  final TextEditingController _passengerNameController = TextEditingController();
  final TextEditingController _passengerAgeController = TextEditingController();
  final TextEditingController _seatNumberController = TextEditingController();

  final FocusNode _airlineFocus = FocusNode();
  final FocusNode _flightDateFocus = FocusNode();
  final FocusNode _departureTimeFocus = FocusNode();
  final FocusNode _departureAirportFocus = FocusNode();
  final FocusNode _arrivalTimeFocus = FocusNode();
  final FocusNode _arrivalAirportFocus = FocusNode();
  final FocusNode _gateFocus = FocusNode();
  final FocusNode _terminalFocus = FocusNode();
  final FocusNode _flightNumberFocus = FocusNode();
  final FocusNode _passengerNameFocus = FocusNode();
  final FocusNode _passengerAgeFocus = FocusNode();
  final FocusNode _seatNumberFocus = FocusNode();

  String? _flightClass;
  String? _passengerGender;

  DateTime _selectedDate = DateTime.now();

  bool _isGenerating = false;

  final List<String> _commonAirports = [
    'YUL', 'NRT', 'JFK', 'LAX', 'LHR', 'CDG', 'FRA', 'AMS', 'DXB', 'HND',
    'PEK', 'SYD', 'YYZ', 'ORD', 'ATL', 'SFO', 'MIA', 'BOS', 'SEA', 'DFW'
  ];

  final List<String> _commonAirlines = [
    'Aviaseels', 'Delta', 'United', 'American Airlines', 'Air Canada', 'British Airways',
    'Lufthansa', 'Emirates', 'Qantas', 'Singapore Airlines'
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));
    _animationController.forward();

    // Set initial values
    _airlineController.text = 'Aviaseels';
    _flightDateController.text = _getOrdinalDate(DateTime(2022, 12, 16));
    _selectedDate = DateTime(2022, 12, 16);
    _departureTimeController.text = '07h05';
    _departureAirportController.text = 'YUL';
    _arrivalTimeController.text = '20h05';
    _arrivalAirportController.text = 'NRT';
    _flightDurationController.text = '13h00';
    _gateController.text = '8';
    _terminalController.text = '';
    _flightNumberController.text = '';
    _passengerNameController.text = 'Catherine Dion';
    _passengerAgeController.text = '24';
    _seatNumberController.text = '29A';
    _flightClass = 'Economy';
    _passengerGender = 'Female';
  }

  @override
  void dispose() {
    _animationController.dispose();
    _airlineController.dispose();
    _flightDateController.dispose();
    _departureTimeController.dispose();
    _departureAirportController.dispose();
    _arrivalTimeController.dispose();
    _arrivalAirportController.dispose();
    _flightDurationController.dispose();
    _gateController.dispose();
    _terminalController.dispose();
    _flightNumberController.dispose();
    _passengerNameController.dispose();
    _passengerAgeController.dispose();
    _seatNumberController.dispose();
    _airlineFocus.dispose();
    _flightDateFocus.dispose();
    _departureTimeFocus.dispose();
    _departureAirportFocus.dispose();
    _arrivalTimeFocus.dispose();
    _arrivalAirportFocus.dispose();
    _gateFocus.dispose();
    _terminalFocus.dispose();
    _flightNumberFocus.dispose();
    _passengerNameFocus.dispose();
    _passengerAgeFocus.dispose();
    _seatNumberFocus.dispose();
    super.dispose();
  }

  String _getOrdinalDate(DateTime date) {
    int day = date.day;
    String suffix = 'th';
    if (day % 10 == 1 && day != 11) suffix = 'st';
    else if (day % 10 == 2 && day != 12) suffix = 'nd';
    else if (day % 10 == 3 && day != 13) suffix = 'rd';
    return '${DateFormat('MMMM').format(date)} ${day}${suffix}, ${DateFormat('y').format(date)}';
  }

  Future<void> _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _flightDateController.text = _getOrdinalDate(picked);
      });
    }
  }

  Future<void> _pickTime(bool isDeparture) async {
    String currentText = isDeparture ? _departureTimeController.text : _arrivalTimeController.text;
    List<String> parts = currentText.replaceAll('h', ':').split(':');
    TimeOfDay initialTime = TimeOfDay(
      hour: int.parse(parts[0]),
      minute: int.parse(parts[1]),
    );
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
      initialEntryMode: TimePickerEntryMode.dial,
    );
    if (picked != null) {
      String formatted = '${picked.hour.toString().padLeft(2, '0')}h${picked.minute.toString().padLeft(2, '0')}';
      if (isDeparture) {
        _departureTimeController.text = formatted;
      } else {
        _arrivalTimeController.text = formatted;
      }
      _calculateDuration();
    }
  }

  void _calculateDuration() {
    if (_departureTimeController.text.isNotEmpty && _arrivalTimeController.text.isNotEmpty) {
      String depStr = _departureTimeController.text.replaceAll('h', ':');
      String arrStr = _arrivalTimeController.text.replaceAll('h', ':');
      DateTime depDt = DateFormat('HH:mm').parse(depStr);
      DateTime arrDt = DateFormat('HH:mm').parse(arrStr);
      if (arrDt.isBefore(depDt)) {
        arrDt = arrDt.add(const Duration(days: 1));
      }
      Duration dur = arrDt.difference(depDt);
      int hours = dur.inHours;
      int mins = dur.inMinutes % 60;
      _flightDurationController.text = '${hours.toString().padLeft(2, '0')}h${mins.toString().padLeft(2, '0')}';
    }
  }

  Future<void> _generateBoardingPass() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isGenerating = true;
      });

      HapticFeedback.mediumImpact();

      await Future.delayed(const Duration(milliseconds: 600));

      final flightData = FlightData(
        airlineName: _airlineController.text.trim(),
        flightDate: _flightDateController.text.trim(),
        departureTime: _departureTimeController.text.trim(),
        departureAirport: _departureAirportController.text.trim().toUpperCase(),
        arrivalTime: _arrivalTimeController.text.trim(),
        arrivalAirport: _arrivalAirportController.text.trim().toUpperCase(),
        flightDuration: _flightDurationController.text.trim(),
        flightClass: _flightClass ?? 'Economy',
        gate: _gateController.text.trim(),
        terminal: _terminalController.text.trim(),
        flightNumber: _flightNumberController.text.trim().toUpperCase(),
        passengerName: _passengerNameController.text.trim(),
        passengerAge: int.parse(_passengerAgeController.text.trim()),
        passengerGender: _passengerGender ?? 'Female',
        seatNumber: _seatNumberController.text.trim().toUpperCase(),
      );

      setState(() {
        _isGenerating = false;
      });

      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              BoardingPassScreen(flightData: flightData),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;
            const curve = Curves.easeInOutCubic;
            var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
            var offsetAnimation = animation.drive(tween);
            return SlideTransition(
              position: offsetAnimation,
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 400),
        ),
      );
    } else {
      HapticFeedback.lightImpact();
    }
  }

  Widget _buildPremiumTextField({
    required String label,
    required TextEditingController controller,
    FocusNode? focusNode,
    FocusNode? nextFocus,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    String? hint,
    IconData? prefixIcon,
    int maxLines = 1,
    List<TextInputFormatter>? inputFormatters,
    bool readOnly = false,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13.0,
                fontWeight: FontWeight.w600,
                color: Colors.black.withOpacity(0.7),
                letterSpacing: 0.2,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.0),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 12.0,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: TextFormField(
              controller: controller,
              focusNode: focusNode,
              keyboardType: keyboardType,
              maxLines: maxLines,
              inputFormatters: inputFormatters,
              textCapitalization: TextCapitalization.words,
              style: const TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.w500,
                color: Colors.black,
                height: 1.4,
              ),
              validator: validator ?? (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Required field';
                }
                return null;
              },
              onFieldSubmitted: (_) {
                if (nextFocus != null) {
                  FocusScope.of(context).requestFocus(nextFocus);
                } else {
                  FocusScope.of(context).unfocus();
                }
              },
              readOnly: readOnly,
              onTap: onTap,
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                  color: Colors.black.withOpacity(0.3),
                ),
                prefixIcon: prefixIcon != null
                    ? Icon(
                  prefixIcon,
                  color: const Color(0xFF007AFF),
                  size: 22.0,
                )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.0),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.0),
                  borderSide: BorderSide(
                    color: Colors.grey.withOpacity(0.1),
                    width: 1.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.0),
                  borderSide: const BorderSide(
                    color: Color(0xFF007AFF),
                    width: 2.0,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.0),
                  borderSide: const BorderSide(
                    color: Color(0xFFFF3B30),
                    width: 1.5,
                  ),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.0),
                  borderSide: const BorderSide(
                    color: Color(0xFFFF3B30),
                    width: 2.0,
                  ),
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: prefixIcon != null ? 16.0 : 20.0,
                  vertical: 18.0,
                ),
                errorStyle: const TextStyle(
                  fontSize: 12.0,
                  fontWeight: FontWeight.w500,
                  height: 1.3,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumAutocomplete({
    required String label,
    required TextEditingController controller,
    required FocusNode focusNode,
    required List<String> options,
    FocusNode? nextFocus,
    IconData? prefixIcon,
    List<TextInputFormatter>? inputFormatters,
    String? hint,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13.0,
                fontWeight: FontWeight.w600,
                color: Colors.black.withOpacity(0.7),
                letterSpacing: 0.2,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.0),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 12.0,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Autocomplete<String>(
              optionsViewBuilder: (context, onSelected, options) {
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: options.length,
                  itemBuilder: (context, index) {
                    final option = options.elementAt(index);
                    return ListTile(
                      title: Text(option),
                      onTap: () => onSelected(option),
                    );
                  },
                );
              },
              fieldViewBuilder: (context, textEditingController, focusNode, onFieldSubmitted) {
                textEditingController.text = controller.text;
                textEditingController.addListener(() {
                  controller.text = textEditingController.text;
                  if (inputFormatters != null) {
                    // Apply formatters if any
                    var value = textEditingController.text;
                    for (var formatter in inputFormatters) {
                      var formatted = formatter.formatEditUpdate(
                        TextEditingValue(text: value),
                        TextEditingValue(text: value),
                      );
                      value = formatted.text;
                    }
                    if (value != textEditingController.text) {
                      textEditingController.text = value;
                    }
                  }
                });
                return TextFormField(
                  controller: textEditingController,
                  focusNode: focusNode,
                  inputFormatters: inputFormatters,
                  style: const TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                    height: 1.4,
                  ),
                  onFieldSubmitted: (value) => onFieldSubmitted(),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w400,
                      color: Colors.black.withOpacity(0.3),
                    ),
                    prefixIcon: prefixIcon != null
                        ? Icon(
                      prefixIcon,
                      color: const Color(0xFF007AFF),
                      size: 22.0,
                    )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.0),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.0),
                      borderSide: BorderSide(
                        color: Colors.grey.withOpacity(0.1),
                        width: 1.0,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.0),
                      borderSide: const BorderSide(
                        color: Color(0xFF007AFF),
                        width: 2.0,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.0),
                      borderSide: const BorderSide(
                        color: Color(0xFFFF3B30),
                        width: 1.5,
                      ),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.0),
                      borderSide: const BorderSide(
                        color: Color(0xFFFF3B30),
                        width: 2.0,
                      ),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: prefixIcon != null ? 16.0 : 20.0,
                      vertical: 18.0,
                    ),
                    errorStyle: const TextStyle(
                      fontSize: 12.0,
                      fontWeight: FontWeight.w500,
                      height: 1.3,
                    ),
                  ),
                );
              },
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text.isEmpty) {
                  return const Iterable<String>.empty();
                }
                return options.where((option) => option.toUpperCase().startsWith(textEditingValue.text.toUpperCase()));
              },
              onSelected: (String selection) {
                controller.text = selection;
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumDropdown({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    IconData? prefixIcon,
    String? hint,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13.0,
                fontWeight: FontWeight.w600,
                color: Colors.black.withOpacity(0.7),
                letterSpacing: 0.2,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.0),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 12.0,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: DropdownButtonFormField<String>(
              value: value,
              hint: Text(hint ?? ''),
              style: const TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
              decoration: InputDecoration(
                prefixIcon: prefixIcon != null
                    ? Icon(
                  prefixIcon,
                  color: const Color(0xFF007AFF),
                  size: 22.0,
                )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.0),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.0),
                  borderSide: BorderSide(
                    color: Colors.grey.withOpacity(0.1),
                    width: 1.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.0),
                  borderSide: const BorderSide(
                    color: Color(0xFF007AFF),
                    width: 2.0,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.0),
                  borderSide: const BorderSide(
                    color: Color(0xFFFF3B30),
                    width: 1.5,
                  ),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.0),
                  borderSide: const BorderSide(
                    color: Color(0xFFFF3B30),
                    width: 2.0,
                  ),
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: prefixIcon != null ? 16.0 : 20.0,
                  vertical: 18.0,
                ),
              ),
              items: items.map((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(item),
                );
              }).toList(),
              onChanged: onChanged,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Required field';
                }
                return null;
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24.0, top: 8.0),
      child: Row(
        children: [
          Container(
            width: 44.0,
            height: 44.0,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF007AFF), Color(0xFF0051D5)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12.0),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF007AFF).withOpacity(0.3),
                  blurRadius: 12.0,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 22.0,
            ),
          ),
          const SizedBox(width: 14.0),
          Text(
            title,
            style: const TextStyle(
              fontSize: 24.0,
              fontWeight: FontWeight.w700,
              color: Colors.black,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.only(left: 8.0),
          child: IconButton(
            icon: Container(
              width: 36.0,
              height: 36.0,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(10.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 8.0,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(
                Icons.arrow_back_ios_new,
                color: Colors.black,
                size: 18.0,
              ),
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: const Text(
          'Flight Information',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18.0,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Form(
              key: _formKey,
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20.0),
                      padding: const EdgeInsets.only(top: 20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildSectionHeader('Flight Details', Icons.flight_takeoff),
                          _buildPremiumAutocomplete(
                            label: 'Airline Name',
                            controller: _airlineController,
                            focusNode: _airlineFocus,
                            nextFocus: _flightDateFocus,
                            hint: 'Air Canada',
                            prefixIcon: Icons.airlines,
                            options: _commonAirlines,
                          ),
                          _buildPremiumTextField(
                            label: 'Flight Date',
                            controller: _flightDateController,
                            focusNode: _flightDateFocus,
                            nextFocus: _departureTimeFocus,
                            hint: 'December 16th, 2022',
                            prefixIcon: Icons.calendar_today,
                            readOnly: true,
                            onTap: _pickDate,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: _buildPremiumTextField(
                                  label: 'Departure Time',
                                  controller: _departureTimeController,
                                  focusNode: _departureTimeFocus,
                                  nextFocus: _departureAirportFocus,
                                  hint: '07h05',
                                  prefixIcon: Icons.schedule,
                                  readOnly: true,
                                  onTap: () => _pickTime(true),
                                ),
                              ),
                              const SizedBox(width: 12.0),
                              Expanded(
                                child: _buildPremiumAutocomplete(
                                  label: 'From Airport',
                                  controller: _departureAirportController,
                                  focusNode: _departureAirportFocus,
                                  nextFocus: _arrivalTimeFocus,
                                  hint: 'YUL',
                                  options: _commonAirports,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(3),
                                    UpperCaseTextFormatter(),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: _buildPremiumTextField(
                                  label: 'Arrival Time',
                                  controller: _arrivalTimeController,
                                  focusNode: _arrivalTimeFocus,
                                  nextFocus: _arrivalAirportFocus,
                                  hint: '20h05',
                                  prefixIcon: Icons.schedule,
                                  readOnly: true,
                                  onTap: () => _pickTime(false),
                                ),
                              ),
                              const SizedBox(width: 12.0),
                              Expanded(
                                child: _buildPremiumAutocomplete(
                                  label: 'To Airport',
                                  controller: _arrivalAirportController,
                                  focusNode: _arrivalAirportFocus,
                                  nextFocus: _gateFocus,
                                  hint: 'NRT',
                                  options: _commonAirports,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(3),
                                    UpperCaseTextFormatter(),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          _buildPremiumTextField(
                            label: 'Flight Duration',
                            controller: _flightDurationController,
                            hint: '13h00',
                            prefixIcon: Icons.timelapse,
                            readOnly: true,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: _buildPremiumDropdown(
                                  label: 'Class',
                                  value: _flightClass,
                                  items: ['Economy', 'Business', 'First'],
                                  onChanged: (value) {
                                    setState(() {
                                      _flightClass = value;
                                    });
                                  },
                                  hint: 'Economy',
                                ),
                              ),
                              const SizedBox(width: 12.0),
                              Expanded(
                                child: _buildPremiumTextField(
                                  label: 'Gate',
                                  controller: _gateController,
                                  focusNode: _gateFocus,
                                  nextFocus: _terminalFocus,
                                  hint: '8',
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: _buildPremiumTextField(
                                  label: 'Terminal',
                                  controller: _terminalController,
                                  focusNode: _terminalFocus,
                                  nextFocus: _flightNumberFocus,
                                  hint: '3',
                                ),
                              ),
                              const SizedBox(width: 12.0),
                              Expanded(
                                child: _buildPremiumTextField(
                                  label: 'Flight Number',
                                  controller: _flightNumberController,
                                  focusNode: _flightNumberFocus,
                                  nextFocus: _passengerNameFocus,
                                  hint: 'AC006',
                                  inputFormatters: [UpperCaseTextFormatter()],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16.0),
                          _buildSectionHeader('Passenger Details', Icons.person),
                          _buildPremiumTextField(
                            label: 'Full Name',
                            controller: _passengerNameController,
                            focusNode: _passengerNameFocus,
                            nextFocus: _passengerAgeFocus,
                            hint: 'Catherine Dion',
                            prefixIcon: Icons.badge,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: _buildPremiumTextField(
                                  label: 'Age',
                                  controller: _passengerAgeController,
                                  focusNode: _passengerAgeFocus,
                                  keyboardType: TextInputType.number,
                                  hint: '24',
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                    LengthLimitingTextInputFormatter(3),
                                  ],
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'Required';
                                    }
                                    final age = int.tryParse(value);
                                    if (age == null || age < 1 || age > 120) {
                                      return 'Invalid age';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              const SizedBox(width: 12.0),
                              Expanded(
                                child: _buildPremiumDropdown(
                                  label: 'Gender',
                                  value: _passengerGender,
                                  items: ['Male', 'Female', 'Other'],
                                  onChanged: (value) {
                                    setState(() {
                                      _passengerGender = value;
                                    });
                                  },
                                  hint: 'Female',
                                ),
                              ),
                            ],
                          ),
                          _buildPremiumTextField(
                            label: 'Seat Number',
                            controller: _seatNumberController,
                            focusNode: _seatNumberFocus,
                            hint: '29A',
                            prefixIcon: Icons.airline_seat_recline_normal,
                            inputFormatters: [
                              UpperCaseTextFormatter(),
                              LengthLimitingTextInputFormatter(4),
                            ],
                          ),
                          const SizedBox(height: 12.0),
                          Container(
                            height: 60.0,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF007AFF), Color(0xFF0051D5)],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              borderRadius: BorderRadius.circular(18.0),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF007AFF).withOpacity(0.4),
                                  blurRadius: 20.0,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: _isGenerating ? null : _generateBoardingPass,
                                borderRadius: BorderRadius.circular(18.0),
                                child: Center(
                                  child: _isGenerating
                                      ? const SizedBox(
                                    width: 24.0,
                                    height: 24.0,
                                    child: CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                      strokeWidth: 2.5,
                                    ),
                                  )
                                      : Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: const [
                                      Icon(
                                        Icons.confirmation_number_rounded,
                                        color: Colors.white,
                                        size: 24.0,
                                      ),
                                      SizedBox(width: 12.0),
                                      Text(
                                        'Generate Boarding Pass',
                                        style: TextStyle(
                                          fontSize: 17.0,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white,
                                          letterSpacing: 0.3,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 40.0),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    return TextEditingValue(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}