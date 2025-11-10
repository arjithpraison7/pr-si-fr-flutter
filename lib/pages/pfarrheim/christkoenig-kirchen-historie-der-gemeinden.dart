import 'package:flutter/material.dart';
import '../../common/ui_components.dart';

class ChristkoenigKirchenHistorieDerGemeinden extends StatefulWidget {
  const ChristkoenigKirchenHistorieDerGemeinden({super.key});

  @override
  _ChristkoenigKirchenHistorieDerGemeindenState createState() => _ChristkoenigKirchenHistorieDerGemeindenState();
}

class _ChristkoenigKirchenHistorieDerGemeindenState extends State<ChristkoenigKirchenHistorieDerGemeinden> with SingleTickerProviderStateMixin {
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
            colors: [Colors.red.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(title: 'Kirchen und Historie - Christkoenig', color: Colors.red.shade700, expandedHeight: 140),
            SliverToBoxAdapter(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      ModernCard(
                        elevation: 4,
                        child: ExpansionTile(
                          title: const Text('St. Peter und Paul, Siegen', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text('Adresse: Peter-Paul-Str. 9, 57074 Siegen', style: TextStyle(fontSize: 15)),
                                  Text('Oeffnungszeiten: zu den Gottesdienstzeiten und taeglich von 9.00 Uhr - 18.00 Uhr', style: TextStyle(fontSize: 15)),
                                  SizedBox(height: 12),
                                  Text('In den 20er und 30er Jahren des 20. Jahrhunderts war, bedingt durch die Industrialisierung und den Bau der Kasernen, die Einwohnerzahl der Stadt Siegen und damit auch die Zahl der Katholiken von St. Marien rapide gestiegen.', style: TextStyle(fontSize: 15, height: 1.5)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      ModernCard(
                        elevation: 4,
                        child: ExpansionTile(
                          title: const Text('Heilig-Geist-Kirche, Seelbach', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text('Adresse: Bubergstr. 83, 57074 Siegen-Seelbach', style: TextStyle(fontSize: 15)),
                                  Text('Oeffnungszeiten: zu den Gottesdienstzeiten', style: TextStyle(fontSize: 15)),
                                  SizedBox(height: 12),
                                  Text('In den Nachkriegsjahren zogen viele Vertriebene und Fluechtlinge katholischen Glaubens nach Trupbach und Seelbach. Die neue Kirche wurde 1967 geweiht und unter das Patronat des Heiligen Geistes gestellt.', style: TextStyle(fontSize: 15, height: 1.5)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      ModernCard(
                        elevation: 4,
                        child: ExpansionTile(
                          title: const Text('St. Lukas, Fischbacherberg', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text('Adresse: Gleiwitzer Str. 38, 57072 Siegen', style: TextStyle(fontSize: 15)),
                                  Text('Oeffnungszeiten: voruebergehend geschlossen', style: TextStyle(fontSize: 15)),
                                  SizedBox(height: 12),
                                  Text('Nach dem 2. Weltkrieg wurde eine ehemalige Kaserne mit Fluechtlingen und Ausgebombten belegt. Bereits 1946 wurde an Heiligabend die erste Messe in einem Behelfsraum gefeiert.', style: TextStyle(fontSize: 15, height: 1.5)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      ModernCard(
                        elevation: 4,
                        child: ExpansionTile(
                          title: const Text('St. Marien, Eiserfeld', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text('Adresse: Eichertstr. 7, 57080 Siegen-Eiserfeld', style: TextStyle(fontSize: 15)),
                                  Text('Oeffnungszeiten: zu den Gottesdienstzeiten', style: TextStyle(fontSize: 15)),
                                  SizedBox(height: 12),
                                  Text('Im Jahr 1836 wurden erstmals katholische Christen in Eiserfeld erwaehnt. Zur Andacht und Christenlehre trafen sie sich zunaechst in Privathaushalten und ab 1858 dann in der neu errichteten Kapellenschule.', style: TextStyle(fontSize: 15, height: 1.5)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      ModernCard(
                        elevation: 4,
                        child: ExpansionTile(
                          title: const Text('St. Liborius, Niederschelden', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text('Adresse: Maccostr. 11, 57080 Siegen-Niederschelden', style: TextStyle(fontSize: 15)),
                                  Text('Oeffnungszeiten: zu den Gottesdienstzeiten', style: TextStyle(fontSize: 15)),
                                  SizedBox(height: 12),
                                  Text('Bis 1946 gehoerten die wenigen katholischen Buerger von Niederschelden zur Pfarrgemeinde St. Marien Eiserfeld. Nach dem Krieg wuchs die Gemeinde stark, und 1956 wurde die Kuratie Niederschelden zur Pfarrvikarie erhoben.', style: TextStyle(fontSize: 15, height: 1.5)),
                                ],
                              ),
                            ),
                          ],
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
