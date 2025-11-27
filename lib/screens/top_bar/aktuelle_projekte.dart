import 'package:flutter/material.dart';
import '../../technik/layout.dart';

class AktuelleProjekte extends StatelessWidget {
  const AktuelleProjekte({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      child: Column(
        children: const [
          Text(
            'Aktuelle Projekte',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
