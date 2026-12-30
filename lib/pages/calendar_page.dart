
import 'package:flutter/material.dart';

import '../models/event.dart';
import '../models/app_data.dart';
import 'add_event_page.dart';
import 'weekly_calendar_page.dart';
import 'date_picker_page.dart';
import 'daily_schedule_page.dart';
import 'year_overview_page.dart';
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

  List<Event> get events => AppData.instance.events;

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

  Future<void> chooseMonth() async {
    final month = await Navigator.of(context).push<DateTime>(
      MaterialPageRoute(
        builder: (_) => YearOverviewPage(
          initialYear: focusedMonth.year,
          selectedDate: selectedDate,
        ),
      ),
    );
    if (month == null || !mounted) return;

    setState(() {
      focusedMonth = DateTime(month.year, month.month, 1);
      if (selectedDate.year != month.year || selectedDate.month != month.month) {
        selectedDate = DateTime(month.year, month.month, 1);
      }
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
            tooltip: 'Open daily schedule',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => DailySchedulePage(selectedDate: selectedDate),
              ),
            ),
            icon: const Icon(Icons.view_day_outlined, color: Colors.blue),
          ),
          IconButton(
            onPressed: () {
              selectDate(DateTime.now());
            },
            icon: const Icon(
              Icons.today,
              color: Colors.blue,
            ),
          ),
          PopupMenuButton<String>(
            tooltip: 'More calendar views',
            onSelected: (value) async {
              if (value == 'week') {
                await Navigator.push(context, MaterialPageRoute(builder: (_) => WeeklyCalendarPage(initialDate: selectedDate)));
              } else {
                await Navigator.push(context, MaterialPageRoute(builder: (_) => DatePickerPage()));
              }
              if (mounted) setState(() {});
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'week', child: Text('Weekly calendar')),
              PopupMenuItem(value: 'range', child: Text('Date range')),
            ],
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
              onMonthTitleTap: chooseMonth,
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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => const AddEventPage()));
          if (mounted) setState(() {});
        },
        icon: const Icon(Icons.add),
        label: const Text('Add event'),
      ),
    );
  }
}
