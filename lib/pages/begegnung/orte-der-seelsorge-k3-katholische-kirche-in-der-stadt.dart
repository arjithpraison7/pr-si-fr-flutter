import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../common/ui_components.dart';

class K3KatholischeKircheInDerStadt extends StatefulWidget {
  const K3KatholischeKircheInDerStadt({super.key});

  @override
  _K3KatholischeKircheInDerStadtState createState() => _K3KatholischeKircheInDerStadtState();
}

class _K3KatholischeKircheInDerStadtState extends State<K3KatholischeKircheInDerStadt> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: const Duration(milliseconds: 600), vsync: this);
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.cyan.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(title: 'K3 - Katholische Kirche in der Stadt', color: Colors.cyan.shade700, expandedHeight: 140),
            SliverToBoxAdapter(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      ModernCard(
                        elevation: 4,
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Row(
                                children: [
                                  IconWithBackground(icon: Icons.church, color: Colors.cyan, size: 28),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text('K3 - Kontakt Kultur Kirche', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Text(
                                'Das "K3" - Katholische Kirche in der Stadt" ist ein Ort der Begegnung fuer alle Menschen, die rund um die Themen Glaube und Kirche interessiert sind. Die Abkuerzung K3 steht fuer Kontakt - Kultur - Kirche. Der zentrale Standort in der Siegener Innenstadt laedt zum Einkehren und Verweilen ein.',
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      ModernCard(
                        elevation: 3,
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text('Unser Angebot', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(
                                'Die zentrale Lage der Einrichtung schenkt interessierten Menschen die Moeglichkeit, ohne Anmeldung, zu den Oeffnungszeiten, das "K3" zu besuchen. Im Eingangsbereich besteht die Moeglichkeit zum Gespraech mit unseren Mitarbeiterinnen und Mitarbeitern oder aber fuer eine kurze Pause bei einem Kaffee, Wasser oder Tee auszuruhen.',
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
