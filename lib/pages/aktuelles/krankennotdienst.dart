import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class KrankennotdienstPage extends StatelessWidget {
  const KrankennotdienstPage({super.key});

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
            SliverAppBar(
              expandedHeight: 120.0,
              floating: false,
              pinned: true,
              backgroundColor: Colors.red.shade700,
              flexibleSpace: FlexibleSpaceBar(
                title: const Text(
                  'Krankennotdienst',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                centerTitle: true,
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(16.0),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Emergency Icon Header
                  Center(
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.red.shade100,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.local_hospital,
                        size: 40,
                        color: Colors.red.shade700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Info Card
                  _buildInfoCard(
                    icon: Icons.info_outline,
                    iconColor: Colors.blue.shade700,
                    title: 'Wichtige Information',
                    content:
                        'Der Krankennotdienst ist ein wöchentlich wechselnder Bereitschaftsdienst, '
                        'der jeweils am Freitagabend um 20.00 Uhr wechselt.',
                  ),
                  const SizedBox(height: 16),
                  
                  _buildInfoCard(
                    icon: Icons.support_agent,
                    iconColor: Colors.green.shade700,
                    title: 'Seelsorgliche Hilfe',
                    content:
                        'Unter der Telefonnummer erreichen Sie einen Priester aus dem Pastoralen Raum '
                        'Siegen-Freudenberg, wenn Sie in einem Notfall seelsorgliche Hilfe benötigen, '
                        'etwa für den Empfang des Sakramentes der Krankensalbung.',
                  ),
                  const SizedBox(height: 24),
                  
                  // Phone Cards
                  _buildPhoneCard(
                    title: 'Priester-Notdienst',
                    number: '0171 62 54 016',
                    icon: Icons.phone_in_talk,
                    color: Colors.green,
                    isPrimary: true,
                  ),
                  const SizedBox(height: 16),
                  
                  _buildInfoCard(
                    icon: Icons.warning_amber_rounded,
                    iconColor: Colors.orange.shade700,
                    title: 'Alternativ-Kontakt',
                    content:
                        'Ist der diensthabende Geistliche unter der angegebenen Nummer nicht erreichbar, '
                        'informieren Sie ihn bitte über das St. Marienkrankenhaus. Von dort wird er verständigt.',
                  ),
                  const SizedBox(height: 16),
                  
                  _buildPhoneCard(
                    title: 'St. Marienkrankenhaus',
                    number: '0271 2310',
                    icon: Icons.local_hospital,
                    color: Colors.red,
                    isPrimary: false,
                  ),
                  const SizedBox(height: 24),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String content,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.white, Colors.grey.shade50],
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: iconColor, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              content,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade700,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhoneCard({
    required String title,
    required String number,
    required IconData icon,
    required Color color,
    required bool isPrimary,
  }) {
    return Card(
      elevation: isPrimary ? 8 : 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () => _callNumber(number),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isPrimary
                  ? [color.withOpacity(0.8), color]
                  : [Colors.white, color.withOpacity(0.1)],
            ),
          ),
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isPrimary ? Colors.white.withOpacity(0.3) : color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: isPrimary ? Colors.white : color,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isPrimary ? Colors.white : Colors.grey.shade800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      number,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: isPrimary ? Colors.white : color,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.call,
                color: isPrimary ? Colors.white : color,
                size: 28,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _callNumber(String number) async {
    final Uri uri = Uri(scheme: 'tel', path: number);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}
