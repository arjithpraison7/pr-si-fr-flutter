import 'package:flutter/material.dart';
import '../../common/ui_components.dart';

class SeelsorgeInAnderenSprachenPage extends StatefulWidget {
  const SeelsorgeInAnderenSprachenPage({super.key});

  @override
  _SeelsorgeInAnderenSprachenPageState createState() => _SeelsorgeInAnderenSprachenPageState();
}

class _SeelsorgeInAnderenSprachenPageState extends State<SeelsorgeInAnderenSprachenPage> with SingleTickerProviderStateMixin {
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
            colors: [Colors.lightGreen.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(
              title: 'Seelsorge in anderen Sprachen',
              color: Colors.lightGreen.shade700,
              expandedHeight: 140,
            ),
            SliverToBoxAdapter(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      _buildCommunityCard(
                        'Polnische Katholische Mission (PKM)',
                        Icons.flag,
                        Colors.red,
                        'Details about Polnische Katholische Mission...',
                      ),
                      _buildCommunityCard(
                        'Katholisch Kroatische Mission (KKM)',
                        Icons.flag,
                        Colors.blue,
                        'Details about Katholisch Kroatische Mission...',
                      ),
                      _buildCommunityCard(
                        'Spanischsprachige Gemeinde Siegerland e.V.',
                        Icons.flag,
                        Colors.orange,
                        'Details about Spanischsprachige Gemeinde Siegerland...',
                      ),
                      _buildCommunityCard(
                        'Stelle Chiare e.V. - Foerderverein der italienischen Kultur',
                        Icons.flag,
                        Colors.green,
                        'Details about Stelle Chiare e.V. - Foerderverein der italienischen Kultur...',
                      ),
                      _buildCommunityCard(
                        'Ukrainische Gemeinde',
                        Icons.flag,
                        Colors.yellow,
                        'Details about Ukrainische Gemeinde...',
                      ),
                      _buildCommunityCard(
                        'Aramaeische Gemeinde',
                        Icons.flag,
                        Colors.purple,
                        'Details about Aramaeische Gemeinde...',
                      ),
                      _buildCommunityCard(
                        'Albanische Gemeinde',
                        Icons.flag,
                        Colors.redAccent,
                        'Details about Albanische Gemeinde...',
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

  Widget _buildCommunityCard(String title, IconData icon, Color color, String details) {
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
