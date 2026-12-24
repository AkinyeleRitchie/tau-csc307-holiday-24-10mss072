import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });

  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  Widget contact(IconData icon, String title, String value) {
    return Builder(
      builder: (context) => ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(value),
        trailing: const Icon(Icons.copy, size: 18),
        onTap: () async {
          await Clipboard.setData(ClipboardData(text: value));
          if (!context.mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$title copied')),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? const [Color(0xFF0F0C29), Color(0xFF302B63)]
              : const [Color(0xFFA18CD1), Color(0xFF8EC5FC)],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          centerTitle: true,
          title: const Text('Student Digital ID'),
          actions: [
            Icon(isDark ? Icons.dark_mode : Icons.light_mode),
            Switch(value: isDark, onChanged: onThemeChanged),
          ],
        ),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(
                        alpha: isDark ? 0.1 : 0.45,
                      ),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Material(
                      type: MaterialType.transparency,
                      child: Column(
                        children: [
                          const CircleAvatar(
                            radius: 50,
                            child: Icon(Icons.person, size: 60),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Akinyele Ritchie A.',
                            style: text.headlineSmall,
                          ),
                          const Text('24/10MSS072'),
                          const Text('Software Engineering • 300 LVL'),
                          const SizedBox(height: 12),
                          const Text(
                            "I'm a student at TAU learning mobile app development with Flutter. I enjoy building simple, useful apps.",
                            textAlign: TextAlign.center,
                          ),
                          const Divider(height: 32),
                          contact(
                            Icons.email,
                            'Email',
                            'rolandritchie588@gmail.com',
                          ),
                          contact(Icons.phone, 'Phone', '0900 000 0000'),
                          contact(Icons.code, 'GitHub', 'AkinyeleRitchie'),
                          const Divider(height: 32),
                          Text('Skills', style: text.titleMedium),
                          const SizedBox(height: 8),
                          const Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              Chip(label: Text('Flutter')),
                              Chip(label: Text('Dart')),
                              Chip(label: Text('Git')),
                              Chip(label: Text('GitHub')),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text('Interests', style: text.titleMedium),
                          const SizedBox(height: 8),
                          const Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              Chip(
                                avatar: Icon(Icons.phone_android),
                                label: Text('Mobile apps'),
                              ),
                              Chip(
                                avatar: Icon(Icons.brush),
                                label: Text('UI design'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          const ExpansionTile(
                            leading: Icon(Icons.school),
                            title: Text('Academic Info'),
                            children: [
                              ListTile(
                                title: Text('Department'),
                                subtitle: Text('Software Engineering'),
                              ),
                              ListTile(
                                title: Text('Level'),
                                subtitle: Text('300 Level'),
                              ),
                              ListTile(
                                title: Text('Course'),
                                subtitle: Text(
                                  'TAU-CSC 307: Mobile App Development',
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}