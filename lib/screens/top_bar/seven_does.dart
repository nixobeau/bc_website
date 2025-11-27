import 'package:flutter/material.dart';
import '../../technik/layout.dart';

class SevenDoes extends StatelessWidget {
  const SevenDoes({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      child: Column(
        children: const [
          Text(
            'Seven Does',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
