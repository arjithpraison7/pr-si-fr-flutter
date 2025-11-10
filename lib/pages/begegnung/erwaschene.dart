import 'package:flutter/material.dart';
import '../../common/ui_components.dart';

class ErwachsenePage extends StatefulWidget {
  const ErwachsenePage({super.key});

  @override
  _ErwachsenePageState createState() => _ErwachsenePageState();
}

class _ErwachsenePageState extends State<ErwachsenePage> with SingleTickerProviderStateMixin {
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
              title: 'Erwachsene',
              color: Colors.teal.shade700,
              expandedHeight: 140,
            ),
            SliverToBoxAdapter(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      _buildGroupCard(
                        'KAB Katholische Arbeitnehmer-Bewegung',
                        Icons.work,
                        Colors.blue,
                        'Die KAB Deutschlands steht fuer die Gestaltung einer gerechten und solidarischen Gesellschaft...',
                      ),
                      _buildGroupCard(
                        'kfd - Katholische Frauengemeinschaft Deutschlands',
                        Icons.woman,
                        Colors.pink,
                        'Die kfd setzt sich fuer die Interessen von Frauen in Kirche, Politik und Gesellschaft ein...',
                      ),
                      _buildGroupCard(
                        'Kolping',
                        Icons.groups,
                        Colors.orange,
                        'Das Kolpingwerk Deutschland ist ein katholischer Sozialverband mit mehr als 225.000 Mitgliedern...',
                      ),
                      _buildGroupCard(
                        'Sozial engagierte Gruppen',
                        Icons.volunteer_activism,
                        Colors.green,
                        'Informationen zu Eine-Welt-Laden, Arbeitskreis Leprahilfe, Missionskreis und weiteren sozialen Gruppen...',
                      ),
                      _buildGroupCard(
                        'Choere',
                        Icons.music_note,
                        Colors.purple,
                        'Gesangverein Concordia 1882 Eiserfeld, Kammerchor Weidenau, Kirchenchor Hl. Kreuz/ St. Bonifatius und weitere...',
                      ),
                      _buildGroupCard(
                        'Gruppe "Come and See"',
                        Icons.public,
                        Colors.indigo,
                        'Internationale Gruppe zur Foerderung des Zusammenlebens und gemeinsamen Glaubens...',
                      ),
                      _buildGroupCard(
                        'Seniorenkreise/Seniorennachmittage',
                        Icons.elderly,
                        Colors.brown,
                        'Treffen und Aktivitaeten fuer Senioren in verschiedenen Pfarreien und Gemeinden...',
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

  Widget _buildGroupCard(String title, IconData icon, Color color, String description) {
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
                description,
                style: const TextStyle(fontSize: 15, height: 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
