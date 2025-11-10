import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../common/ui_components.dart';

class TodUndTrauerPage extends StatefulWidget {
  @override
  _TodUndTrauerPageState createState() => _TodUndTrauerPageState();
}

class _TodUndTrauerPageState extends State<TodUndTrauerPage> with SingleTickerProviderStateMixin {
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

  void _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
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
            colors: [Colors.blueGrey.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(
              title: 'Tod und Trauer',
              color: Colors.blueGrey.shade700,
              expandedHeight: 140,
            ),
            SliverToBoxAdapter(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          'assets/images/PRSF_Caritative_Einrichtungen.jpg',
                          width: double.infinity,
                          height: 200,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 200,
                              decoration: BoxDecoration(
                                color: Colors.blueGrey.shade100,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(Icons.favorite, size: 80, color: Colors.blueGrey.shade300),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 24),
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
                                    icon: Icons.church,
                                    color: Colors.blueGrey.shade700,
                                  ),
                                  const SizedBox(width: 12),
                                  const Expanded(
                                    child: Text(
                                      "Beisetzung",
                                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                "Nach dem Tod eines Menschen muessen Sie als Angehoerige oder Angehoeriger trotz Ihrer Trauer Entscheidungen treffen. "
                                "Sobald Sie ein Bestattungsunternehmen beauftragt haben, wird der Bestatter Ihnen viele Aufgaben weitestgehend abnehmen. "
                                "Dazu gehoeren anstehende Behoerdengaenge, die Organisation der Beisetzung und die Information Ihrer Kirchengemeinde ueber Ihren Trauerfall.",
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                "Ein Priester, ein Diakon, eine Gemeindereferentin Ihrer zustaendigen Pfarrei oder eine ehrenamtliche Person, die durch den Bischof mit dem Begrabnisdienst beauftragt wurde, "
                                "wird ein Kondolenzgespraech mit Ihnen vereinbaren, um die Einzelheiten der Trauerfeier mit Ihnen zu besprechen. "
                                "Erzaehlen Sie von der oder dem Verstorbenen, damit die Traueransprache persoenliche und vertraute Elemente enthaelt. "
                                "Auch Liederwuensche, musikalische Begleitung oder Ihre eigenen Texte koennen Sie besprechen.",
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                "Vor oder nach einer Erdbestattung oder Urnenbeisetzung auf einem der Friedhoefe, in einem Friedwald oder Bestattungswald oder einer Urnenbestattung im Kolumbarium "
                                "wird in der Kirche ein Seelenamt (Requiem) gefeiert. Falls keine Messe gewuenscht wird, findet eine Trauerfeier in einer Friedhofskapelle statt.",
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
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
                                    icon: Icons.favorite,
                                    color: Colors.pink.shade400,
                                  ),
                                  const SizedBox(width: 12),
                                  const Expanded(
                                    child: Text(
                                      "Trauer und Trauerarbeit",
                                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                "Trauer ist eine ganz normale Reaktion. Angesichts des Verlustes und der Trauer um einen lieben Menschen fuehlt sich unsere Gesellschaft aber oft hilflos. "
                                "Bekannte und Freunde ziehen sich zurueck, weil sie unsicher im Umgang mit Trauernden sind.",
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                "Der trauernde Mensch fuehlt sich verlassen, allein und unverstanden und weiss seine Gefuehle selbst nicht einzuordnen. "
                                "Da ist der grosse Verlust, ein Schmerz, der alles ueberwaeltigt. Und doch geht das Leben weiter, auch wenn einem die Trauer immer wieder sehr nahe kommt.",
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                "Trauerarbeit ist ein individueller Weg. Wenn Sie in Ihrer Trauer Hilfe suchen, sind Sie herzlich eingeladen:",
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              const SizedBox(height: 8),
                              _buildBulletPoint("zu Gespraechen mit Seelsorgerinnen und Seelsorgern"),
                              _buildBulletPoint("zu Gedenkgottesdiensten"),
                              _buildBulletPoint("zu Trauergruppen"),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const SectionHeader(
                        title: 'Kontakte',
                        icon: Icons.contact_phone,
                        color: Colors.blueGrey,
                      ),
                      const SizedBox(height: 12),
                      ModernCard(
                        elevation: 3,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  IconWithBackground(
                                    icon: Icons.church,
                                    color: Colors.blueGrey.shade700,
                                  ),
                                  const SizedBox(width: 12),
                                  const Expanded(
                                    child: Text(
                                      'Trauerpastoral Kolumbarium',
                                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              _buildContactItem(Icons.phone, '0271 77006233', () => _launchURL("tel:027177006233")),
                              _buildContactItem(Icons.email, 'Trauerpastoral.kolumbarium@pr-si-fr.de', () => _launchURL("mailto:Trauerpastoral.kolumbarium@pr-si-fr.de")),
                              _buildContactItem(Icons.language, 'www.kolumbariumskirche-siegen.de', () => _launchURL("https://www.kolumbariumskirche-siegen.de")),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      ModernCard(
                        elevation: 3,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  IconWithBackground(
                                    icon: Icons.people,
                                    color: Colors.orange.shade700,
                                  ),
                                  const SizedBox(width: 12),
                                  const Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Caritasverband Siegen',
                                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                        ),
                                        Text(
                                          'Trauerbegleitung - Trauercafe',
                                          style: TextStyle(fontSize: 13, color: Colors.grey),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              _buildContactItem(Icons.phone, '0271 23602-67', () => _launchURL("tel:02712360267")),
                              _buildContactItem(Icons.phone, '0160 99494056', () => _launchURL("tel:016099494056")),
                              _buildContactItem(Icons.email, 'koordination-hospizarbeit@caritas-siegen.de', () => _launchURL("mailto:koordination-hospizarbeit@caritas-siegen.de")),
                              _buildContactItem(Icons.language, 'Weitere Informationen', () => _launchURL("https://www.caritas-siegen.de/angebote/menschen-am-lebensende/#Trauerbegleitung")),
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

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 15, height: 1.5)),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 15, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem(IconData icon, String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Row(
          children: [
            Icon(icon, size: 18, color: Colors.grey.shade600),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.blue.shade700,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }
}
