import 'package:flutter/material.dart';
import '../../technik/layout.dart';

class Datenschutz extends StatelessWidget {
  const Datenschutz({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      child: Column(
        children: const [
          Text(
            'Datenschutz',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
