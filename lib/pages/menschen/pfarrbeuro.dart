import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../common/ui_components.dart';

class PfarrburoPage extends StatefulWidget {
  const PfarrburoPage({super.key});

  @override
  _PfarrburoPageState createState() => _PfarrburoPageState();
}

class _PfarrburoPageState extends State<PfarrburoPage> with SingleTickerProviderStateMixin {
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
            colors: [Colors.blue.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(
              title: 'Pfarrbuero',
              color: Colors.blue.shade700,
              expandedHeight: 140,
            ),
            SliverToBoxAdapter(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      _buildPfarrbueroSection(),
                      const SizedBox(height: 16),
                      _buildKontaktburosSection(),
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

  Widget _buildPfarrbueroSection() {
    return ModernCard(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconWithBackground(
                  icon: Icons.business,
                  color: Colors.blue.shade700,
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Gemeinsames Pfarrbuero',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Katholisches Pfarrbuero Siegen-Freudenberg',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            _buildInfoRow(Icons.location_on, 'Kampenstr. 46, 57072 Siegen'),
            const SizedBox(height: 12),
            _buildContactInfo('Tel.:', '0271 330770', 'tel:0271330770'),
            _buildContactInfo('Fax:', '0271 33077-18', null),
            _buildContactInfo('Mail:', 'pfarrbuero@pr-si-fr.de', 'mailto:pfarrbuero@pr-si-fr.de'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.access_time, size: 18, color: Colors.blue.shade700),
                      const SizedBox(width: 8),
                      const Text(
                        'Oeffnungszeiten',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text('Mo. - Fr.: 09.00 Uhr - 11.00 Uhr'),
                  const Text('Di. - Do.: 16.00 Uhr - 18.00 Uhr'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey.shade600),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text, style: const TextStyle(fontSize: 14)),
        ),
      ],
    );
  }

Widget _buildKontaktburosSection() {
  return Column(
    children: [
      const SectionHeader(
        title: 'Kontaktbueros',
        icon: Icons.location_city,
        color: Colors.orange,
      ),
      const SizedBox(height: 16),
      _buildPfarreiSection('Pfarrei St. Johannes der Taeufer', [
            _buildKontaktburo('Kontaktbüro St. Marien', [
              const Text('Wenden Sie sich bitte an das Gemeinsame Pfarrbüro'),
              _buildContactInfo('Tel.:', '0271 330770', 'tel:0271330770'),
              _buildContactInfo('Mail:', 'pfarrbuero@pr-si-fr.de', 'mailto:pfarrbuero@pr-si-fr.de'),
            ]),
            _buildKontaktburo('Kontaktbüro St. Michael', [
              const Text('Kampenstr. 46, 57072 Siegen'),
              _buildContactInfo('Tel.:', '0271 330770', 'tel:0271330770'),
              _buildContactInfo('Fax:', '0271 33077–18', null),
              _buildContactInfo('Mail:', 'pfarrbuero@pr-si-fr.de', 'mailto:pfarrbuero@pr-si-fr.de'),
              const Text('Öffnungszeiten: siehe Zentrales Pfarrbüro'),
            ]),
            _buildKontaktburo('Kontaktbüro St. Bonifatius', [
              const Text('Karlstr. 14, 57074 Siegen'),
              _buildContactInfo('Tel.:', '0271 62022', 'tel:027162022'),
              _buildContactInfo('Fax:', '0271 25004121', null),
              _buildContactInfo('Mail:', 'pfarrbuero@pr-si-fr.de', 'mailto:pfarrbuero@pr-si-fr.de'),
              const Text('Pfarrsekretärin: Frau Gisela Hillebrand'),
              const Text('Öffnungszeiten: Fr.: 9.00 Uhr — 11.00 Uhr'),
            ]),
          ]),
          _buildPfarreiSection('Pfarrei Christkönig', [
            _buildKontaktburo('Kontaktbüro St. Peter und Paul', [
              const Text('Peter-und-Paul-Straße 9, 57074 Siegen'),
              _buildContactInfo('Tel.:', '0271 3307740', 'tel:02713307740'),
              _buildContactInfo('Fax:', '0271 33077–18', null),
              _buildContactInfo('Mail:', 'pfarrbuero@pr-si-fr.de', 'mailto:pfarrbuero@pr-si-fr.de'),
              const Text('Pfarrsekretär: Herr Alexander Zöller'),
              const Text('Öffnungszeiten: Mi.: 09.00 Uhr — 11.00 Uhr'),
            ]),
            _buildKontaktburo('Kontaktbüro St. Marien, Eiserfeld', [
              const Text('Wenden Sie sich bitte an das Gemeinsame Pfarrbüro'),
              _buildContactInfo('Tel.:', '0271 330770', 'tel:0271330770'),
              _buildContactInfo('Mail:', 'pfarrbuero@pr-si-fr.de', 'mailto:pfarrbuero@pr-si-fr.de'),
              const Text('oder das Kontaktbüro St. Peter und Paul'),
            ]),
            _buildKontaktburo('Kontaktbüro St. Liborius, Niederschelden', [
              const Text('Wenden Sie sich bitte an das Gemeinsame Pfarrbüro'),
              _buildContactInfo('Tel.:', '0271 330770', 'tel:0271330770'),
              _buildContactInfo('Mail:', 'pfarrbuero@pr-si-fr.de', 'mailto:pfarrbuero@pr-si-fr.de'),
              const Text('oder das Kontaktbüro St. Peter und Paul'),
            ]),
          ]),
          _buildPfarreiSection('Pfarrei Heilige Familie', [
            _buildKontaktburo('Kontaktbüro St. Joseph Weidenau', [
              const Text('Weidenauer Str. 24, 57078 Siegen'),
              _buildContactInfo('Tel.:', '0271 880630', 'tel:0271880630'),
              _buildContactInfo('Fax:', '0271 8806311', null),
              _buildContactInfo('Mail:', 'pfarrbuero@pr-si-fr.de', 'mailto:pfarrbuero@pr-si-fr.de'),
              const Text('Pfarrsekretärin: Frau Gabriele Homburg'),
              const Text('Öffnungszeiten: Fr.: 9.00 — 11.00 Uhr'),
            ]),
            _buildKontaktburo('Kontaktbüro St. Marien Geisweid', [
              const Text('Wenden Sie sich bitte an das Gemeinsame Pfarrbüro'),
              _buildContactInfo('Tel.:', '0271 330770', 'tel:0271330770'),
              _buildContactInfo('Mail:', 'pfarrbuero@pr-si-fr.de', 'mailto:pfarrbuero@pr-si-fr.de'),
              const Text('oder das Kontaktbüro St. Joseph'),
            ]),
            _buildKontaktburo('Kontaktbüro Hl. Kreuz Weidenau', [
              const Text('Wenden Sie sich bitte an das Gemeinsame Pfarrbüro'),
              _buildContactInfo('Tel.:', '0271 330770', 'tel:0271330770'),
              _buildContactInfo('Mail:', 'pfarrbuero@pr-si-fr.de', 'mailto:pfarrbuero@pr-si-fr.de'),
              const Text('oder das Kontaktbüro St. Joseph'),
            ]),
            _buildKontaktburo('Kontaktbüro St. Marien Freudenberg', [
              const Text('Friedenshortstr. 13, 57258 Freudenberg'),
              _buildContactInfo('Tel.:', '02734 1223', 'tel:027341223'),
              _buildContactInfo('Fax:', '02734 20650', null),
              _buildContactInfo('Mail:', 'pfarrbuero@pr-si-fr.de', 'mailto:pfarrbuero@pr-si-fr.de'),
              const Text('Pfarrsekretaer: Herr Alexander Zoeller'),
              const Text('Oeffnungszeiten: Mi.: 16.00 Uhr - 18.00 Uhr'),
            ]),
          ]),
    ],
  );
}

  Widget _buildPfarreiSection(String title, List<Widget> contactBuros) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: ModernCard(
        elevation: 3,
        child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            title: Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            children: contactBuros,
          ),
        ),
      ),
    );
  }

  Widget _buildKontaktburo(String title, List<Widget> contactDetails) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade700,
            ),
          ),
          const SizedBox(height: 8),
          ...contactDetails,
        ],
      ),
    );
  }

  Widget _buildContactInfo(String label, String value, String? uri) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          SizedBox(
            width: 50,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
            ),
          ),
          Expanded(
            child: uri != null
                ? InkWell(
                    onTap: () async {
                      final url = Uri.parse(uri);
                      if (await canLaunchUrl(url)) {
                        await launchUrl(url, mode: LaunchMode.externalApplication);
                      } else {
                        throw 'Could not launch $uri';
                      }
                    },
                    child: Text(
                      value,
                      style: TextStyle(
                        color: Colors.blue.shade700,
                        decoration: TextDecoration.underline,
                        fontSize: 13,
                      ),
                    ),
                  )
                : Text(value, style: const TextStyle(fontSize: 13)),
          ),
        ],
      ),
    );
  }
}
