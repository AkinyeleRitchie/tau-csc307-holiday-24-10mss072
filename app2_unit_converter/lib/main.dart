import 'package:flutter/material.dart';

import 'screens/cgpa_tab.dart';
import 'screens/converter_tab.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const DefaultTabController(
        length: 2,
        child: HomeScreen(),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Calculator'),
        centerTitle: true,
        bottom: const TabBar(
          tabs: [
            Tab(icon: Icon(Icons.swap_horiz), text: 'Converter'),
            Tab(icon: Icon(Icons.school), text: 'CGPA'),
          ],
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: const TabBarView(
            children: [ConverterTab(), CgpaTab()],
          ),
        ),
      ),
    );
  }
}
