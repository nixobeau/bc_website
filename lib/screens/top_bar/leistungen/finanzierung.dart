import 'package:flutter/material.dart';
import '../../../technik/layout.dart';

class Finanzierung extends StatelessWidget {
  const Finanzierung({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      child: Column(
        children: const [
          Text(
            'Finanzierung',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
