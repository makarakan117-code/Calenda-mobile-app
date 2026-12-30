class Event {
  final String title;
  final String time;
  final DateTime date;
  final String location;
  final String category;
  final String description;
  final String? endTime;

  Event({
    required this.title,
    required this.time,
    required this.date,
    required this.location,
    this.category = 'General',
    this.description = '',
    this.endTime,
  });
}
