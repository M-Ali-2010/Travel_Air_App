class Flight {
  final String airline;
  final String departureTime;
  final String arrivalTime;
  final String duration;
  final int price;
  final String flightNumber;
  final String fromCode;
  final String toCode;
  final String? layovers;

  Flight({
    required this.airline,
    required this.departureTime,
    required this.arrivalTime,
    required this.duration,
    required this.price,
    required this.flightNumber,
    required this.fromCode,
    required this.toCode,
    this.layovers,
  });
}