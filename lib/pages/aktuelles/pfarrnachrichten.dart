import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as parser;
import 'package:url_launcher/url_launcher.dart';

class PfarrnachrichtenPage extends StatefulWidget {
  const PfarrnachrichtenPage({super.key});

  @override
  _PfarrnachrichtenPageState createState() => _PfarrnachrichtenPageState();
}

class _PfarrnachrichtenPageState extends State<PfarrnachrichtenPage> {
  String ausgabeLink = '';
  String ausgabeText = '';
  String beilageLink = '';
  String beilageText = '';

  @override
  void initState() {
    super.initState();
    _fetchLinks();
  }

  Future<void> _fetchLinks() async {
    final url = Uri.parse('https://pr-si-fr.de/pfarrnachrichten/');
    final response = await http.get(url);
    
    if (response.statusCode == 200) {
      final document = parser.parse(response.body);
      
      final ausgabeElement = document.querySelector('.et_pb_button_0');
      if (ausgabeElement != null) {
        ausgabeLink = ausgabeElement.attributes['href'] ?? '';
        ausgabeText = ausgabeElement.text.trim();
      }
      
      final beilageElement = document.querySelector('.et_pb_button_1_wrapper');
      if (beilageElement != null) {
        beilageLink = beilageElement.attributes['href'] ?? '';
        beilageText = beilageElement.text.trim();
      }
      
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.amber.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 120.0,
              floating: false,
              pinned: true,
              backgroundColor: Colors.amber.shade700,
              flexibleSpace: FlexibleSpaceBar(
                title: const Text(
                  'Pfarrnachrichten',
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
                  // Header Icon
                  Center(
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.amber.shade100,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.newspaper,
                        size: 40,
                        color: Colors.amber.shade700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Info Card
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Colors.white, Colors.amber.shade50],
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
                                  color: Colors.amber.shade100,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(Icons.info_outline, color: Colors.amber.shade700, size: 24),
                              ),
                              const SizedBox(width: 12),
                              const Expanded(
                                child: Text(
                                  'Über die Pfarrnachrichten',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Mit Beginn des Kirchenjahres 2022/2023 veröffentlichen die Pfarreien des Pastoralen Raumes gemeinsame Pfarrnachrichten, die monatlich samstags erscheinen. Sie enthalten alle wichtigen Informationen zum gesamten Pastoralen Raum. Vergangene Pfarrnachrichten können Sie in unserem Archiv einsehen.',
                            style: TextStyle(fontSize: 15, height: 1.5),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  _buildLinkCard(
                    'Archiv',
                    'Frühere Ausgaben ansehen',
                    Icons.archive,
                    Colors.blue,
                    'https://pr-si-fr.de/pfarrnachrichtenarchiv/',
                  ),
                  const SizedBox(height: 24),
                  
                  // Main Section
                  _buildSectionHeader(
                    'Gemeinsame Pfarrnachrichten',
                    'Pastoraler Raum Siegen-Freudenberg',
                    Icons.groups,
                    Colors.green,
                  ),
                  const SizedBox(height: 12),
                  
                  Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.schedule, size: 20, color: Colors.grey.shade600),
                              const SizedBox(width: 8),
                              const Expanded(
                                child: Text(
                                  'Redaktionsschluss ist jeweils am 2. Freitag des Monats vor der Veröffentlichung.',
                                  style: TextStyle(fontSize: 14),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          _buildContactRow(
                            'Die Redaktion erreichen Sie:',
                            'pfarrbuero@pr-si-fr.de',
                            'mailto:pfarrbuero@pr-si-fr.de',
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  if (ausgabeLink.isNotEmpty)
                    _buildDownloadCard(
                      ausgabeText,
                      ausgabeLink,
                      Icons.picture_as_pdf,
                      Colors.red,
                    ),
                  const SizedBox(height: 24),
                  
                  // Pfarrei Section
                  _buildSectionHeader(
                    'Pfarrei Heilige Familie',
                    'Beilage zu den Pfarrnachrichten',
                    Icons.church,
                    Colors.purple,
                  ),
                  const SizedBox(height: 12),
                  
                  Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Alle zwei Monate erscheint eine Beilage zu den Pfarrnachrichten, in der Berichte über Ereignisse in der Pfarrei abgedruckt werden.',
                            style: TextStyle(fontSize: 14, height: 1.5),
                          ),
                          const SizedBox(height: 12),
                          _buildContactRow(
                            'Die Redaktion erreichen Sie:',
                            'pfarrnachrichten-heilige-familie@pr-si-fr.de',
                            'mailto:pfarrnachrichten-heilige-familie@pr-si-fr.de',
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  if (beilageLink.isNotEmpty)
                    _buildDownloadCard(
                      beilageText,
                      beilageLink,
                      Icons.picture_as_pdf,
                      Colors.deepOrange,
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

  Widget _buildSectionHeader(String title, String subtitle, IconData icon, MaterialColor color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color.shade600, color.shade800],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLinkCard(String title, String subtitle, IconData icon, MaterialColor color, String url) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => launchUrl(Uri.parse(url)),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.white, color.shade50],
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color.shade700, size: 28),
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
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: color.shade600, size: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDownloadCard(String text, String url, IconData icon, MaterialColor color) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () => launchUrl(Uri.parse(url)),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [color.shade400, color.shade600],
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: Colors.white, size: 32),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  text,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const Icon(Icons.download, color: Colors.white, size: 28),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactRow(String label, String email, String url) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.email_outlined, size: 20, color: Colors.grey.shade600),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 4),
              InkWell(
                onTap: () => launchUrl(Uri.parse(url)),
                child: Text(
                  email,
                  style: const TextStyle(
                    color: Colors.blue,
                    decoration: TextDecoration.underline,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}