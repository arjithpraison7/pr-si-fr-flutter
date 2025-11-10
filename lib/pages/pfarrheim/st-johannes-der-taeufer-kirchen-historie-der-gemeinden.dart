import 'package:flutter/material.dart';
import '../../common/ui_components.dart';

class StJohannesDerTaeuferKirchenHistorie extends StatefulWidget {
  const StJohannesDerTaeuferKirchenHistorie({super.key});

  @override
  _StJohannesDerTaeuferKirchenHistorieState createState() => _StJohannesDerTaeuferKirchenHistorieState();
}

class _StJohannesDerTaeuferKirchenHistorieState extends State<StJohannesDerTaeuferKirchenHistorie> with SingleTickerProviderStateMixin {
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
            ModernSliverAppBar(title: 'Kirchen - St. Johannes der Taeufer', color: Colors.orange.shade700, expandedHeight: 140),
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
                                  IconWithBackground(icon: Icons.church, color: Colors.orange, size: 28),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text('St. Johannes der Taeufer', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Text('Die Pfarrei St. Johannes der Taeufer wurde am 01. Januar 2020 gegruendet und umfasst die Gemeinden St. Michael, St. Marien und St. Bonifatius.', style: TextStyle(fontSize: 15, height: 1.5)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      ModernCard(
                        elevation: 3,
                        child: ExpansionTile(
                          title: const Text('St. Michael, Siegen', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text('Adresse: Kampenstr. 46, 57072 Siegen', style: TextStyle(fontSize: 15)),
                                  Text('Oeffnungszeiten: zu den Gottesdienstzeiten und taeglich ausser montags von 9.30 Uhr - 17.30 Uhr bis zum Gitter', style: TextStyle(fontSize: 15)),
                                  SizedBox(height: 12),
                                  Text('Die St. Michael-Kirche wurde zwischen 1903 und 1906 im Stil einer dreischiffigen romanischen Basilika erbaut. Sie beeindruckt durch ihr Westwerk und die schlanken Kirchtuerme, die das Stadtbild von Siegen bis heute praegen.', style: TextStyle(fontSize: 15, height: 1.5)),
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
                          title: const Text('St. Marien, Siegen Oberstadt', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text('Adresse: Loehrstr. 23, 57072 Siegen', style: TextStyle(fontSize: 15)),
                                  Text('Oeffnungszeiten: taeglich von 10.00 Uhr - 18.00 Uhr', style: TextStyle(fontSize: 15)),
                                  SizedBox(height: 12),
                                  Text('Die St. Marien-Kirche wurde am 22. Juni 1702 als erste katholische Kirche nach der Reformation errichtet. Sie zeichnet sich durch ihren lang gestreckten Rechteckbau und 12 markante Pfeiler im Innenraum aus.', style: TextStyle(fontSize: 15, height: 1.5)),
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
                          title: const Text('St. Bonifatius, Kaan-Marienborn', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text('Adresse: Hauptstr. 83, 57074 Siegen Kaan-Marienborn', style: TextStyle(fontSize: 15)),
                                  Text('Oeffnungszeiten: zu den Gottesdienstzeiten und taeglich von 10.00 Uhr - 18.00 Uhr bis zum Gitter', style: TextStyle(fontSize: 15)),
                                  SizedBox(height: 12),
                                  Text('Die 1932/1933 errichtete Kirche folgt dem Stil der Saalkirchen mit Elementen des Historismus, der Neugotik und der Neuromantik. Besonders auffaellig sind die Sandstein-Elemente im Inneren.', style: TextStyle(fontSize: 15, height: 1.5)),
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
