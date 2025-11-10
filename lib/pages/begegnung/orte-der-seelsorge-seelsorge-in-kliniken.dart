import 'package:flutter/material.dart';
import '../../common/ui_components.dart';

class SeelsorgeInKliniken extends StatefulWidget {
  const SeelsorgeInKliniken({super.key});

  @override
  _SeelsorgeInKlinikenState createState() => _SeelsorgeInKlinikenState();
}

class _SeelsorgeInKlinikenState extends State<SeelsorgeInKliniken> with SingleTickerProviderStateMixin {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.lightBlue.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(title: 'Seelsorge in Kliniken', color: Colors.lightBlue.shade700, expandedHeight: 140),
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
                                  IconWithBackground(icon: Icons.local_hospital, color: Colors.lightBlue, size: 28),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text('Seelsorge in Kliniken', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Text(
                                'Betritt man die Kapelle, so wirkt sie zunaechst dunkel, fast abweisend. Es wird angedeutet, dass eben nicht alles im Leben hell ist; schwere Krankheiten werden in dem Haus durchlitten.',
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
                              Text('Die Kapelle - Ein Ort der Hoffnung', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(
                                'Das Dunkel wird zerrissen von der leuchtend weissen Altarwand, die nach oben hin immer breiter und ausladender wird und schliesslich in der strahlend weissen Decke aufgeht. Dabei ist sie nicht einfach glatt, vielmehr kann man in ihr eine Vielzahl verschiedener, ineinander verschachtelter Kreuze entdecken. Sie stehen dafuer, dass das Wort Jesu von der Kreuzaufnahme und der Nachfolge nicht niederdruecken moechte, sondern Mut schenken will. Gottes Verheissungen sind nicht dunkle Bilder, sondern lichtvolle Zusagen.',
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
                              Text('Das Bronzekreuz', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(
                                'Das Bronzekreuz ueber dem Altar zeigt keinen leidenden Jesus, sondern den schon von Gott erhoehten Christus. Seine ausgestreckten Arme scheinen die Besucher der Kapelle umgreifen und in seine Gemeinschaft einladen zu wollen.',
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
                              Text('Die Glaswand', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(
                                'Es lohnt sich ein Blick zur Glaswand auf der rechten Seite. Dargestellt ist Maria, die vom Engel Gabriel die Botschaft erhaelt, dass ihr ein Sohn geschenkt wird. Betrachtet man diese Wand tagsueber von aussen, so wirkt sie unscheinbar und farblos. Erst vom Inneren der Kapelle erschliesst sich die bunte Farbenvielfalt, die umso leuchtender ist, je mehr die Sonne in die Kapelle scheint. Abends ist es genau umgekehrt: Die Kapelle als Gebetsraum strahlt erhoeht wie ein Leuchtfeuer aus dem Krankenhaus hinaus.',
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
                              Text('Ein Ort der Begegnung', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(
                                'Noch viele andere Dinge kann der Betrachter in der Kapelle entdecken: Den Kreuzweg mit der 15. Station des Auferstandenen, die vom Leiden und Mitleiden sprechende Pieta, den Tabernakel als Aufbewahrungsort der Eucharistie, in dem sich das eigene Gesicht widerspiegelt. Die Kapelle ist ein Ort der Begegnung, der Begegnung mit Gott.',
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              SizedBox(height: 16),
                              Align(
                                alignment: Alignment.centerRight,
                                child: Text('Dr. Christian Stoffers', style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic)),
                              ),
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
