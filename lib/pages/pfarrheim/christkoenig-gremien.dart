import 'package:flutter/material.dart';
import '../../common/ui_components.dart';

class ChristkoenigGremien extends StatefulWidget {
  const ChristkoenigGremien({super.key});

  @override
  _ChristkoenigGremienState createState() => _ChristkoenigGremienState();
}

class _ChristkoenigGremienState extends State<ChristkoenigGremien> with SingleTickerProviderStateMixin {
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
            ModernSliverAppBar(title: 'Gremien - Christkoenig', color: Colors.red.shade700, expandedHeight: 140),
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
                                  IconWithBackground(icon: Icons.account_balance, color: Colors.red, size: 28),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text('Kirchenvorstand', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Text('Der Kirchenvorstand ist ein Instrument der Mitbestimmung und Selbstverwaltung durch die Gemeindemitglieder.', style: TextStyle(fontSize: 15, height: 1.5)),
                              SizedBox(height: 12),
                              Text('Vorsitzender: Pfarrer Karl-Hans Koehle', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                              Text('Tel.: 0271 880630', style: TextStyle(fontSize: 15)),
                              SizedBox(height: 8),
                              Text('Stellvertretender Vorsitzender: Herr Thomas Kraemer', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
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
                              Row(
                                children: [
                                  IconWithBackground(icon: Icons.people, color: Colors.red, size: 28),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text('Pfarrgemeinderat', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Text('Der Pfarrgemeinderat traegt und gestaltet als Gremium der pastoralen Mitverantwortung das Leben der Pfarrgemeinde.', style: TextStyle(fontSize: 15, height: 1.5)),
                              SizedBox(height: 12),
                              Text('Vorsitzende: Frau Elisabeth Zoeller', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                              Text('Tel.: 0271 2508370', style: TextStyle(fontSize: 15)),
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
                              Text('Gemeindeteam', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text('Die Gemeindeteams tragen die Verantwortung fuer das Leben aus dem Wort Gottes und dem Geist Jesu vor Ort.', style: TextStyle(fontSize: 15, height: 1.5)),
                              SizedBox(height: 12),
                              Text('Sprecherin: Frau Annemarie Herrmann', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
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
