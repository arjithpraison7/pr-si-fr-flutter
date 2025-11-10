import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../common/ui_components.dart';

class KatholischeHochschulgemeindePage extends StatefulWidget {
  const KatholischeHochschulgemeindePage({super.key});

  @override
  _KatholischeHochschulgemeindePage createState() => _KatholischeHochschulgemeindePage();
}

class _KatholischeHochschulgemeindePage extends State<KatholischeHochschulgemeindePage> with SingleTickerProviderStateMixin {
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
          Icon(icon, size: 20, color: Colors.purple.shade700),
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
            colors: [Colors.purple.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(title: 'Katholische Hochschulgemeinde', color: Colors.purple.shade700, expandedHeight: 140),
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
                                  IconWithBackground(icon: Icons.school, color: Colors.purple, size: 28),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text('Katholische Hochschulgemeinde', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Text(
                                'Als Katholische Hochschulgemeinde sind wir Kirche in studentischer Welt und christlicher Gemeinschaft. Wir moechten im Umfeld der Universitaet Siegen christliche Gemeinde erlebbar machen und sind davon ueberzeugt, dass Denken, Glauben, Diskutieren, Gemeinschaft haben und Handeln auf tiefe Weise zusammengehoeren. Deshalb feiern wir Gottesdienste, laden zum Lernen ein oder sind einfach entspannt miteinander unterwegs. Ebenso darf der Dialog zwischen den Religionen nicht fehlen. Den Herausforderungen unserer Zeit koennen wir uns auf beste Weise gemeinsam stellen.',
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
                              Text('Unsere Raeume', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(
                                'Es ist uns wichtig, Raeume der Begegnung, der Besinnung und der Auseinandersetzung mit Lebens- und Glaubensfragen zu schaffen. Hierfuer bieten wir seit Fruehjahr 2019 mit unseren neuen Raeumlichkeiten in der Bahnhofstrasse 3 mit Lounge, Teekueche und Lernzimmer die idealen Voraussetzungen.',
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              SizedBox(height: 12),
                              Text(
                                'Wir oeffnen unsere Raeume fuer jeden Menschen - unabhaengig von Religion, Konfession, Nationalitaet ... - kommt einfach vorbei, wir freuen uns auf Euch!',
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
                                  IconWithBackground(icon: Icons.contact_phone, color: Colors.purple, size: 24),
                                  SizedBox(width: 12),
                                  Text('Kontakt', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                ],
                              ),
                              const SizedBox(height: 16),
                              const Text('Jochen Maiworm', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                              const Text('KHG-Referent', style: TextStyle(fontSize: 14, color: Colors.grey)),
                              const SizedBox(height: 16),
                              _buildContactRow(Icons.location_on, 'Adresse', 'Bahnhofstrasse 3, 57072 Siegen'),
                              _buildContactRow(Icons.phone, 'Telefon', '0271 25008632', url: 'tel:027125008632'),
                              _buildContactRow(Icons.language, 'Website', 'www.khg-siegen.de', url: 'https://www.khg-siegen.de'),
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
