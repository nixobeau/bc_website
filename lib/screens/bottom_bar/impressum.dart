import 'package:flutter/material.dart';
import '../../technik/layout.dart';

class Impressum extends StatelessWidget {
  const Impressum({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      child: Column(
        children: const [
          Text(
            'Impressum',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
