import 'package:flutter/material.dart';
import '../../common/ui_components.dart';

class HeiligeFamilieGruppenVerbaende extends StatefulWidget {
  const HeiligeFamilieGruppenVerbaende({super.key});

  @override
  _HeiligeFamilieGruppenVerbaendeState createState() => _HeiligeFamilieGruppenVerbaendeState();
}

class _HeiligeFamilieGruppenVerbaendeState extends State<HeiligeFamilieGruppenVerbaende> with SingleTickerProviderStateMixin {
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
            ModernSliverAppBar(title: 'Gruppen - Heilige Familie', color: Colors.purple.shade700, expandedHeight: 140),
            SliverToBoxAdapter(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      ModernCard(
                        elevation: 3,
                        child: ExpansionTile(
                          title: const Text('Caritas-Konferenzen', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          children: const [
                            Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Text('Die Caritas-Konferenzen unterstuetzen Menschen in schwierigen Lebenslagen.', style: TextStyle(fontSize: 15, height: 1.5)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      ModernCard(
                        elevation: 3,
                        child: ExpansionTile(
                          title: const Text('Choere', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          children: const [
                            Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Text('Die Choere der Pfarrei bereichern die Gottesdienste mit Gesang.', style: TextStyle(fontSize: 15, height: 1.5)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      ModernCard(
                        elevation: 3,
                        child: ExpansionTile(
                          title: const Text('kfd - Katholische Frauengemeinschaft', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          children: const [
                            Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Text('Die kfd setzt sich fuer die Belange von Frauen in Kirche und Gesellschaft ein.', style: TextStyle(fontSize: 15, height: 1.5)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      ModernCard(
                        elevation: 3,
                        child: ExpansionTile(
                          title: const Text('Kolpingsfamilie St. Joseph', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          children: const [
                            Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Text('Die Kolpingsfamilie foerdert Gemeinschaft und soziales Engagement nach Adolph Kolping.', style: TextStyle(fontSize: 15, height: 1.5)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      ModernCard(
                        elevation: 3,
                        child: ExpansionTile(
                          title: const Text('Seniorenkreise', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          children: const [
                            Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Text('Die Seniorenkreise bieten regelmaessige Treffen fuer die aelteren Gemeindemitglieder.', style: TextStyle(fontSize: 15, height: 1.5)),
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
