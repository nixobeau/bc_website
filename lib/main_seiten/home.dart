import 'package:flutter/material.dart';
import '../technik/layout.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Willkommen auf der BC-Website!',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          for (int i = 0; i < 10; i++)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Text('Hier steht ein bisschen Text, damit wir scrollen können.'),
            ),
        ],
      ),
    );
  }
}
