import 'package:flutter/material.dart';

class LTMQuestsScreen extends StatelessWidget {
  final String frequencyText;

  const LTMQuestsScreen({
    super.key,
    this.frequencyText = '2‑3 times per week',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('Limited Time Quests', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(), // Dynamic frequency can be displayed when needed
    );
  }
}