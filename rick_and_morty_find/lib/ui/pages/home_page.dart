import 'package:flutter/material.dart';

import 'search_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Найди персонажа'),
        centerTitle: true,
      ),
      body: const SafeArea(child: SearchPage()),
    );
  }
}
