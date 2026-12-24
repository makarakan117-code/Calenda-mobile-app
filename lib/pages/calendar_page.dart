
import 'package:flutter/material.dart';

import '../models/event.dart';
import '../widgets/custom_calendar.dart';
import '../widgets/event_card.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime focusedMonth = DateTime.now();
  DateTime selectedDate = DateTime.now();

  // Sample events
  final List<Event> events = [
    Event(
      title: 'Team Meeting',
      time: '09:00 AM',
      date: DateTime.now().add(const Duration(days: 1)),
      location: 'Meeting Room',
    ),
    Event(
      title: 'Project Presentation',
      time: '10:30 AM',
      date: DateTime.now().add(const Duration(days: 2)),
      location: 'Office',
    ),
    Event(
      title: 'Design Review',
      time: '02:00 PM',
      date: DateTime.now().add(const Duration(days: 4)),
      location: 'Conference Room',
    ),
    Event(
      title: 'Personal Appointment',
      time: '04:00 PM',
      date: DateTime.now().add(const Duration(days: 5)),
      location: 'City Center',
    ),
  ];

  void changeMonth(int value) {
    setState(() {
      focusedMonth = DateTime(
        focusedMonth.year,
        focusedMonth.month + value,
        1,
      );
    });
  }

  void selectDate(DateTime date) {
    setState(() {
      selectedDate = date;
      focusedMonth = DateTime(date.year, date.month, 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final upcomingEvents = events
        .where((event) =>
            !event.date.isBefore(DateTime(
              selectedDate.year,
              selectedDate.month,
              selectedDate.day,
            )))
        .toList()
      ..sort((a, b) => a.date.compareTo(b.date));

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'My Calendar',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              selectDate(DateTime.now());
            },
            icon: const Icon(
              Icons.today,
              color: Colors.blue,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Calendar widget
            CustomCalendar(
              focusedMonth: focusedMonth,
              selectedDate: selectedDate,
              onDateSelected: selectDate,
              onMonthChanged: changeMonth,
            ),

            const SizedBox(height: 25),

            // Upcoming events heading
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Upcoming Events',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  '${upcomingEvents.length} Events',
                  style: const TextStyle(
                    color: Colors.blue,
                    fontSize: 13,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // Event list
            if (upcomingEvents.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(25),
                  child: Text(
                    'No upcoming events.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              )
            else
              ...upcomingEvents.map(
                (event) => EventCard(event: event),
              ),
          ],
        ),
      ),
    );
  }
}
