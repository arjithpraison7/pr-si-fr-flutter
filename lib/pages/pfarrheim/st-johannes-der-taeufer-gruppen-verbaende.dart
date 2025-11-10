import 'package:flutter/material.dart';
import '../../common/ui_components.dart';

class StJohannesDerTaeuferGruppenVerbaende extends StatefulWidget {
  const StJohannesDerTaeuferGruppenVerbaende({super.key});

  @override
  _StJohannesDerTaeuferGruppenVerbaendeState createState() => _StJohannesDerTaeuferGruppenVerbaendeState();
}

class _StJohannesDerTaeuferGruppenVerbaendeState extends State<StJohannesDerTaeuferGruppenVerbaende> with SingleTickerProviderStateMixin {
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
            colors: [Colors.orange.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(title: 'Gruppen - St. Johannes', color: Colors.orange.shade700, expandedHeight: 140),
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
                              child: Text('Die Caritas-Konferenzen bieten Unterstuetzung fuer Menschen in Not.', style: TextStyle(fontSize: 15, height: 1.5)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      ModernCard(
                        elevation: 3,
                        child: ExpansionTile(
                          title: const Text('KAB St. Michael', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          children: const [
                            Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Text('Die Katholische Arbeitnehmerbewegung (KAB) setzt sich fuer soziale Gerechtigkeit ein.', style: TextStyle(fontSize: 15, height: 1.5)),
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
                              child: Text('Die kfd foerdert Frauen in Kirche und Gesellschaft.', style: TextStyle(fontSize: 15, height: 1.5)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      ModernCard(
                        elevation: 3,
                        child: ExpansionTile(
                          title: const Text('Kolpingsfamilie', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          children: const [
                            Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Text('Die Kolpingsfamilie bietet Gemeinschaft und soziales Engagement.', style: TextStyle(fontSize: 15, height: 1.5)),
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
                              child: Text('Regelmaessige Treffen fuer Senioren der Pfarrei.', style: TextStyle(fontSize: 15, height: 1.5)),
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
