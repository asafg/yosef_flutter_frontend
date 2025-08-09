import 'package:flutter/material.dart';

class DiaryScreen extends StatelessWidget {
  final VoidCallback onLogout;

  const DiaryScreen({super.key, required this.onLogout}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Diary'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: onLogout,
          )
        ],
      ),
      body: const Center(
        child: Text('Welcome to your Diary!'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Add new diary entry
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
