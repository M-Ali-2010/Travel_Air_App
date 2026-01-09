import 'package:skyline/models/flight.dart';
List<Flight> getMockFlights() {
  return [
    Flight(
      airline: 'Air Canada',
      departureTime: '7:05 AM',
      arrivalTime: '8:05 PM',
      duration: '13:00',
      price: 1400,
      flightNumber: 'AC006',
      fromCode: 'YUL',
      toCode: 'NRT',
    ),
    Flight(
      airline: 'Scoot',
      departureTime: '9:05 AM',
      arrivalTime: '4:55 PM',
      duration: '18:55',
      price: 1300,
      flightNumber: 'TR001',
      fromCode: 'YUL',
      toCode: 'NRT',
      layovers: '1 layover: YYZ (355)',
    ),
    Flight(
      airline: 'Air Canada',
      departureTime: '10:00 AM',
      arrivalTime: '11:00 PM',
      duration: '13:00',
      price: 1400,
      flightNumber: 'AC007',
      fromCode: 'YUL',
      toCode: 'NRT',
    ),
  ];
}