import 'dart:convert';

import 'package:flutter/material.dart';

import 'data/users_json.dart';
import 'models/user.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Freezed',
      theme: ThemeData(colorSchemeSeed: Colors.cyan),
      home: const UsersPage(),
    );
  }
}

class UsersPage extends StatefulWidget {
  const UsersPage({super.key});

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  late List<User> _users;
  late final List<User> _original;

  @override
  void initState() {
    super.initState();
    final data = jsonDecode(usersJson) as List<dynamic>;
    _original = data
        .map((item) => User.fromJson(item as Map<String, dynamic>))
        .toList();
    _users = List.of(_original);
  }

  /// copyWith создаёт НОВЫЙ объект: исходный не меняется (immutable).
  void _toggleOnline(int index) {
    setState(() {
      _users[index] = _users[index].copyWith(isOnline: !_users[index].isOnline);
    });
  }

  void _moveToTaraz(int index) {
    final user = _users[index];
    setState(() {
      _users[index] = user.copyWith(
        address: user.address.copyWith(city: 'Taraz'),
      );
    });
  }

  void _showDetails(int index) {
    final user = _users[index];
    final original = _original[index];
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(user.name),
        content: SingleChildScrollView(
          child: Text(
            'toString():\n$user\n\n'
            'toJson():\n${const JsonEncoder.withIndent('  ').convert(user.toJson())}\n\n'
            'Равен исходному (==): ${user == original}',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Freezed'),
        actions: [
          IconButton(
            tooltip: 'Сбросить',
            icon: const Icon(Icons.restore),
            onPressed: () => setState(() => _users = List.of(_original)),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: _users.length,
        itemBuilder: (context, index) {
          final user = _users[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              onTap: () => _showDetails(index),
              leading: CircleAvatar(
                backgroundColor: user.isOnline ? Colors.green : Colors.grey,
                child: Text(user.initials),
              ),
              title: Text(user.name),
              subtitle: Text(
                '${user.email}\n${user.address.city}, ${user.address.street}'
                '${user.favouriteColors.isEmpty ? '' : '\nЦвета: ${user.favouriteColors.join(', ')}'}',
              ),
              isThreeLine: true,
              trailing: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  InkWell(
                    onTap: () => _toggleOnline(index),
                    child: Icon(
                      user.isOnline ? Icons.wifi : Icons.wifi_off,
                      size: 20,
                    ),
                  ),
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: () => _moveToTaraz(index),
                    child: const Icon(Icons.location_city, size: 20),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
