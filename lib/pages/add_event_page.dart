import 'package:flutter/material.dart';

import '../models/app_data.dart';
import '../models/event.dart';

class AddEventPage extends StatefulWidget {
  const AddEventPage({super.key});

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> {
  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final locationController = TextEditingController();
  final descriptionController = TextEditingController();
  DateTime date = DateTime.now();
  TimeOfDay start = const TimeOfDay(hour: 9, minute: 0);
  TimeOfDay end = const TimeOfDay(hour: 10, minute: 0);
  String category = 'Work';

  @override
  void dispose() {
    titleController.dispose();
    locationController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  String formatTime(TimeOfDay value) => value.format(context);

  Future<void> chooseDate() async {
    final picked = await showDatePicker(context: context, initialDate: date, firstDate: DateTime(2020), lastDate: DateTime(2100));
    if (picked != null) setState(() => date = picked);
  }

  Future<void> chooseTime(bool isStart) async {
    final picked = await showTimePicker(context: context, initialTime: isStart ? start : end);
    if (picked != null) setState(() { if (isStart) { start = picked; } else { end = picked; } });
  }

  Future<void> createCategory() async {
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('New category'),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(
            labelText: 'Category name',
            hintText: 'For example, Learning',
          ),
          onSubmitted: (value) {
            if (value.trim().isNotEmpty) Navigator.pop(dialogContext, value);
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                Navigator.pop(dialogContext, controller.text);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
    controller.dispose();

    if (name == null || !mounted) return;
    final savedName = AppData.instance.addCategory(name);
    if (savedName != null) setState(() => category = savedName);
  }

  void save() {
    if (!formKey.currentState!.validate()) return;
    AppData.instance.addEvent(Event(title: titleController.text.trim(), time: formatTime(start), endTime: formatTime(end), date: date, location: locationController.text.trim(), description: descriptionController.text.trim(), category: category));
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFF5F7FB),
        appBar: AppBar(backgroundColor: Colors.white, title: const Text('Add Event', style: TextStyle(fontWeight: FontWeight.bold))),
        body: Form(key: formKey, child: ListView(padding: const EdgeInsets.all(18), children: [
          _field(titleController, 'Event title', Icons.event, required: true),
          _field(locationController, 'Location', Icons.location_on_outlined),
          _field(descriptionController, 'Description', Icons.notes, maxLines: 3),
          const SizedBox(height: 4),
          _rowButton(Icons.calendar_today_outlined, 'Date', '${date.month}/${date.day}/${date.year}', chooseDate),
          Row(children: [Expanded(child: _rowButton(Icons.schedule, 'Starts', formatTime(start), () => chooseTime(true))), const SizedBox(width: 12), Expanded(child: _rowButton(Icons.schedule_outlined, 'Ends', formatTime(end), () => chooseTime(false)))]),
          const SizedBox(height: 14),
          const Text('Category', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: category,
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                  ),
                  items: AppData.instance.categories
                      .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                      .toList(),
                  onChanged: (value) => setState(() => category = value ?? category),
                ),
              ),
              const SizedBox(width: 8),
              OutlinedButton.icon(
                onPressed: createCategory,
                icon: const Icon(Icons.add),
                label: const Text('New'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          FilledButton.icon(onPressed: save, icon: const Icon(Icons.check), label: const Text('Save Event'), style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 15))),
        ])),
      );

  Widget _field(TextEditingController controller, String label, IconData icon, {bool required = false, int maxLines = 1}) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: TextFormField(controller: controller, maxLines: maxLines, validator: required ? (value) => value == null || value.trim().isEmpty ? 'Enter an event title' : null : null, decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon), filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
      );

  Widget _rowButton(IconData icon, String label, String value, VoidCallback onTap) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(12), child: Container(padding: const EdgeInsets.all(13), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE1E5EC))), child: Row(children: [Icon(icon, color: const Color(0xFF4F6BED)), const SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(label, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)), Text(value, style: const TextStyle(fontWeight: FontWeight.w600))]))]))),
      );
}
