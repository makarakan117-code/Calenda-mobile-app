import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notifications = true;
  bool reminders = true;
  String theme = 'Light';
  String? profileName;
  String? profileEmail;
  bool editingProfile = false;
  final profileFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  void editProfile() {
    nameController.text = profileName ?? '';
    emailController.text = profileEmail ?? '';
    setState(() => editingProfile = true);
  }

  void saveProfile() {
    if (!profileFormKey.currentState!.validate()) return;
    setState(() {
      profileName = nameController.text.trim();
      profileEmail = emailController.text.trim();
      editingProfile = false;
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFF5F7FB),
        appBar: AppBar(backgroundColor: Colors.white, title: const Text('Settings', style: TextStyle(fontWeight: FontWeight.bold))),
        body: ListView(padding: const EdgeInsets.all(18), children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const CircleAvatar(radius: 28, backgroundColor: Color(0xFFE6EBFF), child: Icon(Icons.person_outline, size: 30, color: Color(0xFF4F6BED))),
              const SizedBox(width: 14),
              Expanded(
                child: editingProfile
                    ? Form(
                        key: profileFormKey,
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          TextFormField(
                            controller: nameController,
                            textCapitalization: TextCapitalization.words,
                            decoration: const InputDecoration(labelText: 'Name'),
                            validator: (value) => value == null || value.trim().isEmpty ? 'Enter your name' : null,
                          ),
                          TextFormField(
                            controller: emailController,
                            keyboardType: TextInputType.emailAddress,
                            decoration: const InputDecoration(labelText: 'Email'),
                            validator: (value) => value == null || !value.contains('@') ? 'Enter a valid email' : null,
                          ),
                          const SizedBox(height: 8),
                          Wrap(spacing: 8, children: [
                            TextButton(onPressed: () => setState(() => editingProfile = false), child: const Text('Cancel')),
                            FilledButton(onPressed: saveProfile, child: const Text('Save')),
                          ]),
                        ]),
                      )
                    : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(profileName?.isNotEmpty == true ? profileName! : 'Add your profile', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text(profileEmail?.isNotEmpty == true ? profileEmail! : 'Add your name and email', style: const TextStyle(color: Colors.grey)),
                        const SizedBox(height: 8),
                        TextButton.icon(onPressed: editProfile, icon: const Icon(Icons.edit_outlined), label: Text(profileName == null ? 'Add profile' : 'Edit profile')),
                      ]),
              ),
            ]),
          ),
          const SizedBox(height: 22),
          const Text('PREFERENCES', style: TextStyle(fontSize: 12, letterSpacing: 1, color: Colors.grey, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          _panel([SwitchListTile(value: notifications, onChanged: (value) => setState(() => notifications = value), title: const Text('Notifications'), secondary: const Icon(Icons.notifications_outlined)), SwitchListTile(value: reminders, onChanged: (value) => setState(() => reminders = value), title: const Text('Event reminders'), secondary: const Icon(Icons.alarm_outlined))]),
          const SizedBox(height: 16),
          _panel([ListTile(leading: const Icon(Icons.palette_outlined), title: const Text('Appearance'), subtitle: const Text('Choose your preferred theme'), trailing: DropdownButton<String>(value: theme, underline: const SizedBox(), items: const ['Light', 'Dark', 'System'].map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(), onChanged: (value) => setState(() => theme = value ?? theme))) ]),
          const SizedBox(height: 16),
          _panel([const ListTile(leading: Icon(Icons.info_outline), title: Text('About Calendar'), subtitle: Text('A simple way to keep your days organized.'))]),
        ]),
      );

  Widget _panel(List<Widget> children) => Container(decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Column(children: children));
}
