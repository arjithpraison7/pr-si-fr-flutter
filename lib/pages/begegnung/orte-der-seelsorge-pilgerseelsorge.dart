import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../common/ui_components.dart';

class Pilgerseelsorge extends StatefulWidget {
  const Pilgerseelsorge({super.key});

  @override
  _PilgerseelsorgeState createState() => _PilgerseelsorgeState();
}

class _PilgerseelsorgeState extends State<Pilgerseelsorge> with SingleTickerProviderStateMixin {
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

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.amber.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(title: 'Pilgerseelsorge', color: Colors.amber.shade700, expandedHeight: 140),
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
                                  IconWithBackground(icon: Icons.hiking, color: Colors.amber, size: 28),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text('Pilgerseelsorge', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Text(
                                'Seit jeher sind Menschen auf der Suche nach Gott unterwegs. Pilger unternehmen dazu eine Reise zu einem heiligen Ort und sind dabei mehrere Tage oder Wochen unterwegs, oftmals zu Fuss. Auf ihrer Wanderung moechten sie den Alltag vergessen und sich auf ihren Glauben besinnen.',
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
                              Text('Pilgern durch Siegen', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(
                                'Einer der Wege vom Osten Richtung Frankreich fuehrte auch durch Siegen und Freudenberg. Die rund 165 km lange Etappe von Marburg nach Koeln erreicht das Siegerland auf der Haincher Hoehe und fuehrt ueber Niederdielfen durch Siegen nach Hohenhain.',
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
                              Row(
                                children: [
                                  IconWithBackground(icon: Icons.home, color: Colors.amber, size: 24),
                                  SizedBox(width: 12),
                                  Text('Pilgerunterkunft in St. Michael', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                ],
                              ),
                              SizedBox(height: 12),
                              Text(
                                'Pilger koennen in St. Michael in einem Raum mit Kuehlschrank und Teekocher uebernachten. Toilette und Waschmoeglichkeit sind vorhanden. Anmeldung erfolgt ueber das zentrale Pfarrbuero: 0271 / 330770.',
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
                            children: [
                              const Row(
                                children: [
                                  IconWithBackground(icon: Icons.bed, color: Colors.amber, size: 24),
                                  SizedBox(width: 12),
                                  Text('Pilgerunterkunft in St. Marien, Freudenberg', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                ],
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'In Freudenberg gibt es einen Raum mit Schrankbetten, Dusche und Waschmaschine. Die neue Gemeindhauskueche darf genutzt werden. Die Unterbringung ist kostenlos, Spenden sind willkommen.',
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  Icon(Icons.phone, size: 20, color: Colors.amber.shade700),
                                  const SizedBox(width: 12),
                                  InkWell(
                                    onTap: () => _launchURL('tel:0271330770'),
                                    child: const Text('Telefon: 0271 / 330770', style: TextStyle(fontSize: 15, color: Colors.blue, decoration: TextDecoration.underline)),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              const Text('Buen Camino!', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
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
