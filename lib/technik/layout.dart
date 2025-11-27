import 'package:flutter/material.dart';
import '../main_seiten/home.dart';

// Top-Bar Screens
import '../screens/top_bar/aktuelle_projekte.dart';
import '../screens/top_bar/seven_does.dart';
import '../screens/top_bar/ueber_mich.dart';

// Leistungen Screens
import '../screens/top_bar/leistungen/alle_leistungen.dart';
import '../screens/top_bar/leistungen/personalsuche.dart';
import '../screens/top_bar/leistungen/gruendungsberatung.dart';
import '../screens/top_bar/leistungen/finanzierung.dart';
import '../screens/top_bar/leistungen/foerdermittel.dart';

// Bottom-Bar Screens
import '../screens/bottom_bar/impressum.dart';
import '../screens/bottom_bar/datenschutz.dart';

class AppLayout extends StatelessWidget {
  final Widget child;

  const AppLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    const mainColor = Color(0xFFC4B454); // Hauptfarbe

    return Scaffold(
      appBar: AppBar(
        backgroundColor: mainColor,
        automaticallyImplyLeading: false, // keine Back-Pfeile
        title: Row(
          children: [
            // Home Button mit Links-Übergang
            TextButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (_, __, ___) => const HomePage(),
                    transitionsBuilder: (_, animation, __, child) {
                      const begin = Offset(-1.0, 0.0); // von links
                      const end = Offset.zero;
                      const curve = Curves.ease;
                      final tween =
                          Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                      final offsetAnimation = animation.drive(tween);
                      return SlideTransition(position: offsetAnimation, child: child);
                    },
                  ),
                  (route) => false,
                );
              },
              child: const Text('Home', style: TextStyle(color: Colors.white)),
            ),

            // Leistungen Dropdown
            PopupMenuButton<String>(
              child: const Text('Leistungen', style: TextStyle(color: Colors.white)),
              onSelected: (value) {
                Widget screen;
                switch (value) {
                  case 'Alle Leistungen':
                    screen = const AlleLeistungen();
                    break;
                  case 'Personalsuche':
                    screen = const Personalsuche();
                    break;
                  case 'Gründungsberatung':
                    screen = const Gruendungsberatung();
                    break;
                  case 'Finanzierung':
                    screen = const Finanzierung();
                    break;
                  case 'Fördermittel':
                    screen = const Foerdermittel();
                    break;
                  default:
                    screen = const HomePage();
                }
                Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
              },
              itemBuilder: (context) => [
                const PopupMenuItem(value: 'Alle Leistungen', child: Text('Alle Leistungen')),
                const PopupMenuItem(value: 'Personalsuche', child: Text('Personalsuche')),
                const PopupMenuItem(value: 'Gründungsberatung', child: Text('Gründungsberatung')),
                const PopupMenuItem(value: 'Finanzierung', child: Text('Finanzierung')),
                const PopupMenuItem(value: 'Fördermittel', child: Text('Fördermittel')),
              ],
            ),

            // Weitere Top-Bar Buttons
            TextButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const AktuelleProjekte()));
              },
              child: const Text('Aktuelle Projekte', style: TextStyle(color: Colors.white)),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const SevenDoes()));
              },
              child: const Text('Seven Does', style: TextStyle(color: Colors.white)),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const UeberMich()));
              },
              child: const Text('Über mich', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: child,
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        color: mainColor,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('© 2025 BC Website', style: TextStyle(color: Colors.white)),
            Row(
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const Impressum()));
                  },
                  child: const Text('Impressum', style: TextStyle(color: Colors.white)),
                ),
                const SizedBox(width: 8),
                TextButton(
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const Datenschutz()));
                  },
                  child: const Text('Datenschutz', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
