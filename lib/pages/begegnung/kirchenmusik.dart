import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../common/ui_components.dart';

class KirchenmusikPage extends StatefulWidget {
  const KirchenmusikPage({super.key});

  @override
  _KirchenmusikPageState createState() => _KirchenmusikPageState();
}

class _KirchenmusikPageState extends State<KirchenmusikPage> with SingleTickerProviderStateMixin {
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
            colors: [Colors.deepPurple.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(
              title: 'Kirchenmusik',
              color: Colors.deepPurple.shade700,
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  IconWithBackground(
                                    icon: Icons.music_note,
                                    color: Colors.deepPurple,
                                    size: 28,
                                  ),
                                  const SizedBox(width: 12),
                                  const Expanded(
                                    child: Text(
                                      'Kontakt',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              _buildContactRow(Icons.person, 'Dekanatskirchenmusikerin', 'Frau Helga Maria Lange'),
                              _buildContactRow(Icons.location_on, 'Adresse', 'Weidenauer Str. 24, 57078 Siegen'),
                              _buildClickableContact(Icons.phone, 'Tel.', '0160 4113355', 'tel:01604113355'),
                              _buildClickableContact(Icons.email, 'E-Mail', 'helga.maria.lange@t-online.de', 'mailto:helga.maria.lange@t-online.de'),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildModernExpansionCard(
                        'Aktuelles Halbjahresprogramm',
                        Icons.calendar_today,
                        Colors.blue,
                        'Informationen zum aktuellen Programm.',
                      ),
                      _buildModernExpansionCard(
                        'Choere',
                        Icons.people,
                        Colors.green,
                        'Uebersicht ueber Choere im Pastoralen Raum.',
                      ),
                      _buildModernExpansionCard(
                        'Konzerte, kirchenmusikalische Andachten',
                        Icons.event,
                        Colors.orange,
                        'Details zu Konzerten und Andachten.',
                      ),
                      _buildModernExpansionCard(
                        'Orgelspiel und Kantorendienst in den Gemeinden',
                        Icons.piano,
                        Colors.brown,
                        'Informationen zum Orgeldienst.',
                      ),
                      _buildModernExpansionCard(
                        'C-Kurse/Orgelunterricht',
                        Icons.school,
                        Colors.indigo,
                        'Angebote fuer Orgelunterricht und Kurse.',
                      ),
                      _buildModernExpansionCard(
                        'Klavierspiel und Gitarrenmusik in Gottesdiensten',
                        Icons.music_video,
                        Colors.teal,
                        'Musikalische Begleitung durch Klavier und Gitarre.',
                      ),
                      _buildModernExpansionCard(
                        'Foerderkreis Kirchenmusik St. Joseph Siegen-Weidenau e.V.',
                        Icons.volunteer_activism,
                        Colors.red,
                        'Informationen zum Foerderkreis.',
                      ),
                      _buildModernExpansionCard(
                        'Klangraum Kirche - Die Kirchenmusik im Erzbistum Paderborn',
                        Icons.church,
                        Colors.purple,
                        'Musikalische Initiativen im Erzbistum Paderborn.',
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

  Widget _buildContactRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Colors.deepPurple.shade700),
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
                  style: const TextStyle(fontSize: 15, height: 1.3),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClickableContact(IconData icon, String label, String value, String uri) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: InkWell(
        onTap: () => _launchURL(uri),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: Colors.deepPurple.shade700),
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
                      fontSize: 15,
                      height: 1.3,
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }

  Widget _buildModernExpansionCard(String title, IconData icon, Color color, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ModernCard(
        elevation: 3,
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          childrenPadding: const EdgeInsets.all(16),
          leading: IconWithBackground(icon: icon, color: color, size: 20),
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
              child: Text(
                content,
                style: const TextStyle(fontSize: 15, height: 1.5),
              ),
            ),
          ],
        ),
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
