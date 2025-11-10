import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../common/ui_components.dart';

class PraeventionPage extends StatefulWidget {
  const PraeventionPage({super.key});

  @override
  _PraeventionPageState createState() => _PraeventionPageState();
}

class _PraeventionPageState extends State<PraeventionPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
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
            ModernSliverAppBar(
              title: 'Praevention',
              color: Colors.red.shade700,
              expandedHeight: 140,
            ),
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
                            children: const [
                              Text(
                                'Die "Ordnung zur Praevention gegen sexualisierte Gewalt an Minderjaehrigen und schutz- oder hilfebeduerfigen Erwachsenen fuer das Erzbistum Paderborn (Praeventionsordnung) ist eine bindende Grundlage, den uns Anvertrauten eine sichere Lern- und Lebensumgebung in unseren Gemeinden, Einrichtungen und Gruppierungen zu ermoeglichen.',
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              SizedBox(height: 12),
                              Text(
                                'Um den angebrachten Schutz vor sexualisierter Gewalt professionell und zielfuehrend auszufuehren, schreibt jeder kirchliche Rechtstraeger, basierend auf einer Schutz- und Risikoanalyse, ein eigenes Institutionelles Schutzkonzept mit der Beschreibung der Schutzmechanismen fest.',
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              SizedBox(height: 12),
                              Text(
                                'In unserem Pastoralverbund machte sich ein von den Kirchenvorstaenden beauftragtes Team mit Mitgliedern der drei Pfarreien auf den Weg, um ein solches Schutzkonzept zu entwickeln. Begleitet wurde das Team von Martina Schneider, ehemalige Gemeindereferentin, und Andy Traegner, Diplom-Psychologe. Beide sind auch von den Kirchenvorstaenden ernannte Praeventionsfachkraefte fuer unseren Raum.',
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              SizedBox(height: 12),
                              Text(
                                'Die Kirchenvorstaende danken der Arbeitsgruppe herzlich fuer die geleistete Arbeit und veroeffentlichen hiermit das Konzept. In gedruckter Form ist es kostenlos im Gemeinsamen Pfarrbuero erhaeltlich.',
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              SizedBox(height: 12),
                              Text(
                                'Praeventionsschulungen werden in unserem Kooperationsraum in Zusammenarbeit mit der kefb durchgefuehrt, fuer Jugendliche werden sie zudem ueber den Referenten fuer Jugend und Familie im Dekanat vermittelt. Auch die Priester, Diakone und Gemeindereferentinnen nehmen alle fuenf Jahre an eine Praeventionsschulung teil.',
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const SectionHeader(
                        title: 'Wichtige Links',
                        icon: Icons.link,
                        color: Colors.red,
                      ),
                      const SizedBox(height: 12),
                      _buildLink('Institutionelles Schutzkonzept', 'https://pr-si-fr.de/wp-content/uploads/2023/10/4.Broschuere-ISK.pdf', Icons.description),
                      _buildLink('Praeventionsarbeit im Erzbistum', 'https://www.erzbistum-paderborn.de/beratung-hilfe/praeventionsarbeit/', Icons.security),
                      _buildLink('Beratung und Hilfe', 'https://www.erzbistum-paderborn.de/beratung-hilfe/hilfe-bei-missbrauch/', Icons.support_agent),
                      _buildLink('Lokale Hilfsangebote', 'https://pr-si-fr.de/wp-content/uploads/2024/07/Hilfsangebote-lokal.pdf', Icons.local_hospital),
                      const SizedBox(height: 16),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          'assets/images/PRSF_Praevention.jpg',
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 200,
                              decoration: BoxDecoration(
                                color: Colors.red.shade100,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(Icons.shield, size: 80, color: Colors.red.shade300),
                            );
                          },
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

  Widget _buildLink(String title, String url, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ModernCard(
        elevation: 2,
        child: InkWell(
          onTap: () => _launchURL(url),
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Icon(icon, color: Colors.red.shade700, size: 24),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Colors.blue.shade700,
                    ),
                  ),
                ),
                Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey.shade400),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch ';
    }
  }
}
