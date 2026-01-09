// models/flight_data.dart

class FlightData {
  final String airlineName;
  final String flightDate;
  final String departureTime;
  final String departureAirport;
  final String arrivalTime;
  final String arrivalAirport;
  final String flightDuration;
  final String flightClass;
  final String gate;
  final String terminal;
  final String flightNumber;
  final String passengerName;
  final int passengerAge;
  final String passengerGender;
  final String seatNumber;

  FlightData({
    required this.airlineName,
    required this.flightDate,
    required this.departureTime,
    required this.departureAirport,
    required this.arrivalTime,
    required this.arrivalAirport,
    required this.flightDuration,
    required this.flightClass,
    required this.gate,
    required this.terminal,
    required this.flightNumber,
    required this.passengerName,
    required this.passengerAge,
    required this.passengerGender,
    required this.seatNumber,
  });

  FlightData copyWith({
    String? airlineName,
    String? flightDate,
    String? departureTime,
    String? departureAirport,
    String? arrivalTime,
    String? arrivalAirport,
    String? flightDuration,
    String? flightClass,
    String? gate,
    String? terminal,
    String? flightNumber,
    String? passengerName,
    int? passengerAge,
    String? passengerGender,
    String? seatNumber,
  }) {
    return FlightData(
      airlineName: airlineName ?? this.airlineName,
      flightDate: flightDate ?? this.flightDate,
      departureTime: departureTime ?? this.departureTime,
      departureAirport: departureAirport ?? this.departureAirport,
      arrivalTime: arrivalTime ?? this.arrivalTime,
      arrivalAirport: arrivalAirport ?? this.arrivalAirport,
      flightDuration: flightDuration ?? this.flightDuration,
      flightClass: flightClass ?? this.flightClass,
      gate: gate ?? this.gate,
      terminal: terminal ?? this.terminal,
      flightNumber: flightNumber ?? this.flightNumber,
      passengerName: passengerName ?? this.passengerName,
      passengerAge: passengerAge ?? this.passengerAge,
      passengerGender: passengerGender ?? this.passengerGender,
      seatNumber: seatNumber ?? this.seatNumber,
    );
  }
}