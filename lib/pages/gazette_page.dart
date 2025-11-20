import 'package:flutter/material.dart';

class GazettePage extends StatelessWidget {
  const GazettePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('JC App'),
      ),
      body: const Center(
        child: Text(
          'Gazette Page',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

