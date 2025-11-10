import 'package:flutter/material.dart';
import '../../common/ui_components.dart';

class EhrenamtPage extends StatefulWidget {
  const EhrenamtPage({super.key});

  @override
  _EhrenamtPageState createState() => _EhrenamtPageState();
}

class _EhrenamtPageState extends State<EhrenamtPage> with SingleTickerProviderStateMixin {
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
            colors: [Colors.orange.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(
              title: 'Ehrenamt',
              color: Colors.orange.shade700,
              expandedHeight: 140,
            ),
            SliverToBoxAdapter(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          'assets/images/PRSF_Ehrenamt.jpg',
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 200,
                              decoration: BoxDecoration(
                                color: Colors.orange.shade100,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(Icons.volunteer_activism, size: 80, color: Colors.orange.shade300),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 20),
                      ModernCard(
                        elevation: 4,
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Row(
                                children: [
                                  IconWithBackground(
                                    icon: Icons.groups,
                                    color: Colors.orange,
                                    size: 28,
                                  ),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      'Ehrenamtliches Engagement',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 20),
                              Text(
                                'Sie sind aus dem Leben der Gemeinden im Pastoralen Raum Siegen-Freudenberg nicht wegzudenken: Menschen, die sich ehrenamtlich engagieren. Sie sorgen, gemeinsam mit den hauptamtlichen Mitarbeiterinnen und Mitarbeitern, fuer ein ausgewogenes und vielfaeltiges Leben in den Gemeinden und Einrichtungen unseres Pastoralen Raumes.',
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              SizedBox(height: 16),
                              Text(
                                'Die Moeglichkeiten des Engagements sind dabei sehr breit gefaechert. Jede und jeder soll bei der Einbringung der je eigenen Charismen und Begabungen unterstuetzt und gefoerdert werden. In einem gemeinsamen Miteinander von Ehrenamt und Hauptamt kann und wird das kirchliche Leben in unserem Pastoralen Raum in eine gute Zukunft gefuehrt.',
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
                            children: const [
                              Row(
                                children: [
                                  IconWithBackground(
                                    icon: Icons.lightbulb_outline,
                                    color: Colors.amber,
                                    size: 28,
                                  ),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      'Zukunftsbild',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Text(
                                'Im "Zukunftsbild" des Erzbistums Paderborn heisst es: "Ehrenamtliches Engagement kann eine Moeglichkeit sein, die eigenen Talente zu entfalten und auf diese Weise der eigenen Berufung nachzuspueren und diese zu entdecken. Dazu gehoert, dass sie ihre eigene Kreativitaet, Vorstellungen und Beduerfnisse realisieren und Verantwortung uebernehmen wollen.',
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              SizedBox(height: 16),
                              Text(
                                'Der Pastorale Raum Siegen-Freudenberg moechte dafuer die Moeglichkeiten und die Unterstuetzung anbieten.',
                                style: TextStyle(
                                  fontSize: 15,
                                  height: 1.5,
                                  fontWeight: FontWeight.w500,
                                ),
                                textAlign: TextAlign.justify,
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
