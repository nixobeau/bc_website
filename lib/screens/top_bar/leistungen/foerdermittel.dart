import 'package:flutter/material.dart';
import '../../../technik/layout.dart';

class Foerdermittel extends StatelessWidget {
  const Foerdermittel({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      child: Column(
        children: const [
          Text(
            'Fördermittel',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
