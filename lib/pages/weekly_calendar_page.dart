import 'package:flutter/material.dart';

import '../models/app_data.dart';
import '../widgets/event_card.dart';
import '../widgets/category_color.dart';
import 'daily_schedule_page.dart';

class WeeklyCalendarPage extends StatefulWidget {
  final DateTime? initialDate;
  const WeeklyCalendarPage({super.key, this.initialDate});

  @override
  State<WeeklyCalendarPage> createState() => _WeeklyCalendarPageState();
}

class _WeeklyCalendarPageState extends State<WeeklyCalendarPage> {
  late DateTime selectedDate;
  @override
  void initState() { super.initState(); selectedDate = widget.initialDate ?? DateTime.now(); }

  DateTime get weekStart { final day = DateTime(selectedDate.year, selectedDate.month, selectedDate.day); return day.subtract(Duration(days: day.weekday - 1)); }
  bool sameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Widget build(BuildContext context) {
    final days = List.generate(7, (i) => weekStart.add(Duration(days: i)));
    final events = AppData.instance.events.where((event) => sameDay(event.date, selectedDate)).toList();
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(backgroundColor: Colors.white, title: const Text('Weekly Calendar', style: TextStyle(fontWeight: FontWeight.bold)), actions: [IconButton(tooltip: 'Open day schedule', icon: const Icon(Icons.view_day_outlined), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DailySchedulePage(selectedDate: selectedDate))))]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Row(children: [IconButton(onPressed: () => setState(() => selectedDate = selectedDate.subtract(const Duration(days: 7))), icon: const Icon(Icons.chevron_left)), Expanded(child: Center(child: Text('${weekStart.month}/${weekStart.day} – ${weekStart.add(const Duration(days: 6)).month}/${weekStart.add(const Duration(days: 6)).day}', style: const TextStyle(fontWeight: FontWeight.w700)))), IconButton(onPressed: () => setState(() => selectedDate = selectedDate.add(const Duration(days: 7))), icon: const Icon(Icons.chevron_right))]),
        const SizedBox(height: 10),
        Row(children: days.map((day) {
          final selected = sameDay(day, selectedDate);
          final dayEvents = AppData.instance.events.where((event) => sameDay(event.date, day));
          return Expanded(child: GestureDetector(onTap: () => setState(() => selectedDate = day), child: Container(margin: const EdgeInsets.symmetric(horizontal: 2), padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 2), decoration: BoxDecoration(color: selected ? const Color(0xFF4F6BED) : Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: selected ? const Color(0xFF4F6BED) : const Color(0xFFE9ECF2))), child: Column(children: [Text(['M','T','W','T','F','S','S'][day.weekday - 1], style: TextStyle(color: selected ? Colors.white : Colors.grey, fontSize: 11)), const SizedBox(height: 7), Text('${day.day}', style: TextStyle(fontWeight: FontWeight.bold, color: selected ? Colors.white : const Color(0xFF202533))), const SizedBox(height: 7), SizedBox(height: 6, child: Row(mainAxisAlignment: MainAxisAlignment.center, children: dayEvents.take(3).map((e) => Container(width: 5, height: 5, margin: const EdgeInsets.symmetric(horizontal: 1), decoration: BoxDecoration(shape: BoxShape.circle, color: selected ? Colors.white : categoryColor(e.category)))).toList()))]))));
        }).toList()),
        const SizedBox(height: 24),
        Text('${['Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday'][selectedDate.weekday - 1]}, ${selectedDate.month}/${selectedDate.day}', style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
        const SizedBox(height: 14),
        if (events.isEmpty) const Padding(padding: EdgeInsets.all(24), child: Center(child: Text('No events for this day.', style: TextStyle(color: Colors.grey)))) else ...events.map((event) => EventCard(event: event)),
      ]),
    );
  }
}
