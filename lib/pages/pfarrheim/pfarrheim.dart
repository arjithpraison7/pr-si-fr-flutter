import 'package:flutter/material.dart';
import '../../common/ui_components.dart';
import 'pastoraler-raum-entstehung.dart';
import 'pastoraler-raum-gremien.dart';
import 'st-johannes-der-taeufer-kirchen-historie-der-gemeinden.dart';
import 'st-johannes-der-taeufer-gremien.dart';
import 'st-johannes-der-taeufer-gruppen-verbaende.dart';
import 'heilige-familie-gremien.dart';
import 'heilige-familie-gruppen-verbaende.dart';
import 'heilige-familie-kirchen-historie-der-gemeinden.dart';
import 'christkoenig-gremien.dart';
import 'christkoenig-gruppen-verbaende.dart';
import 'christkoenig-kirchen-historie-der-gemeinden.dart';

class PfarrheimPage extends StatefulWidget {
  const PfarrheimPage({super.key});

  @override
  _PfarrheimPageState createState() => _PfarrheimPageState();
}

class _PfarrheimPageState extends State<PfarrheimPage> with SingleTickerProviderStateMixin {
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
              title: 'Pfarrheim',
              color: Colors.indigo.shade700,
              expandedHeight: 140,
            ),
            SliverToBoxAdapter(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const SectionHeader(
                        title: 'Pastoraler Raum',
                        icon: Icons.church,
                        color: Colors.indigo,
                      ),
                      const SizedBox(height: 12),
                      _buildNavigationCard(
                        'Entstehung',
                        'Geschichte und Entwicklung des Pastoralen Raums',
                        Icons.history_edu,
                        Colors.blue,
                        () => Navigator.push(context, MaterialPageRoute(builder: (context) => PastoralerRaumEntstehung())),
                      ),
                      _buildNavigationCard(
                        'Gremien',
                        'Pfarreirat und weitere Gremien',
                        Icons.groups,
                        Colors.green,
                        () => Navigator.push(context, MaterialPageRoute(builder: (context) => PastoralerRaumGremien())),
                      ),
                      const SizedBox(height: 24),
                      const SectionHeader(
                        title: 'St. Johannes der Taeufer',
                        icon: Icons.church,
                        color: Colors.purple,
                      ),
                      const SizedBox(height: 12),
                      _buildNavigationCard(
                        'Kirchen & Historie der Gemeinden',
                        'Geschichte und Kirchen der Pfarrei',
                        Icons.account_balance,
                        Colors.purple,
                        () => Navigator.push(context, MaterialPageRoute(builder: (context) => StJohannesDerTaeuferKirchenHistorie())),
                      ),
                      _buildNavigationCard(
                        'Gremien',
                        'Kirchenvorstand und Pfarreirat',
                        Icons.how_to_vote,
                        Colors.deepPurple,
                        () => Navigator.push(context, MaterialPageRoute(builder: (context) => StJohannesDerTaeuferGremien())),
                      ),
                      _buildNavigationCard(
                        'Gruppen & Verbaende',
                        'Gemeinschaften und Vereine',
                        Icons.people,
                        Colors.deepPurple.shade300,
                        () => Navigator.push(context, MaterialPageRoute(builder: (context) => StJohannesDerTaeuferGruppenVerbaende())),
                      ),
                      const SizedBox(height: 24),
                      const SectionHeader(
                        title: 'Christkoenig',
                        icon: Icons.church,
                        color: Colors.orange,
                      ),
                      const SizedBox(height: 12),
                      _buildNavigationCard(
                        'Kirchen & Historie der Gemeinden',
                        'Geschichte und Kirchen der Pfarrei',
                        Icons.account_balance,
                        Colors.orange,
                        () => Navigator.push(context, MaterialPageRoute(builder: (context) => ChristkoenigKirchenHistorieDerGemeinden())),
                      ),
                      _buildNavigationCard(
                        'Gremien',
                        'Kirchenvorstand und Pfarreirat',
                        Icons.how_to_vote,
                        Colors.deepOrange,
                        () => Navigator.push(context, MaterialPageRoute(builder: (context) => ChristkoenigGremien())),
                      ),
                      _buildNavigationCard(
                        'Gruppen & Verbaende',
                        'Gemeinschaften und Vereine',
                        Icons.people,
                        Colors.amber,
                        () => Navigator.push(context, MaterialPageRoute(builder: (context) => ChristkoenigGruppenVerbaende())),
                      ),
                      const SizedBox(height: 24),
                      const SectionHeader(
                        title: 'Heilige Familie',
                        icon: Icons.church,
                        color: Colors.teal,
                      ),
                      const SizedBox(height: 12),
                      _buildNavigationCard(
                        'Kirchen & Historie der Gemeinden',
                        'Geschichte und Kirchen der Pfarrei',
                        Icons.account_balance,
                        Colors.teal,
                        () => Navigator.push(context, MaterialPageRoute(builder: (context) => HeiligeFamilieKirchenHistorieDerGemeinden())),
                      ),
                      _buildNavigationCard(
                        'Gremien',
                        'Kirchenvorstand und Pfarreirat',
                        Icons.how_to_vote,
                        Colors.cyan,
                        () => Navigator.push(context, MaterialPageRoute(builder: (context) => HeiligeFamilieGremien())),
                      ),
                      _buildNavigationCard(
                        'Gruppen & Verbaende',
                        'Gemeinschaften und Vereine',
                        Icons.people,
                        Colors.lightBlue,
                        () => Navigator.push(context, MaterialPageRoute(builder: (context) => HeiligeFamilieGruppenVerbaende())),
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

  Widget _buildNavigationCard(
    String title,
    String description,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ModernCard(
        elevation: 3,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                IconWithBackground(
                  icon: icon,
                  color: color,
                  size: 24,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        description,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey.shade400),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
