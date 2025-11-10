import 'package:flutter/material.dart';
import '../../common/ui_components.dart';

class ChristkoenigGruppenVerbaende extends StatefulWidget {
  const ChristkoenigGruppenVerbaende({super.key});

  @override
  _ChristkoenigGruppenVerbaendeState createState() => _ChristkoenigGruppenVerbaendeState();
}

class _ChristkoenigGruppenVerbaendeState extends State<ChristkoenigGruppenVerbaende> with SingleTickerProviderStateMixin {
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
            colors: [Colors.red.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(title: 'Gruppen und Verbaende - Christkoenig', color: Colors.red.shade700, expandedHeight: 140),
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
                          title: const Text('Caritas-Konferenzen der Pfarrei Christkoenig', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          children: const [
                            Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Text('Die Caritas-Konferenzen setzen sich fuer Menschen in Not ein.', style: TextStyle(fontSize: 15, height: 1.5)),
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
                              child: Text('Hier finden Sie Informationen zu den verschiedenen Choeren der Pfarrei Christkoenig.', style: TextStyle(fontSize: 15, height: 1.5)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      ModernCard(
                        elevation: 3,
                        child: ExpansionTile(
                          title: const Text('DPSG St. Peter und Paul', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          children: const [
                            Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Text('Details zur Deutschen Pfadfinderschaft St. Georg (DPSG) in St. Peter und Paul.', style: TextStyle(fontSize: 15, height: 1.5)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      ModernCard(
                        elevation: 3,
                        child: ExpansionTile(
                          title: const Text('Frauenkreis St. Lukas', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          children: const [
                            Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Text('Der Frauenkreis St. Lukas bietet regelmaessige Treffen und Aktivitaeten fuer Frauen.', style: TextStyle(fontSize: 15, height: 1.5)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      ModernCard(
                        elevation: 3,
                        child: ExpansionTile(
                          title: const Text('kfd - Katholische Frauengemeinschaft Deutschlands', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          children: const [
                            Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Text('Die kfd setzt sich fuer Frauen in der Kirche und Gesellschaft ein.', style: TextStyle(fontSize: 15, height: 1.5)),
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
                              child: Text('Die Seniorenkreise bieten regelmaessige Treffen und Veranstaltungen fuer aeltere Gemeindemitglieder.', style: TextStyle(fontSize: 15, height: 1.5)),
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
