import 'package:flutter/material.dart';
import '../../common/ui_components.dart';

class CaritativeEinrichtungenPage extends StatefulWidget {
  const CaritativeEinrichtungenPage({super.key});

  @override
  _CaritativeEinrichtungenPageState createState() => _CaritativeEinrichtungenPageState();
}

class _CaritativeEinrichtungenPageState extends State<CaritativeEinrichtungenPage> with SingleTickerProviderStateMixin {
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
              title: 'Caritative Einrichtungen',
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
                      _buildOrganizationCard(
                        'Atempause Huettental - Oekumenischer Entlastungsdienst e.V.',
                        Icons.spa,
                        Colors.blue,
                        'Details about Atempause Huettental...',
                      ),
                      _buildOrganizationCard(
                        'Caritas-Verband Siegen-Wittgenstein e.V.',
                        Icons.favorite,
                        Colors.red,
                        'Details about Caritas-Verband Siegen-Wittgenstein...',
                      ),
                      _buildOrganizationCard(
                        'Ambulante oekumenische Hospizhilfe',
                        Icons.health_and_safety,
                        Colors.purple,
                        'Details about Ambulante oekumenische Hospizhilfe...',
                      ),
                      _buildOrganizationCard(
                        'Caritas-Konferenzen der Pfarreien',
                        Icons.people_outline,
                        Colors.orange,
                        'Details about Caritas-Konferenzen...',
                      ),
                      _buildOrganizationCard(
                        'Katholische Ehe-, Familien- und Lebensberatung',
                        Icons.family_restroom,
                        Colors.green,
                        'Details about Katholische Ehe-, Familien- und Lebensberatung...',
                      ),
                      _buildOrganizationCard(
                        'Malteser Hilfsdienst e.V.',
                        Icons.local_hospital,
                        Colors.indigo,
                        'Details about Malteser Hilfsdienst...',
                      ),
                      _buildOrganizationCard(
                        'MMM - Malteser Medizin fuer Menschen ohne Krankenversicherung',
                        Icons.medical_services,
                        Colors.teal,
                        'Details about MMM - Malteser Medizin...',
                      ),
                      _buildOrganizationCard(
                        'Sozialdienst katholischer Frauen e.V. Siegen',
                        Icons.volunteer_activism,
                        Colors.pink,
                        'Details about Sozialdienst katholischer Frauen...',
                      ),
                      _buildOrganizationCard(
                        'Telefonseelsorge',
                        Icons.phone_in_talk,
                        Colors.brown,
                        'Details about Telefonseelsorge...',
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

  Widget _buildOrganizationCard(String title, IconData icon, Color color, String details) {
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
                details,
                style: const TextStyle(fontSize: 15, height: 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
