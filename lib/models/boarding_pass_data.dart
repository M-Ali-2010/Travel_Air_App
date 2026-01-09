class BoardingPassData {
  final String airline;
  final String date;

  final String fromTime;
  final String fromCode;

  final String toTime;
  final String toCode;

  final String duration;

  final String travelClass;
  final String gate;
  final String terminal;
  final String flight;

  final String passengerName;
  final String passengerInfo;
  final String seat;

  const BoardingPassData({
    required this.airline,
    required this.date,
    required this.fromTime,
    required this.fromCode,
    required this.toTime,
    required this.toCode,
    required this.duration,
    required this.travelClass,
    required this.gate,
    required this.terminal,
    required this.flight,
    required this.passengerName,
    required this.passengerInfo,
    required this.seat,
  });
}