import 'package:flutter/material.dart';
import '../../common/ui_components.dart';

class PastoralerRaumGremien extends StatefulWidget {
  const PastoralerRaumGremien({super.key});

  @override
  _PastoralerRaumGremienState createState() => _PastoralerRaumGremienState();
}

class _PastoralerRaumGremienState extends State<PastoralerRaumGremien> with SingleTickerProviderStateMixin {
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
            colors: [Colors.blue.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(title: 'Gremien - Pastoraler Raum', color: Colors.blue.shade700, expandedHeight: 140),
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
                                  IconWithBackground(icon: Icons.groups, color: Colors.blue, size: 28),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text('Das Leitungsteam', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Text(
                                'Der Pastorale Raum Siegen-Freudenberg wird im Rahmen des Projekts \"Gemeinsam leiten - Verantwortung teilen\" seit dem 1. September 2024 durch ein Dreierteam geleitet. Das sind:',
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              SizedBox(height: 12),
                              Text(' Pfarrer Karl-Hans Koehle (Leitender Pfarrer)', style: TextStyle(fontSize: 15)),
                              Text(' Peter Grotmann (Verwaltungsleiter)', style: TextStyle(fontSize: 15)),
                              Text(' Constanze Dette-Habscheid (Pastorale Koordinatorin)', style: TextStyle(fontSize: 15)),
                              SizedBox(height: 12),
                              Text(
                                'Dieses Leitungsmodell ist zunaechst bis Ende 2026 befristet. Dann soll nach Wunsch unseres Erzbischofs eine Auswertung geschehen, ehe neue Formen moeglicherweise fest installiert werden.',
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
                              Text('Der Pastoralverbundsrat', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(
                                'Der Leitende Pfarrer, weitere Mitglieder des Seelsorgeteams und Vertreter der Pfarrgemeinderaete bilden den Pastoralverbundsrat. Hier werden alle Fragen, die den gesamten Pastoralen Raum betreffen, beraten und koordiniert.',
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              SizedBox(height: 12),
                              Text('Mitglieder:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                              SizedBox(height: 8),
                              Text(' Karl-Hans Koehle, Leitender Pfarrer', style: TextStyle(fontSize: 15)),
                              Text(' Constanze Dette-Habscheid, Pastorale Koordinatorin', style: TextStyle(fontSize: 15)),
                              Text(' Pater Anthony Padamattummal, Pastor', style: TextStyle(fontSize: 15)),
                              Text(' N.N., PGR St. Johannes der Taeufer', style: TextStyle(fontSize: 15)),
                              Text(' Monika Becker, PGR Christkoenig', style: TextStyle(fontSize: 15)),
                              Text(' Francesca Rittinghaus, PGR Heilige Familie', style: TextStyle(fontSize: 15)),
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
                              Text('Der Finanzausschuss', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(
                                'Der Finanzausschuss ist das gemeinsame Beratungsgremium fuer alle Kirchenvorstaende. Er wird vom Leitenden Pfarrer geleitet und beraet ihn bei der Verwendung des Budgets.',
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
