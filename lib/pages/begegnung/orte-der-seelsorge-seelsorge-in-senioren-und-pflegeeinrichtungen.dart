import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../common/ui_components.dart';

class SeelsorgeInSeniorenUndPflegeeinrichtungen extends StatefulWidget {
  const SeelsorgeInSeniorenUndPflegeeinrichtungen({super.key});

  @override
  _SeelsorgeInSeniorenUndPflegeeinrichtungenState createState() => _SeelsorgeInSeniorenUndPflegeeinrichtungenState();
}

class _SeelsorgeInSeniorenUndPflegeeinrichtungenState extends State<SeelsorgeInSeniorenUndPflegeeinrichtungen> with SingleTickerProviderStateMixin {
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
          Icon(icon, size: 20, color: Colors.deepOrange.shade700),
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
            colors: [Colors.deepOrange.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(title: 'Seelsorge in Senioren- und Pflegeeinrichtungen', color: Colors.deepOrange.shade700, expandedHeight: 160),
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
                                  IconWithBackground(icon: Icons.elderly, color: Colors.deepOrange, size: 28),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text('Marienheim (Marien Pflege gGmbH)', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Text('Weidenauer Str. 28', style: TextStyle(fontSize: 15)),
                              Text('57078 Siegen', style: TextStyle(fontSize: 15)),
                              Text('Tel.: 0271 77530', style: TextStyle(fontSize: 15)),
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
                              Text('Ueber das Marienheim', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(
                                'Das Marienheim in Weidenau, als katholische Wohn- und Pflegeeinrichtung der Marien Pflege, hat eine fest angestellte seelsorgliche Begleitung. Sie zeichnet verantwortlich fuer die Seelsorge fuer Bewohnerinnen und Bewohner, ihre Angehoerigen, sowie fuer die Mitarbeitenden: \"Da sein\", Gespraeche, Unterstuetzung und Netzwerkarbeit.',
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              SizedBox(height: 12),
                              Text(
                                'Ein wichtiger Schwerpunkt ist die Begleitung Sterbender im Rahmen des Konzeptes Abschiedskultur der Einrichtung. Wuerde bis zuletzt und ueber den Tod hinaus ist das Fundament des Handelns aller Mitarbeitenden.',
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
                              Text('Gottesdienste', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(
                                'In der Hauskapelle finden regelmaessig Gottesdienste beider Konfessionen sowie weitere gottesdienstliche Angebote statt. Die Seelsorgerinnen und Seelsorger beider Konfessionen, die in der Hauskapelle Gottesdienste feiern, sind ueber eine regelmaessig stattfindende Seelsorger-Konferenz vernetzt.',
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
                                  IconWithBackground(icon: Icons.contact_phone, color: Colors.deepOrange, size: 24),
                                  SizedBox(width: 12),
                                  Text('Kontakt', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                ],
                              ),
                              const SizedBox(height: 16),
                              const Text('Frau Pia Biehl', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                              const Text('Seelsorgliche Begleitung Marien Pflege, Marienheim', style: TextStyle(fontSize: 14, color: Colors.grey)),
                              const SizedBox(height: 12),
                              _buildContactRow(Icons.phone, 'Telefon', '0271 7753172', url: 'tel:02717753172'),
                              _buildContactRow(Icons.email, 'E-Mail', 'p.biehl@mariengesellschaft.de', url: 'mailto:p.biehl@mariengesellschaft.de'),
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
