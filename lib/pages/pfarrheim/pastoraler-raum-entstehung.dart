import 'package:flutter/material.dart';
import '../../common/ui_components.dart';

class PastoralerRaumEntstehung extends StatefulWidget {
  const PastoralerRaumEntstehung({super.key});

  @override
  _PastoralerRaumEntstehungState createState() => _PastoralerRaumEntstehungState();
}

class _PastoralerRaumEntstehungState extends State<PastoralerRaumEntstehung> with SingleTickerProviderStateMixin {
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
            colors: [Colors.indigo.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(title: 'Pastoraler Raum - Entstehung', color: Colors.indigo.shade700, expandedHeight: 140),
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
                                  IconWithBackground(icon: Icons.history, color: Colors.indigo, size: 28),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text('Entstehung des Pastoralen Raumes', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Text(
                                'Am 1. Januar 2010 errichtete der Bischof den Pastoralen Raum Siegen-Freudenberg durch Dekret. Mit der Errichtung des Pastoralen Raumes begann eine Steuerungsgruppe die Erarbeitung einer Pastoralvereinbarung.',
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
                              Text('Drei Pfarreien im Jahr 2020 gebildet', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(' Christkoenig', style: TextStyle(fontSize: 15)),
                              Text(' St. Johannes der Taeufer', style: TextStyle(fontSize: 15)),
                              Text(' Heilige Familie', style: TextStyle(fontSize: 15)),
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
                              Text('Der Pastorale Raum - ein Netzwerk von Gemeinden, pastoralen Orten und Gelegenheiten', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(
                                'Neben den territorialen Pfarreien gibt es seelsorgliche Orte wie die Katholische Hochschulseelsorge, die Krankenhausseelsorge und die Trauerpastoral an der Kolumbariumskirche Heilig Kreuz.',
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              SizedBox(height: 12),
                              Text(
                                'Auch die Pilgerseelsorge in Freudenberg, das Geistliche Zentrum Eremitage Franziskus und das Hospiz Louise von Marillac spielen als pastorale Orte eine Rolle.',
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
