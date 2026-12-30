import 'package:flutter/material.dart';

class DatePickerPage extends StatefulWidget {
  const DatePickerPage({super.key});
  @override
  State<DatePickerPage> createState() => _DatePickerPageState();
}

class _DatePickerPageState extends State<DatePickerPage> {
  DateTime month = DateTime(DateTime.now().year, DateTime.now().month);
  DateTime? start;
  DateTime? end;
  bool same(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

  void select(DateTime day) => setState(() {
        if (start == null || end != null || day.isBefore(start!)) { start = day; end = null; } else { end = day; }
      });

  @override
  Widget build(BuildContext context) {
    final first = DateTime(month.year, month.month, 1);
    final offset = first.weekday - 1;
    final count = DateTime(month.year, month.month + 1, 0).day;
    final cells = List<DateTime?>.generate(((offset + count + 6) ~/ 7) * 7, (i) => i < offset || i >= offset + count ? null : DateTime(month.year, month.month, i - offset + 1));
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(backgroundColor: Colors.white, title: const Text('Choose date range', style: TextStyle(fontWeight: FontWeight.bold))),
      body: ListView(padding: const EdgeInsets.all(18), children: [
        Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [IconButton(onPressed: () => setState(() => month = DateTime(month.year, month.month - 1)), icon: const Icon(Icons.chevron_left)), Text('${_monthName(month.month)} ${month.year}', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)), IconButton(onPressed: () => setState(() => month = DateTime(month.year, month.month + 1)), icon: const Icon(Icons.chevron_right))]),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ['M', 'T', 'W', 'T', 'F', 'S', 'S']
                .map((day) => SizedBox(
                      width: 34,
                      child: Center(
                        child: Text(
                          day,
                          style: TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ))
                .toList(),
          ),
          const SizedBox(height: 8),
          for (var row = 0; row < cells.length ~/ 7; row++) Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [for (var col = 0; col < 7; col++) _dayCell(cells[row * 7 + col])]),
        ])),
        const SizedBox(height: 18),
        Text(start == null ? 'Select a start date' : end == null ? 'Start: ${start!.month}/${start!.day}/${start!.year}  •  Select an end date' : 'Selected: ${start!.month}/${start!.day} – ${end!.month}/${end!.day}/${end!.year}', style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 14),
        OutlinedButton.icon(onPressed: start == null || end == null ? null : () => Navigator.pop(context, (start: start, end: end)), icon: const Icon(Icons.check), label: const Text('Apply range')),
      ]),
    );
  }

  Widget _dayCell(DateTime? day) {
    if (day == null) return const SizedBox(width: 38, height: 42);
    final isStart = start != null && same(day, start!);
    final isEnd = end != null && same(day, end!);
    final inRange = start != null && end != null && !day.isBefore(start!) && !day.isAfter(end!);
    return SizedBox(
      width: 38,
      height: 42,
      child: GestureDetector(
        onTap: () => select(day),
        child: Container(
          decoration: BoxDecoration(
            color: isStart || isEnd
                ? const Color(0xFF4F6BED)
                : inRange
                    ? const Color(0xFFDCE3FF)
                    : null,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '${day.day}',
              style: TextStyle(
                color: isStart || isEnd
                    ? Colors.white
                    : const Color(0xFF202533),
                fontWeight: isStart || isEnd
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _monthName(int month) => const ['January','February','March','April','May','June','July','August','September','October','November','December'][month - 1];
}
