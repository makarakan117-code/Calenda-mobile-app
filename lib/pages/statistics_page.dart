import 'package:flutter/material.dart';

import '../models/app_data.dart';

class StatisticsPage extends StatelessWidget {
  const StatisticsPage({super.key});

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: AppData.instance,
        builder: (context, _) {
          final events = AppData.instance.events;
          final tasks = AppData.instance.tasks;
          final completed = tasks.where((task) => task.isCompleted).length;
          final pending = tasks.length - completed;
          final activity = List<int>.generate(7, (index) => events.where((event) => event.date.weekday == index + 1).length);
          final maxActivity = activity.fold<int>(0, (max, value) => value > max ? value : max);
          const weekdays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

          return Scaffold(
            backgroundColor: const Color(0xFFF5F7FB),
            appBar: AppBar(backgroundColor: Colors.white, title: const Text('Statistics', style: TextStyle(fontWeight: FontWeight.bold))),
            body: ListView(padding: const EdgeInsets.all(18), children: [
              const Text('Your activity', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
              const SizedBox(height: 16),
              Row(children: [
                Expanded(child: _metric('${events.length}', 'Events', const Color(0xFF4F6BED))),
                const SizedBox(width: 10),
                Expanded(child: _metric('$completed', 'Completed', const Color(0xFF21A179))),
                const SizedBox(width: 10),
                Expanded(child: _metric('$pending', 'Pending', const Color(0xFFED8B35))),
              ]),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Events by weekday', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 22),
                  SizedBox(height: 170, child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: List.generate(7, (index) {
                      final count = activity[index];
                      final height = maxActivity == 0 ? 4.0 : 130.0 * count / maxActivity;
                      return Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                        Container(width: 24, height: height, decoration: BoxDecoration(color: count > 0 ? const Color(0xFF4F6BED) : const Color(0xFFDCE3FF), borderRadius: BorderRadius.circular(8))),
                        const SizedBox(height: 8),
                        Text(weekdays[index], style: const TextStyle(color: Colors.grey, fontSize: 12)),
                      ]);
                    }),
                  )),
                  if (events.isEmpty) ...[
                    const SizedBox(height: 12),
                    const Text('Add events to see your activity here.', style: TextStyle(color: Colors.grey)),
                  ],
                ]),
              ),
            ]),
          );
        },
      );

  Widget _metric(String value, String label, Color color) => Container(
        padding: const EdgeInsets.symmetric(vertical: 17, horizontal: 10),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: Column(children: [
          Text(value, style: TextStyle(color: color, fontSize: 24, fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 11, color: Colors.black54), textAlign: TextAlign.center),
        ]),
      );
}
