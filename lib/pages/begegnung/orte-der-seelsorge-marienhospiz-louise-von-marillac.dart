import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../common/ui_components.dart';

class MarienHospizLouiseVonMarillacPage extends StatefulWidget {
  const MarienHospizLouiseVonMarillacPage({super.key});

  @override
  _MarienHospizLouiseVonMarillacPageState createState() => _MarienHospizLouiseVonMarillacPageState();
}

class _MarienHospizLouiseVonMarillacPageState extends State<MarienHospizLouiseVonMarillacPage> with SingleTickerProviderStateMixin {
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

  Widget _buildContactRow(IconData icon, String label, String value, {String? url}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.pink.shade700),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                const SizedBox(height: 2),
                url != null
                    ? InkWell(
                        onTap: () => _launchURL(url),
                        child: Text(value, style: const TextStyle(fontSize: 15, color: Colors.blue, decoration: TextDecoration.underline)),
                      )
                    : Text(value, style: const TextStyle(fontSize: 15)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.pink.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(title: 'MARIEN Hospiz Louise von Marillac', color: Colors.pink.shade700, expandedHeight: 140),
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
                                  IconWithBackground(icon: Icons.favorite, color: Colors.pink, size: 28),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text('MARIEN Hospiz Louise von Marillac', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Text('Das ehemalige Klarissenkloster ist heute ein Hospiz:', style: TextStyle(fontSize: 15)),
                              SizedBox(height: 12),
                              Text(' Ein Ort der Ruhe', style: TextStyle(fontSize: 15)),
                              Text(' Ein Ort fuer schwerkranke Gaeste, deren Angehoerige und Freunde', style: TextStyle(fontSize: 15)),
                              Text(' Ein Ort des Lebens', style: TextStyle(fontSize: 15)),
                              Text(' Ein Ort der Besinnung', style: TextStyle(fontSize: 15)),
                              Text(' Ein Ort des Abschiednehmens', style: TextStyle(fontSize: 15)),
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
                              Text('Hospizarbeit', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(
                                'Im fruehen Mittelalter beherbergten Hospize (von lat. Hospitium: Herberge) nicht nur Pilger. Sie boten auch Schutz, Unterkunft und Pflege, z. B. fuer alte und kranke Menschen. Diesen Gedanken griff die britische Aerztin, Krankenschwester und Sozialarbeiterin Cicely Saunders auf, als sie in den 60er-Jahren die moderne Hospizbewegung begruendete.',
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
                              Text('Sterbenden beistehen - Angehoerige stuetzen - Trauernde troesten', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(
                                'Im Mittelpunkt unserer Hospizarbeit stehen unheilbar kranke Menschen mit all ihren Sorgen, Aengsten, Schmerzen und Symptomen. Auch und gerade wenn eine Erkrankung nicht mehr zu heilen ist, kann viel fuer das koerperliche und seelische Wohlbefinden getan werden.',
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
                              Text('Ausstattung', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(
                                'Das christliche MARIEN Hospiz auf der Eremitage verfuegt ueber 8 ebenerdige Zimmer mit jeweils einer Terrasse (Balkon) sowie 2 Gaestezimmer. Jedes Zimmer hat eine behindertengerechte Nasszelle mit Dusche und WC. Zusaetzlich gibt es ein Badezimmer mit behindertengerechter Badewanne mit Lifter. Der offene Kuechen- und Essbereich wird gern genutzt von den Bewohnern und ihren Gaesten.',
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              SizedBox(height: 12),
                              Text(
                                'Auch ein Raum der Stille befindet sich im Haus. Und die Tuer zur direkt nebenan gelegenen Klosterkirche ist fuer die Bewohner und Gaeste jederzeit geoeffnet.',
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
                              Text('\"Nicht dem Leben mehr Tage geben, sondern den Tagen mehr Leben\".', style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic, fontWeight: FontWeight.w600)),
                              SizedBox(height: 8),
                              Align(
                                alignment: Alignment.centerRight,
                                child: Text('- Cicely Saunders', style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic)),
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
                                  IconWithBackground(icon: Icons.contact_phone, color: Colors.pink, size: 24),
                                  SizedBox(width: 12),
                                  Text('Kontakt', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                ],
                              ),
                              const SizedBox(height: 16),
                              const Text('MARIEN Hospiz Louise von Marillac', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                              const Text('Leitung: Frau Juliane Schneider', style: TextStyle(fontSize: 14, color: Colors.grey)),
                              const SizedBox(height: 12),
                              _buildContactRow(Icons.location_on, 'Adresse', 'Eremitage 11, 57234 Wilnsdorf'),
                              _buildContactRow(Icons.phone, 'Telefon', '0271 222960-0', url: 'tel:02712229600'),
                              _buildContactRow(Icons.language, 'Website', 'www.marien-hospiz.de', url: 'https://www.marien-hospiz.de'),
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
