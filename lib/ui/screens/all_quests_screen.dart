import 'package:flutter/material.dart';

class AllQuestsScreen extends StatelessWidget {
  const AllQuestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('All Quests', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(), // Content to be added later
    );
  }
}