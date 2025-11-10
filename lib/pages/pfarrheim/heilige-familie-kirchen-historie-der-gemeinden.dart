import 'package:flutter/material.dart';
import '../../common/ui_components.dart';

class HeiligeFamilieKirchenHistorieDerGemeinden extends StatefulWidget {
  const HeiligeFamilieKirchenHistorieDerGemeinden({super.key});

  @override
  _HeiligeFamilieKirchenHistorieDerGemeindenState createState() => _HeiligeFamilieKirchenHistorieDerGemeindenState();
}

class _HeiligeFamilieKirchenHistorieDerGemeindenState extends State<HeiligeFamilieKirchenHistorieDerGemeinden> with SingleTickerProviderStateMixin {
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
            colors: [Colors.purple.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(title: 'Kirchen - Heilige Familie', color: Colors.purple.shade700, expandedHeight: 140),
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
                                  IconWithBackground(icon: Icons.church, color: Colors.purple, size: 28),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text('Pfarrei Heilige Familie', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Text('Die Pfarrei Heilige Familie wurde am 01. Januar 2020 gegruendet und umfasst die Gemeinden Heilig Kreuz, Herz Jesu und St. Joseph.', style: TextStyle(fontSize: 15, height: 1.5)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      ModernCard(
                        elevation: 3,
                        child: ExpansionTile(
                          title: const Text('Heilig Kreuz, Weidenau', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text('Adresse: Stockweg 8, 57076 Siegen-Weidenau', style: TextStyle(fontSize: 15)),
                                  SizedBox(height: 12),
                                  Text('Die Kirche Heilig Kreuz wurde in den Jahren 1951/52 erbaut und dient heute als Kolumbariumskirche.', style: TextStyle(fontSize: 15, height: 1.5)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      ModernCard(
                        elevation: 3,
                        child: ExpansionTile(
                          title: const Text('Herz Jesu, Geisweid', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text('Adresse: Friedrichstr. 23, 57078 Siegen-Geisweid', style: TextStyle(fontSize: 15)),
                                  SizedBox(height: 12),
                                  Text('Die Herz-Jesu-Kirche wurde 1929 eingeweiht und ist eine wichtige Gemeinde der Pfarrei.', style: TextStyle(fontSize: 15, height: 1.5)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      ModernCard(
                        elevation: 3,
                        child: ExpansionTile(
                          title: const Text('St. Joseph, Freudenberg', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text('Adresse: Hohenstr. 14, 57258 Freudenberg', style: TextStyle(fontSize: 15)),
                                  SizedBox(height: 12),
                                  Text('Die St. Joseph-Kirche in Freudenberg ist eine historische Kirche mit reicher Tradition.', style: TextStyle(fontSize: 15, height: 1.5)),
                                ],
                              ),
                            ),
                          ],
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
