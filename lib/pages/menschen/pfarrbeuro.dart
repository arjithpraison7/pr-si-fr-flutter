import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class PfarrburoPage extends StatelessWidget {
  const PfarrburoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pfarrbüros'),
      ),
      body: ListView(
        children: [
          _buildPfarrbueroSection(),
          _buildKontaktburosSection(),
        ],
      ),
    );
  }

  Widget _buildPfarrbueroSection() {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Gemeinsames Pfarrbüro',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Text('im Pastoralen Raum Siegen-Freudenberg'),
            const Text('Katholisches Pfarrbüro Siegen-Freudenberg'),
            const Text('Kampenstr. 46, 57072 Siegen'),
            const SizedBox(height: 8),
            _buildContactInfo('Tel.:', '0271 330770', 'tel:0271330770'),
            _buildContactInfo('Fax:', '0271 33077–18', null),
            _buildContactInfo('Mail:', 'pfarrbuero@pr-si-fr.de', 'mailto:pfarrbuero@pr-si-fr.de'),
            const SizedBox(height: 8),
            const Text(
              'Öffnungszeiten',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Text('Mo. — Fr.: 09.00 Uhr — 11.00 Uhr'),
            const Text('Di. — Do.: 16.00 Uhr — 18.00 Uhr'),
          ],
        ),
      ),
    );
  }

  Widget _buildKontaktburosSection() {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: ExpansionTile(
        title: const Text(
          'Kontaktbüros',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        children: [
          _buildPfarreiSection('Pfarrei St. Johannes der Täufer', [
            _buildKontaktburo('Kontaktbüro St. Marien', [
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
              _buildContactInfo('Tel.:', '0271 330770', 'tel:0271330770'),
              _buildContactInfo('Mail:', 'pfarrbuero@pr-si-fr.de', 'mailto:pfarrbuero@pr-si-fr.de'),
            ]),
            _buildKontaktburo('Kontaktbüro Hl. Kreuz Weidenau', [
              _buildContactInfo('Tel.:', '0271 330770', 'tel:0271330770'),
              _buildContactInfo('Mail:', 'pfarrbuero@pr-si-fr.de', 'mailto:pfarrbuero@pr-si-fr.de'),
            ]),
            _buildKontaktburo('Kontaktbüro St. Marien Freudenberg', [
              const Text('Friedenshortstr. 13, 57258 Freudenberg'),
              _buildContactInfo('Tel.:', '02734 1223', 'tel:027341223'),
              _buildContactInfo('Fax:', '02734 20650', null),
              _buildContactInfo('Mail:', 'pfarrbuero@pr-si-fr.de', 'mailto:pfarrbuero@pr-si-fr.de'),
              const Text('Pfarrsekretär: Herr Alexander Zöller'),
              const Text('Öffnungszeiten: Mi.: 16.00 Uhr — 18.00 Uhr'),
            ]),
          ]),
        ],
      ),
    );
  }

  Widget _buildPfarreiSection(String title, List<Widget> contactBuros) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        ...contactBuros,
      ],
    );
  }

  Widget _buildKontaktburo(String title, List<Widget> contactDetails) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            ...contactDetails,
          ],
        ),
      ),
    );
  }

  Widget _buildContactInfo(String label, String value, String? uri) {
    return Row(
      children: [
        Text(
          '$label $value',
          style: const TextStyle(fontSize: 14),
        ),
        if (uri != null)
          IconButton(
            icon: const Icon(Icons.link),
            onPressed: () => _launchURL(uri),
          ),
      ],
    );
  }

  Future<void> _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}
