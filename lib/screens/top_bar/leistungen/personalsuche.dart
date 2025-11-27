import 'package:flutter/material.dart';
import '../../../technik/layout.dart';

class Personalsuche extends StatelessWidget {
  const Personalsuche({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      child: Column(
        children: const [
          Text(
            'Personalsuche',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
