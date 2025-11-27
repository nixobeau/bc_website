import 'package:flutter/material.dart';
import '../../technik/layout.dart';

class UeberMich extends StatelessWidget {
  const UeberMich({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      child: Column(
        children: const [
          Text(
            'Über mich',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
