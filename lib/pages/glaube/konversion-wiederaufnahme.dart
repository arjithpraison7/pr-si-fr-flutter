import 'package:flutter/material.dart';
import '../../common/ui_components.dart';

class KonversionWiederaufnahmePage extends StatefulWidget {
  @override
  _KonversionWiederaufnahmePageState createState() => _KonversionWiederaufnahmePageState();
}

class _KonversionWiederaufnahmePageState extends State<KonversionWiederaufnahmePage> with SingleTickerProviderStateMixin {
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
            colors: [Colors.indigo.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(
              title: 'Konversion & Wiederaufnahme',
              color: Colors.indigo.shade700,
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
                          'assets/images/PRSF_Konversion_Wiederaufnahme.jpg',
                          width: double.infinity,
                          height: 200,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 200,
                              decoration: BoxDecoration(
                                color: Colors.indigo.shade100,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(Icons.door_front_door, size: 80, color: Colors.indigo.shade300),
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
                                    icon: Icons.person_add,
                                    color: Colors.indigo.shade700,
                                  ),
                                  const SizedBox(width: 12),
                                  const Expanded(
                                    child: Text(
                                      'Konversion - Uebertritt',
                                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                "Sie sind getauft - damit gehoeren Sie zur Gemeinschaft der Christen. Es kann Gruende geben, aus denen heraus orthodoxe oder evangelische Christen darum bitten, in die Katholische Kirche aufgenommen zu werden: z.B. Familie und Freunde, die in der Katholischen Kirche beheimatet sind, Freude an der katholischen Liturgie und den Sakramenten, Unterschiede in der Bewertung ethischer und gesellschaftlicher Fragen.",
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                "Wenn Sie den Wunsch verspueren katholisch zu werden, nehmen Sie Kontakt mit dem zustaendigen Pfarrer oder einem Seelsorger Ihrer Wahl auf. In einem Gespraech koennen Sie erzaehlen, wie es zu Ihrem Wunsch, katholisch zu werden, gekommen ist, und gemeinsam ueberlegen, wie Ihr Weg in die katholische Kirche aussehen kann.",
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
                                    icon: Icons.home,
                                    color: Colors.green.shade700,
                                  ),
                                  const SizedBox(width: 12),
                                  const Expanded(
                                    child: Text(
                                      'Wiedereintritt',
                                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                "Sie wurden katholisch getauft, sind aber in einer Phase Ihres Lebens aus der Katholischen Kirche ausgetreten. Wir freuen uns, wenn Sie - aus welchen Motiven auch immer - einen neuen Bezug zum Glauben und zur Kirche gefunden haben und den Weg zurueck in die kirchliche Gemeinschaft suchen.",
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                "Nehmen Sie Kontakt auf mit dem zustaendigen Pfarrer oder einem Seelsorger oder einer Seelsorgerin Ihrer Wahl und besprechen Sie gemeinsam Ihr Anliegen und alle Fragen zum Wiedereintritt.",
                                style: TextStyle(fontSize: 15, height: 1.5),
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
