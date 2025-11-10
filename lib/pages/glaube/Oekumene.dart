import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../common/ui_components.dart';

class OekumenePage extends StatefulWidget {
  @override
  _OekumenePageState createState() => _OekumenePageState();
}

class _OekumenePageState extends State<OekumenePage> with SingleTickerProviderStateMixin {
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
            colors: [Colors.teal.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(
              title: 'Oekumene',
              color: Colors.teal.shade700,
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
                          'assets/images/PRSF_Oekumene.jpg',
                          width: double.infinity,
                          height: 200,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 200,
                              decoration: BoxDecoration(
                                color: Colors.teal.shade100,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(Icons.handshake, size: 80, color: Colors.teal.shade300),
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
                            children: const [
                              Text(
                                "In Deutschland ist eine grosse Zahl christlicher Kirchen zu Hause. Im Glauben an den dreieinigen Gott sind katholische, evangelische und orthodoxe Christen miteinander verbunden. Deshalb halten sie untereinander Kontakt, fuehren theologische Dialoge und arbeiten auf verschiedene Weise zusammen.",
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              SizedBox(height: 12),
                              Text(
                                "Auch in unserem pastoralen Raum Siegen-Freudenberg gibt es unter den verschiedenen Konfessionen vielfaeltige Kontakte und Begegnungen. Die Zusammenarbeit mit den verschiedenen Kirchen und Gemeinden, besonders auch mit den Seelsorge- und Pfarrteams ist gut. Durch persoenliche Treffen und gemeinsame oekumenische Gottesdienste haben sich die verschiedenen Kirchen schaetzen gelernt.",
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              SizedBox(height: 12),
                              Text(
                                "Die Innenstadtgemeinden in Siegen treffen sich z.B. regelmaessig im 'oekumenischen Arbeitskreis'. Vertreter des Dekanates sind Mitglieder der Arbeitsgemeinschaft Christlicher Kirchen (ACK) auf Ortsebene. Vertreter in diesem Kreis kommen aus unserem Pastoralen Raum. Es sind zurzeit Herr Erhard Kretschmer und Pfarrer i.R. Wolfgang Winkelmann. Beide sind auch Mitglieder der Oekumene-Kommission des Erzbistums Paderborn. Diese beraet den Erzbischof in oekumenischen Fragen. Viele Ehrenamtliche engagieren sich in der Oekumene hier vor Ort.",
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              SizedBox(height: 12),
                              Text(
                                "Oekumene ist fuer die Zukunft der Kirchen ein wichtiger Pfeiler. Gemeinsam sollten wir uns im Glauben staerken und neue Wege in der Oekumene vor Ort gehen. Um zu ueberwinden, was die Kirchen noch trennt, sollten wir Schritte zur Einheit wagen - auch in Zukunft.",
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
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  IconWithBackground(
                                    icon: Icons.person,
                                    color: Colors.teal.shade700,
                                  ),
                                  const SizedBox(width: 12),
                                  const Expanded(
                                    child: Text(
                                      'Ansprechpartner fuer die Oekumene',
                                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                "Pfarrer i.R. Geistl. Rat Wolfgang Winkelmann",
                                style: TextStyle(fontSize: 15),
                              ),
                              const SizedBox(height: 8),
                              InkWell(
                                onTap: () => _launchPhone("02713307713"),
                                child: Row(
                                  children: [
                                    Icon(Icons.phone, size: 18, color: Colors.grey.shade600),
                                    const SizedBox(width: 8),
                                    Text(
                                      "Tel. 0271 3307713",
                                      style: TextStyle(
                                        color: Colors.blue.shade700,
                                        decoration: TextDecoration.underline,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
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
                                    icon: Icons.event,
                                    color: Colors.purple.shade600,
                                  ),
                                  const SizedBox(width: 12),
                                  const Expanded(
                                    child: Text(
                                      'Oekumenische Begegnungen',
                                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                "Mit den evangelischen Nachbargemeinden pflegen wir gute oekumenische Kontakte. Hier einige Beispiele:",
                                style: TextStyle(fontSize: 15, height: 1.5),
                              ),
                              const SizedBox(height: 12),
                              _buildBulletPoint("Oekumenische Bibelwoche"),
                              _buildBulletPoint("Oekumenischer Gottesdienst am Pfingstmontag"),
                              _buildBulletPoint("Oekumenischer Gottesdienst am Buss- und Bettag"),
                              _buildBulletPoint("Oekumenisches Kinderfest"),
                              _buildBulletPoint("Oekumenischer Martinszug"),
                              _buildBulletPoint("Oekumenische Dienstgespraeche"),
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
      padding: const EdgeInsets.only(left: 16, bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(" ", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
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

  void _launchPhone(String phoneNumber) async {
    final Uri uri = Uri(scheme: "tel", path: phoneNumber);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not launch ';
    }
  }
}
