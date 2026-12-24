import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Student Digital ID')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      child: Icon(Icons.person, size: 60),
                    ),
                    const SizedBox(height: 16),
                    Text('Akinyele Ritchie A.', style: text.headlineSmall),
                    const Text('24/10MSS072'),
                    const Text('Software Engineering • 300 LVL'),
                    const SizedBox(height: 12),
                    const Text(
                      "I'm a student at TAU learning mobile app development with Flutter. I enjoy building simple, useful apps.",
                      textAlign: TextAlign.center,
                    ),
                    const Divider(height: 32),
                    const ListTile(
                      leading: Icon(Icons.email),
                      title: Text('Email'),
                      subtitle: Text('rolandritchie588@gmail.com'),
                    ),
                    const ListTile(
                      leading: Icon(Icons.phone),
                      title: Text('Phone'),
                      subtitle: Text('0900 000 0000'),
                    ),
                    const ListTile(
                      leading: Icon(Icons.code),
                      title: Text('GitHub'),
                      subtitle: Text('AkinyeleRitchie'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
