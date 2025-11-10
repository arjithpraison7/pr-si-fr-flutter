import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../common/ui_components.dart';

class PfarrheimePage extends StatefulWidget {
  const PfarrheimePage({super.key});

  @override
  _PfarrheimaPageState createState() => _PfarrheimaPageState();
}

class _PfarrheimaPageState extends State<PfarrheimePage> with SingleTickerProviderStateMixin {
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
              title: 'Pfarrheime',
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
                      _buildPfarreiSection('Pfarrei St. Johannes der Taeufer', [
                        _buildPfarrheim(
                          'Pfarrheim St. Marien, Siegen',
                          'Haeutebachweg 5\n57072 Siegen',
                          'Naehere Informationen erhalten Sie im Pfarrbuero St. Marien bei Frau Karin Kringe\nTel.: 0271 53226',
                        ),
                        _buildPfarrheim(
                          'Pfarrheim St. Michael, Siegen',
                          'Sankt-Michael-Strasse 5\n57072 Siegen',
                          'Naehere Informationen erhalten Sie im Pfarrbuero St. Michael\nTel.: 0271 41977',
                        ),
                        _buildPfarrheim(
                          'Pfarrheim St. Bonifatius, Kaan-Marienborn',
                          'Karlstr. 14\n57074 Siegen',
                          'Tel.: 0271 2504120\n+ Download Flyer\nHausmeister: Familie Hillebrand\nTel.: 0271 64242\nMobil: 0171 8474734',
                          hasFlyer: true,
                        ),
                      ]),
                      _buildPfarreiSection('Pfarrei Christkoenig', [
                        _buildPfarrheim(
                          'Pfarrheim St. Peter und Paul',
                          'Kreutzstr. 10\n57074 Siegen',
                          'Hausmeisterin: Frau Barbara Schroeder\nTel.: 0271 58600991',
                        ),
                        _buildPfarrheim(
                          'Pfarrheim St. Marien, Eiserfeld',
                          'Lindenstr. 17\n57080 Siegen',
                          'Hausmeisterin: Frau Corina Schom\nTel.: 0271 2381453',
                        ),
                        _buildPfarrheim(
                          'Pfarrheim Heilig Geist, Seelbach',
                          'Bubergstr. 83\n57074 Siegen',
                          '',
                        ),
                        _buildPfarrheim(
                          'Pfarrheim St. Liborius, Niederschelden',
                          'Maccostr. 11\n57080 Siegen',
                          'Hausmeister: Herr Dirk Schlemper\nTel.: 0171 4777951',
                        ),
                        _buildPfarrheim(
                          'Pfarrheim St. Lukas, Fischbacherberg',
                          'Gleiwitzerstr. 38\n57072 Siegen',
                          '',
                        ),
                      ]),
                      _buildPfarreiSection('Pfarrei Heilige Familie', [
                        _buildPfarrheim(
                          'Pfarrheim St. Joseph, Weidenau',
                          'Weidenauer Str. 23\n57078 Siegen',
                          'Vermietung: Frau Tosic\nTel.: +49 176 57077192\nHausmeister: Herr Rainer Schlabach\nTel.: 0271 7753182',
                        ),
                        _buildPfarrheim(
                          'Gemeindehaus St. Marien, Freudenberg',
                          'Friedenshortstrasse 15 a\n57258 Freudenberg',
                          '',
                        ),
                        _buildPfarrheim(
                          'Gemeindehaus St. Marien, Geisweid',
                          'Hans-Boeckler-Platz 12\n57078 Siegen',
                          'Vermietung: N.N\nTel.: -',
                        ),
                        _buildPfarrheim(
                          'Gemeindehaus Hl. Kreuz, Weidenau',
                          'Im Kalten Born 1\n57076 Siegen',
                          'Vermietung: Kontakt ueber das Pfarrbuero',
                        ),
                      ]),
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

  Widget _buildPfarreiSection(String title, List<Widget> pfarrheime) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: title,
          icon: Icons.church,
          color: Colors.teal,
        ),
        const SizedBox(height: 12),
        ...pfarrheime,
      ],
    );
  }

  Widget _buildPfarrheim(String title, String address, String additionalInfo, {bool hasFlyer = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ModernCard(
        elevation: 3,
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          childrenPadding: const EdgeInsets.all(16),
          title: Row(
            children: [
              Icon(Icons.home_work, color: Colors.teal.shade700, size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.location_on, size: 20, color: Colors.teal.shade700),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          address,
                          style: const TextStyle(fontSize: 14, height: 1.4),
                        ),
                      ),
                    ],
                  ),
                  if (additionalInfo.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    const Divider(height: 1),
                    const SizedBox(height: 12),
                    ..._buildParsedContactInfo(additionalInfo),
                  ],
                  if (hasFlyer) ...[
                    const SizedBox(height: 12),
                    _buildDownloadFlyer(),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDownloadFlyer() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.teal.shade200),
      ),
      child: InkWell(
        onTap: () {
          // Add actual download functionality here
        },
        child: Row(
          children: [
            Icon(Icons.download, color: Colors.teal.shade700),
            const SizedBox(width: 8),
            const Text(
              'Download Flyer',
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.blue,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildParsedContactInfo(String info) {
    final lines = info.split('\n');
    return lines.where((line) => line.isNotEmpty).map((line) {
      if (line.toLowerCase().contains('tel') || line.toLowerCase().contains('mobil')) {
        final phoneMatch = RegExp(r'(\+?\d[\d\s\-]+)').firstMatch(line);
        if (phoneMatch != null) {
          final phone = phoneMatch.group(0)!.replaceAll(' ', '');
          final label = line.substring(0, line.indexOf(':') + 1).trim();
          return _buildContactDetail(Icons.phone, label, phone, 'tel');
        }
      } else if (line.toLowerCase().contains('mail') || line.contains('@')) {
        final emailMatch = RegExp(r'[\w\.-]+@[\w\.-]+').firstMatch(line);
        if (emailMatch != null) {
          final email = emailMatch.group(0)!;
          return _buildContactDetail(Icons.email, 'E-Mail:', email, 'mailto');
        }
      }
      return Padding(
        padding: const EdgeInsets.only(bottom: 8.0),
        child: Text(
          line,
          style: const TextStyle(fontSize: 14),
        ),
      );
    }).toList();
  }

  Widget _buildContactDetail(IconData icon, String label, String value, String type) {
    final uri = type == 'tel' ? 'tel:' : 'mailto:';
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: InkWell(
        onTap: () async {
          final url = Uri.parse(uri);
          if (await canLaunchUrl(url)) {
            await launchUrl(url, mode: LaunchMode.externalApplication);
          }
        },
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            children: [
              Icon(icon, size: 18, color: Colors.teal.shade700),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    Text(
                      value,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey.shade400),
            ],
          ),
        ),
      ),
    );
  }
}
