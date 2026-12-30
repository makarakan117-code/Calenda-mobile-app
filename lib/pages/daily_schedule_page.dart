import 'package:flutter/material.dart';

import '../models/event.dart';
import '../models/app_data.dart';
import '../widgets/event_card.dart';

class DailySchedulePage extends StatelessWidget {
  final DateTime selectedDate;

  const DailySchedulePage({super.key, required this.selectedDate});

  bool sameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

  List<Event> get events {
    final saved = AppData.instance.events.where((event) => sameDay(event.date, selectedDate)).toList();
    return saved;
  }

  String get formattedDate {
    const weekdays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    const months = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];
    return '${weekdays[selectedDate.weekday - 1]}, ${months[selectedDate.month - 1]} ${selectedDate.day}';
  }

  @override
  Widget build(BuildContext context) {
    final dayEvents = events;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF202533),
        elevation: 0,
        title: const Text('Daily Schedule', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
        children: [
          Text(formattedDate, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF202533))),
          const SizedBox(height: 6),
          Text('${dayEvents.length} events planned', style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
          const SizedBox(height: 24),
          if (dayEvents.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 28),
              child: Center(child: Text('No events scheduled for this day.', style: TextStyle(color: Colors.grey))),
            )
          else
            ...dayEvents.map((event) => EventCard(event: event)),
        ],
      ),
    );
  }
}
