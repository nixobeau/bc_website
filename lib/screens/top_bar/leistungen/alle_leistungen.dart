import 'package:flutter/material.dart';
import '../../../technik/layout.dart';

class AlleLeistungen extends StatelessWidget {
  const AlleLeistungen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      child: Column(
        children: const [
          Text(
            'Alle Leistungen',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
