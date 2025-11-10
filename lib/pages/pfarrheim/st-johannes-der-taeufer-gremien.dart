import 'package:flutter/material.dart';
import '../../common/ui_components.dart';

class StJohannesDerTaeuferGremien extends StatefulWidget {
  const StJohannesDerTaeuferGremien({super.key});

  @override
  _StJohannesDerTaeuferGremienState createState() => _StJohannesDerTaeuferGremienState();
}

class _StJohannesDerTaeuferGremienState extends State<StJohannesDerTaeuferGremien> with SingleTickerProviderStateMixin {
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
            ModernSliverAppBar(title: 'Gremien - St. Johannes', color: Colors.orange.shade700, expandedHeight: 140),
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
                                  IconWithBackground(icon: Icons.account_balance, color: Colors.orange, size: 28),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text('Kirchenvorstand', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Text('Der Kirchenvorstand verwaltet und vertritt die Kirchengemeinde und das Vermoegen.', style: TextStyle(fontSize: 15, height: 1.5)),
                              SizedBox(height: 12),
                              Text('Vorsitzender: Pfarrer Karl-Hans Koehle', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                              Text('Stellvertretender Vorsitzender: Herr Josef Menn', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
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
                                  IconWithBackground(icon: Icons.people, color: Colors.orange, size: 28),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text('Pfarrgemeinderat', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Text('Der Pfarrgemeinderat traegt und gestaltet das Leben der Pfarrgemeinde in pastoraler Mitverantwortung.', style: TextStyle(fontSize: 15, height: 1.5)),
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
