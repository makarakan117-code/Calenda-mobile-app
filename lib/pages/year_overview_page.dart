import 'package:flutter/material.dart';

class YearOverviewPage extends StatefulWidget {
  final int initialYear;
  final DateTime selectedDate;

  const YearOverviewPage({
    super.key,
    required this.initialYear,
    required this.selectedDate,
  });

  @override
  State<YearOverviewPage> createState() => _YearOverviewPageState();
}

class _YearOverviewPageState extends State<YearOverviewPage> {
  late int year = widget.initialYear;

  static const monthNames = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];

  bool isSelectedDate(DateTime date) =>
      date.year == widget.selectedDate.year &&
      date.month == widget.selectedDate.month &&
      date.day == widget.selectedDate.day;

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFF5F7FB),
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: const Text('Choose a month', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            Row(
              children: [
                IconButton(
                  tooltip: 'Previous year',
                  onPressed: () => setState(() => year--),
                  icon: const Icon(Icons.chevron_left),
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      '$year',
                      style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Next year',
                  onPressed: () => setState(() => year++),
                  icon: const Icon(Icons.chevron_right),
                ),
              ],
            ),
            const Divider(height: 20),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 12,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 18,
                childAspectRatio: 0.72,
              ),
              itemBuilder: (context, monthIndex) => _MonthPreview(
                year: year,
                month: monthIndex + 1,
                name: monthNames[monthIndex],
                selectedDate: widget.selectedDate,
                onTap: () => Navigator.pop(context, DateTime(year, monthIndex + 1)),
                isSelectedDate: isSelectedDate,
              ),
            ),
          ],
        ),
      );
}

class _MonthPreview extends StatelessWidget {
  final int year;
  final int month;
  final String name;
  final DateTime selectedDate;
  final VoidCallback onTap;
  final bool Function(DateTime) isSelectedDate;

  const _MonthPreview({
    required this.year,
    required this.month,
    required this.name,
    required this.selectedDate,
    required this.onTap,
    required this.isSelectedDate,
  });

  @override
  Widget build(BuildContext context) {
    final firstDay = DateTime(year, month, 1);
    final dayCount = DateTime(year, month + 1, 0).day;
    final firstOffset = firstDay.weekday - 1;
    final count = ((firstOffset + dayCount + 6) ~/ 7) * 7;
    final highlightedMonth = selectedDate.year == year && selectedDate.month == month;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: highlightedMonth ? const Color(0xFF4F6BED) : const Color(0xFF202533),
              ),
            ),
            const SizedBox(height: 5),
            Expanded(
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemCount: count,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  mainAxisSpacing: 1,
                  crossAxisSpacing: 0,
                ),
                itemBuilder: (context, index) {
                  final day = index - firstOffset + 1;
                  if (day < 1 || day > dayCount) return const SizedBox.shrink();
                  final date = DateTime(year, month, day);
                  final selected = isSelectedDate(date);

                  return Center(
                    child: Container(
                      width: 18,
                      height: 18,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: selected ? const Color(0xFF4F6BED) : null,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '$day',
                        style: TextStyle(
                          fontSize: 9,
                          color: selected ? Colors.white : const Color(0xFF4B5563),
                          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
