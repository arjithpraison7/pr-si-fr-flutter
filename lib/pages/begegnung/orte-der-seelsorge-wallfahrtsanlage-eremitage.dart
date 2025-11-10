import 'package:flutter/material.dart';
import '../../common/ui_components.dart';

class WallfahrtsanlageEremitagePage extends StatefulWidget {
  const WallfahrtsanlageEremitagePage({super.key});

  @override
  _WallfahrtsanlageEremitagePageState createState() => _WallfahrtsanlageEremitagePageState();
}

class _WallfahrtsanlageEremitagePageState extends State<WallfahrtsanlageEremitagePage> with SingleTickerProviderStateMixin {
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
            colors: [Colors.green.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(title: 'Wallfahrtsanlage Eremitage', color: Colors.green.shade700, expandedHeight: 140),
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
                                  IconWithBackground(icon: Icons.church, color: Colors.green, size: 28),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text('Die Eremitage - ein Ort mit Tradition', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Text(
                                'Vier Kilometer ausserhalb Siegens liegt an der B 54 in Richtung Wilnsdorf die kleine, der Mutter Gottes geweihte Wallfahrtskapelle Eremitage, welche im Jahre 1684 im Auftrag der Siegener Jesuiten erbaut und von Bruder Anton Huelse als sogenannte Rotunde konzipiert wurde. Sie ist Nachfolgerin einer im Dreissigjaehrigen Krieg zerstoerten Marienkapelle, welche einst zwischen Roedgen und Oberdielfen bestand.',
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
                              Text('Historische Bedeutung', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(
                                'Unter der Kuppel der Kapelle Eremitage befindet sich seit 1707 das Grab des vier Jahre zuvor in jugendlichem Alter verstorbenen letzten katholischen Erbprinzen Franz Joseph zu Nassau-Siegen, Sohn des Fuersten Wilhelm Hyazinth. Zunaechst wurde die Kapelle von dem Jesuitenbruder Konrad Manz (+1733) betreut, der dort als Eremit lebte, woraus sich der Name \'Eremitage\' ergab. Sein Grab befindet sich nahe dem Heiligenhaeuschen mit der Figur des hl. Ignatius von Loyola.',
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
                              Text('Der Barockaltar', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(
                                'Der Barockaltar der Gnadenkapelle stammt aus dem Jahre 1736 und befand sich urspruenglich in der Klosterkirche Dalheim. Er gelangte im Jahre 1961 an den jetzigen Standort, wo traditionell jeden Donnerstag um 15.00 Uhr die hl. Messe gefeiert wird.',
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
                              Text('Zentrum christlichen Lebens', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(
                                'Die Kreuzweganlage hinter der Kapelle wurde auf Initiative von Pfarrer Ochse bis 1933 als ein Zentrum fuer die Siegerlaender Katholiken errichtet. Bis heute finden dort Gottesdienste wie Kreuzweg- und Maiandachten, die KAB-Familienwallfahrt und Prozessionen an Karfreitag sowie zu Maria-Heimsuchung am Sonntag nach dem 2. Juli statt.',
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
                              Text('Ein Ankerplatz fuer die Seele', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 12),
                              Text(
                                'Von 1953 bis 2014 bereicherte der Konvent der Klarissen das geistliche Leben auf der Eremitage. Die Schwestern zogen 1966 in ein neu erbautes Kloster, welches nach dessen Aufloesung zunaechst Gefluechtete beherbergte. 2018 wurde dort das Marien Hospiz und ein geistliches Zentrum eroeffnet.',
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              SizedBox(height: 12),
                              Text(
                                'Seit 1993 befindet sich zudem eine Caritas-Tagespflegeeinrichtung in den Gebaeuden neben der Kapelle. Schon vor und nach dem Zweiten Weltkrieg fuehrte die Caritas St. Marien auf dem Gelaende Stadtranderholungen fuer Muetter und Kinder durch. So ist die Eremitage seit vielen Generationen ein Zentrum christlichen Lebens, ein Ort caritativer Begegnung und ein Ankerplatz fuer die Seele.',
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
                                  IconWithBackground(icon: Icons.location_on, color: Colors.green, size: 24),
                                  SizedBox(width: 12),
                                  Text('Kontakt', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                ],
                              ),
                              SizedBox(height: 16),
                              Text('Wallfahrtsanlage Eremitage', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                              SizedBox(height: 8),
                              Text('Eremitage 11, 57234 Wilnsdorf-Roedgen', style: TextStyle(fontSize: 15)),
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
