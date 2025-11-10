import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../common/ui_components.dart';

class TageseinrichtungenFuerKinder extends StatefulWidget {
  const TageseinrichtungenFuerKinder({super.key});

  @override
  _TageseinrichtungenFuerKinderState createState() => _TageseinrichtungenFuerKinderState();
}

class _TageseinrichtungenFuerKinderState extends State<TageseinrichtungenFuerKinder> with SingleTickerProviderStateMixin {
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
            colors: [Colors.amber.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(
              title: 'Tageseinrichtungen fuer Kinder',
              color: Colors.amber.shade700,
              expandedHeight: 140,
            ),
            SliverToBoxAdapter(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      _buildKitaCard(
                        'Familienzentrum St. Joseph, Weidenau',
                        'Weidenauer Strasse 28, 57078 Siegen',
                        '0271 82842',
                        'st-joseph-weidenau@kath-kitas-olpe.de',
                        'st-joseph-weidenau.kath-kitas-olpe.de',
                        'Frau Andrea Wagner',
                        'Das Familienzentrum bietet vielfaeltige Programme fuer Kinder und Familien, mit Schwerpunkt auf gesunder Ernaehrung, Sprachfoerderung und Bewegung.',
                        Colors.blue,
                      ),
                      _buildKitaCard(
                        'Familienzentrum St. Marien, Eiserfeld',
                        'Lindenstrasse 17, 57080 Siegen',
                        '0271 385737',
                        null,
                        'kita-st-marien-eiserfeld.kath-kitas-olpe.de',
                        'Frau Anja Duerrwaechter',
                        'Betreuung von Kindern zwischen 2-6 Jahren mit Fokus auf Partizipation, Sprachfoerderung und offener Paedagogik.',
                        Colors.green,
                      ),
                      _buildKitaCard(
                        'Familienzentrum St. Peter und Paul, Siegen',
                        'Kreutzstrasse 10, 57074 Siegen',
                        '0271 23821133',
                        'St-Peter-und-Paul-Siegen@kath-kitas-olpe.de',
                        null,
                        'Frau Silke Hoffmann',
                        'Ein multiprofessionelles Team betreut 50 Kinder im Alter von 3-6 Jahren, mit besonderem Fokus auf Sprachfoerderung und Inklusion.',
                        Colors.purple,
                      ),
                      _buildKitaCard(
                        'KITA Maria Rast, Siegen',
                        'Am Sender 32, 57072 Siegen',
                        '0271 42908',
                        'maria-rast-siegen@kath-kitas-olpe.de',
                        null,
                        'Frau Beate Goettert',
                        'Eine altersgemischte Gruppe mit Fokus auf soziale Erfahrungen, christliche Werte und ganzheitliche Paedagogik.',
                        Colors.orange,
                      ),
                      _buildKitaCard(
                        'KITA St. Michael, Siegen',
                        'Kampenstrasse 46, 57072 Siegen',
                        '0271 45456',
                        'st-michael-siegen@kath-kitas-olpe.de',
                        null,
                        'Frau Sylvia Schulze',
                        'Eine eingruppige Einrichtung fuer Kinder von 1-6 Jahren mit Fokus auf emotionale und soziale Kompetenz sowie inklusive Arbeit.',
                        Colors.teal,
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

  Widget _buildKitaCard(
    String title,
    String address,
    String phone,
    String? email,
    String? web,
    String contactPerson,
    String description,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: ModernCard(
        elevation: 4,
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          childrenPadding: const EdgeInsets.all(16),
          leading: IconWithBackground(
            icon: Icons.child_care,
            color: color,
            size: 24,
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.05),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoRow(Icons.person, 'Leitung', contactPerson),
                  const SizedBox(height: 12),
                  _buildInfoRow(Icons.location_on, 'Adresse', address),
                  const SizedBox(height: 12),
                  _buildClickableRow(Icons.phone, 'Telefon', phone, 'tel:'),
                  if (email != null) ...[
                    const SizedBox(height: 12),
                    _buildClickableRow(Icons.email, 'E-Mail', email, 'mailto:'),
                  ],
                  if (web != null) ...[
                    const SizedBox(height: 12),
                    _buildClickableRow(Icons.public, 'Website', web, 'https://'),
                  ],
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 12),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 15, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: Colors.grey.shade700),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                value,
                style: const TextStyle(fontSize: 14, height: 1.3),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildClickableRow(IconData icon, String label, String value, String uri) {
    return InkWell(
      onTap: () => _launchURL(uri),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Colors.blue.shade700),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.3,
                    color: Colors.blue,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 12, color: Colors.grey.shade400),
        ],
      ),
    );
  }

  void _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
