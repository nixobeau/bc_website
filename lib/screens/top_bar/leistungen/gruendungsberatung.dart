import 'package:flutter/material.dart';
import '../../../technik/layout.dart';

class Gruendungsberatung extends StatelessWidget {
  const Gruendungsberatung({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      child: Column(
        children: const [
          Text(
            'Gründungsberatung',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
