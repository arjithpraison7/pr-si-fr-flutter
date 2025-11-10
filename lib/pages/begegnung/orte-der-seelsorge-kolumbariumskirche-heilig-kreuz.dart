import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../common/ui_components.dart';

class KolumbariumskircheHeiligKreuzPage extends StatefulWidget {
  const KolumbariumskircheHeiligKreuzPage({super.key});

  @override
  _KolumbariumskircheHeiligKreuzPageState createState() => _KolumbariumskircheHeiligKreuzPageState();
}

class _KolumbariumskircheHeiligKreuzPageState extends State<KolumbariumskircheHeiligKreuzPage> with SingleTickerProviderStateMixin {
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
          Icon(icon, size: 20, color: Colors.teal.shade700),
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
            colors: [Colors.teal.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(title: 'Kolumbariumskirche Heilig Kreuz', color: Colors.teal.shade700, expandedHeight: 140),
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
                                  IconWithBackground(icon: Icons.local_library, color: Colors.teal, size: 28),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text('Dreiklang: Gemeindekirche, Urnenfriedhof und Ort der Trauerbegleitung', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Text('Ostern 2021 wurde die Heilig Kreuz Kirche neu eroeffnet als:', style: TextStyle(fontSize: 15)),
                              SizedBox(height: 12),
                              Text(' Gemeindekirche, Urnenfriedhof und Ort der Trauerbegleitung unter einem Dach', style: TextStyle(fontSize: 15)),
                              Text(' Offen fuer alle Menschen unabhaengig von einer Konfessionszugehoerigkeit', style: TextStyle(fontSize: 15)),
                              Text(' Geschuetzter Rueckzugsort fuer Trauer und Gebet', style: TextStyle(fontSize: 15)),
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
                              Text('\"Vom Tod zum Leben\"', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(
                                'Die am Weidenauer Stockweg gelegene Heilig Kreuz Kirche konnte Ostern nach 14-monatiger Umbauphase ihre Pforten oeffnen. Unter der Leitung von Architekt Norbert Sonntag und mit der kuenstlerischen Gestaltung von Professor Thomas Kesseler entstand ein Ort, wo Urnenbegraebnis, sonntaeglicher Gottesdienst und Trauerseelsorge zusammenfinden.',
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              SizedBox(height: 12),
                              Text(
                                'Gerade der Aspekt der christlichen Hoffnung auf die Auferstehung spiegelt sich in dem Gotteshaus wider: Beim Betreten wird der Besucher am Weihwasserbecken an das Taufsakrament erinnert. Beim Gang durch das ehemalige Hauptschiff wird der Kirchenbesucher durch die Urnengraeber an den Tod und die Vergaenglichkeit des Lebens erinnert. Sein Blick geht aber schon durch die \"Kathedralwand\", eine durchschimmernde Glaswand in den Farben Blau, Gruen und Gelb, hin zum Auferstehungskreuz.',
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
                                  IconWithBackground(icon: Icons.schedule, color: Colors.teal, size: 24),
                                  SizedBox(width: 12),
                                  Text('Oeffnungszeiten', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                ],
                              ),
                              SizedBox(height: 12),
                              Text('Montag bis Freitag: 10.00 Uhr bis 17.00 Uhr', style: TextStyle(fontSize: 15)),
                              Text('Samstag: 16.00 Uhr bis 18.00 Uhr', style: TextStyle(fontSize: 15)),
                              Text('Sonntag: 14.00 Uhr bis 17.00 Uhr', style: TextStyle(fontSize: 15)),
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
                                  IconWithBackground(icon: Icons.favorite, color: Colors.teal, size: 24),
                                  SizedBox(width: 12),
                                  Text('Trauerbegleitung', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                ],
                              ),
                              const SizedBox(height: 16),
                              const Text('Irmtrud v. Plettenberg', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                              const SizedBox(height: 12),
                              _buildContactRow(Icons.phone, 'Telefon', '0271 77006233', url: 'tel:027177006233'),
                              _buildContactRow(Icons.email, 'E-Mail', 'Trauerpastoral.kolumbarium@pr-si-fr.de', url: 'mailto:Trauerpastoral.kolumbarium@pr-si-fr.de'),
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
